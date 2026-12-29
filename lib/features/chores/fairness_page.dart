import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../data/app_database.dart';
import '../../domain/chores/fair_split.dart';
import '../../hub/hub_service.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import 'chores_page.dart';

/// Wer hat was gemacht — als Aufwand in Minuten, ohne Rangliste und
/// ohne Punkte. Soll Ausgleich sichtbar machen, nicht Wettbewerb.
class FairnessPage extends StatefulWidget {
  const FairnessPage({super.key, required this.data});

  final ChoreData data;

  @override
  State<FairnessPage> createState() => _FairnessPageState();
}

class _FairnessPageState extends State<FairnessPage> {
  int _days = 7;
  bool _aiReady = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    context.services.fairSplit.aiReady().then((v) {
      if (mounted) setState(() => _aiReady = v);
    });
  }

  Future<void> _propose({required bool ai}) async {
    if (_busy) return;
    final services = context.services;
    final l10n = context.l10n;
    setState(() => _busy = true);
    SplitProposal? proposal;
    try {
      proposal = ai
          ? await services.fairSplit.withAi()
          : await services.fairSplit.balanced();
    } on HubException {
      if (mounted) showMessage(context, l10n.aiError);
    } on FormatException {
      if (mounted) showMessage(context, l10n.aiError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    if (proposal == null || !mounted) return;
    if (proposal.assignments.isEmpty) {
      showMessage(context, l10n.fairSplitNothing);
      return;
    }
    final ok = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => _ProposalSheet(
        proposal: proposal!,
        data: widget.data,
        ai: ai,
      ),
    );
    if (ok != true || !mounted) return;
    await services.fairSplit.apply(proposal);
    if (mounted) showMessage(context, l10n.fairSplitApplied);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final now = DateTime.now();
    final since = DateTime(now.year, now.month, now.day - _days + 1);
    final choreNames = {for (final c in widget.data.chores) c.id: c.name};
    return Scaffold(
      appBar: AppBar(title: Text(l10n.fairnessTitle)),
      body: StreamBuilder<List<ChoreCompletion>>(
        stream: context.services.chores.watchCompletionsSince(since),
        builder: (context, snap) {
          final list = snap.data ?? const <ChoreCompletion>[];
          final minutes = <String?, int>{};
          for (final c in list) {
            minutes[c.memberId] = (minutes[c.memberId] ?? 0) + c.effortMinutes;
          }
          final total = minutes.values.fold(0, (a, b) => a + b);
          final fmt = MaterialLocalizations.of(context);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SegmentedButton<int>(
                segments: [
                  ButtonSegment(value: 7, label: Text(l10n.fairnessWeek)),
                  ButtonSegment(value: 30, label: Text(l10n.fairnessMonth)),
                ],
                selected: {_days},
                onSelectionChanged: (v) => setState(() => _days = v.first),
              ),
              const SizedBox(height: 16),
              Text(l10n.fairnessIntro, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: _busy || widget.data.members.length < 2
                        ? null
                        : () => _propose(ai: false),
                    icon: const Icon(Icons.balance_outlined),
                    label: Text(l10n.fairSplit),
                  ),
                  if (_aiReady)
                    FilledButton.tonalIcon(
                      onPressed: _busy || widget.data.members.length < 2
                          ? null
                          : () => _propose(ai: true),
                      icon: const Icon(Icons.auto_awesome_outlined),
                      label: Text(l10n.fairSplitAi),
                    ),
                ],
              ),
              if (_busy) ...[
                const SizedBox(height: 8),
                const LinearProgressIndicator(),
              ],
              const SizedBox(height: 16),
              if (list.isEmpty)
                EmptyState(
                  icon: Icons.spa_outlined,
                  title: l10n.fairnessEmpty,
                ),
              for (final m in widget.data.members)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      MemberAvatar(m, size: 32),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(m.name, style: theme.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                minHeight: 10,
                                value: total == 0
                                    ? 0
                                    : (minutes[m.id] ?? 0) / total,
                                color: Color(m.color),
                                backgroundColor:
                                    theme.colorScheme.surfaceContainerHighest,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(l10n.fairnessMinutes(minutes[m.id] ?? 0)),
                    ],
                  ),
                ),
              if (list.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(l10n.fairnessRecent, style: theme.textTheme.titleSmall),
                for (final c in list.take(30))
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: MemberAvatar(widget.data.member(c.memberId)),
                    title: Text(choreNames[c.choreId] ?? '—'),
                    subtitle: Text(
                      fmt.formatMediumDate(
                        DateTime.fromMillisecondsSinceEpoch(c.doneAt),
                      ),
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Vorschlag ansehen und übernehmen.
class _ProposalSheet extends StatelessWidget {
  const _ProposalSheet({
    required this.proposal,
    required this.data,
    required this.ai,
  });

  final SplitProposal proposal;
  final ChoreData data;
  final bool ai;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final chores = {for (final c in data.chores) c.id: c};
    final entries = proposal.assignments.entries
        .where((e) => chores.containsKey(e.key))
        .toList()
      ..sort((a, b) => chores[a.key]!.name.compareTo(chores[b.key]!.name));
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                ai ? l10n.fairSplitAi : l10n.fairSplit,
                style: theme.textTheme.titleLarge,
              ),
            ),
            if (ai)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(l10n.aiSuggestionHint, style: theme.textTheme.bodySmall),
              ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final e in entries)
                    ListTile(
                      leading: MemberAvatar(data.member(e.value), size: 30),
                      title: Text(chores[e.key]!.name),
                      subtitle: Text(
                        [
                          data.member(e.value)?.name ?? '?',
                          if (proposal.reasons[e.key] != null)
                            proposal.reasons[e.key]!,
                        ].join(' · '),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Row(
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(l10n.commonCancel),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: Text(l10n.fairSplitApply),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
