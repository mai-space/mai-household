import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../data/repositories/chore_repository.dart';
import '../../data/repositories/household_repository.dart';
import '../../domain/laundry/laundry.dart';
import '../../hub/hub_service.dart';
import '../../l10n/l10n.dart';
import '../../sync/sync_service.dart';
import '../../widgets/common.dart';
import '../chores/chore_form_page.dart';
import '../chores/chores_page.dart';
import '../chores/waste_page.dart';
import '../household/household_page.dart';
import '../laundry/laundry_page.dart';

/// „Heute“: was jetzt dran ist — Müll, Wäsche, Aufgaben (meine zuerst).
/// Alles mit einem Tipp erledigt.
class TodayPage extends StatefulWidget {
  const TodayPage({super.key, required this.onOpenTab});

  final ValueChanged<int> onOpenTab;

  @override
  State<TodayPage> createState() => _TodayPageState();
}

class _TodayPageState extends State<TodayPage> {
  ChoreData? _chores;
  LaundryData? _laundry;
  Member? _me;
  StreamSubscription<Member?>? _meSub;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_chores != null) return;
    final s = context.services;
    _chores = ChoreData(s)..addListener(_changed);
    _laundry = LaundryData(s)..addListener(_changed);
    _meSub = s.household.watchMe().listen((v) => setState(() => _me = v));
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _chores?.dispose();
    _laundry?.dispose();
    _meSub?.cancel();
    super.dispose();
  }

  String _greeting(AppLocalizations l10n) {
    final h = DateTime.now().hour;
    final name = _me?.name ?? '';
    if (h < 11) return l10n.todayMorning(name);
    if (h < 17) return l10n.todayDay(name);
    return l10n.todayEvening(name);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final chores = _chores!;
    final laundry = _laundry!;
    final me = context.services.ctx.memberId;
    final states = ChoreRepository.ranked(chores.chores, DateTime.now())
        .where((s) => s.timing.isDue)
        .toList();
    // Meine zuerst, dann für alle, dann andere.
    int rank(ChoreState s) => s.chore.assigneeId == me
        ? 0
        : (s.chore.assigneeId == null ? 1 : 2);
    states.sort((a, b) => rank(a).compareTo(rank(b)));
    final loads = laundry.ranked
        .where((l) => l.status != LaundryStatus.done)
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(_greeting(l10n)),
        actions: [
          ValueListenableBuilder<HubStatus>(
            valueListenable: context.services.hub.status,
            builder: (context, h, _) => switch (h.phase) {
              HubPhase.off => const SizedBox.shrink(),
              HubPhase.error => Tooltip(
                message: l10n.hubStatusError,
                child: const Icon(Icons.cloud_off_outlined, size: 20),
              ),
              HubPhase.syncing => const Icon(Icons.cloud_sync_outlined, size: 20),
              _ => Tooltip(
                message: l10n.hubStatusConnected,
                child: const Icon(Icons.cloud_done_outlined, size: 20),
              ),
            },
          ),
          ValueListenableBuilder<SyncStatus>(
            valueListenable: context.services.sync.status,
            builder: (context, s, _) => s.nearby.isEmpty
                ? const SizedBox.shrink()
                : Tooltip(
                    message: l10n.syncNearby(s.nearby.length),
                    child: const Padding(
                      padding: EdgeInsets.only(right: 4),
                      child: Icon(Icons.devices, size: 20),
                    ),
                  ),
          ),
          IconButton(
            tooltip: l10n.householdTitle,
            icon: _me == null
                ? const Icon(Icons.settings_outlined)
                : MemberAvatar(_me, size: 30),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const HouseholdPage()),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'today-add',
        tooltip: l10n.choreAdd,
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => ChoreFormPage(data: chores)),
        ),
        child: const Icon(Icons.add_task),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          WasteSoonCard(data: chores),
          if (loads.isNotEmpty) ...[
            SectionHeader(
              l10n.tabLaundry,
              icon: Icons.local_laundry_service_outlined,
              trailing: TextButton(
                onPressed: () => widget.onOpenTab(2),
                child: Text(l10n.todayAll),
              ),
            ),
            for (final l in loads.take(3)) LoadTile(state: l, data: laundry),
          ],
          SectionHeader(
            l10n.todayChores,
            icon: Icons.task_alt,
            trailing: TextButton(
              onPressed: () => widget.onOpenTab(1),
              child: Text(l10n.todayAll),
            ),
          ),
          if (states.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                l10n.todayNothingDue,
                style: theme.textTheme.bodyLarge,
              ),
            )
          else
            for (final s in states.take(6)) ChoreTile(state: s, data: chores),
          if (loads.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: OutlinedButton.icon(
                onPressed: () => startLaundry(context, laundry),
                icon: const Icon(Icons.local_laundry_service_outlined),
                label: Text(l10n.laundryStart),
              ),
            ),
        ],
      ),
    );
  }
}
