import 'package:drift/drift.dart' show Value;

import '../data/app_database.dart';
import '../data/data_context.dart';
import '../data/repositories/chore_repository.dart';
import '../data/repositories/household_repository.dart';
import '../domain/chores/fair_split.dart';
import '../domain/chores/schedule.dart';
import '../hub/hub_service.dart';
import '../l10n/l10n.dart';

/// Faire Verteilung: Vorschlag ohne KI oder über das KI-Gateway des
/// Familienservers. Übernommen wird nur, was der Nutzer bestätigt.
class FairSplitService {
  FairSplitService(this.ctx, this.hub);

  final DataContext ctx;
  final HubService hub;

  /// KI im Haushalt eingeschaltet (Standard aus) und vom Server erlaubt.
  Future<bool> aiReady() async =>
      await ctx.setting(SettingKeys.aiEnabled) == '1' &&
      hub.connected &&
      await hub.aiAvailable();

  Future<({List<SplitChore> chores, List<SplitPerson> people})> input() async {
    final chores = await ChoreRepository(ctx).chores();
    final members = await HouseholdRepository(ctx).members();
    final since = DateTime.now().subtract(const Duration(days: 28));
    final recent = <String, int>{};
    for (final c in await ChoreRepository(ctx).completionsSince(since)) {
      final m = c.memberId;
      if (m == null) continue;
      recent[m] = (recent[m] ?? 0) + c.effortMinutes;
    }
    return (
      chores: [
        for (final c in chores)
          if (c.recurrence != Recurrence.once.index)
            SplitChore(
              id: c.id,
              name: c.name,
              minutes: c.effortMinutes,
              perWeek: SplitChore.perWeekOf(
                recurrence: Recurrence.values[c.recurrence.clamp(
                  0,
                  Recurrence.values.length - 1,
                )],
                intervalDays: c.intervalDays,
                weekdays: c.weekdays,
              ),
              current: c.assignment == Assignment.member.index
                  ? c.assigneeId
                  : null,
            ),
      ],
      people: [
        for (final m in members)
          if (!m.paused && FairSplit.shareOf(m.kind) > 0)
            SplitPerson(
              id: m.id,
              kind: m.kind,
              share: FairSplit.shareOf(m.kind),
              recentMinutes: recent[m.id] ?? 0,
            ),
      ],
    );
  }

  /// Vorschlag ohne KI.
  Future<SplitProposal> balanced() async {
    final i = await input();
    return FairSplit.balance(i.chores, i.people);
  }

  /// Vorschlag der KI (Klartext geht an den Familienserver, wird dort nicht
  /// gespeichert). Wirft [HubException] oder [FormatException].
  Future<SplitProposal> withAi() async {
    final i = await input();
    final req = FairSplit.request(
      i.chores,
      i.people,
      lang: AppLocale.current.languageCode,
    );
    final raw = await hub.aiChat(req.messages, format: FairSplit.schema);
    return FairSplit.parse(raw, req.refs, i.chores, i.people);
  }

  /// Vorschlag übernehmen: feste Zuständigkeit je Aufgabe.
  Future<void> apply(SplitProposal p) async {
    final repo = ChoreRepository(ctx);
    for (final e in p.assignments.entries) {
      await repo.updateChore(
        e.key,
        ChoresCompanion(
          assignment: Value(Assignment.member.index),
          assigneeId: Value(e.value),
        ),
      );
    }
  }
}
