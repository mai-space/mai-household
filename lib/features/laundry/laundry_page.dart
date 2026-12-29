import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../data/app_database.dart';
import '../../data/repositories/household_repository.dart';
import '../../data/repositories/laundry_repository.dart';
import '../../domain/laundry/laundry.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import '../../widgets/labels.dart';

/// Live-Daten der Wäsche (Waschgänge, Programme, Personen) und ein Takt,
/// damit Restminuten und „fertig“ ohne Neustart stimmen.
class LaundryData extends ChangeNotifier {
  LaundryData(AppServices s) {
    _subs = [
      s.laundry.watchLoads().listen((v) => _set(() => loads = v)),
      s.laundry.watchPrograms().listen((v) => _set(() => programs = v)),
      s.household.watchMembers().listen((v) => _set(() => members = v)),
    ];
    _tick = Timer.periodic(const Duration(seconds: 30), (_) => notifyListeners());
  }

  late final List<StreamSubscription<Object?>> _subs;
  late final Timer _tick;
  List<LaundryLoad> loads = const [];
  List<LaundryProgram> programs = const [];
  List<Member> members = const [];

  List<LoadState> get ranked => LaundryRepository.ranked(loads, DateTime.now());

  Member? member(String? id) {
    for (final m in members) {
      if (m.id == id) return m;
    }
    return null;
  }

  void _set(VoidCallback f) {
    f();
    notifyListeners();
  }

  @override
  void dispose() {
    _tick.cancel();
    for (final s in _subs) {
      s.cancel();
    }
    super.dispose();
  }
}

class LaundryPage extends StatefulWidget {
  const LaundryPage({super.key});

  @override
  State<LaundryPage> createState() => _LaundryPageState();
}

class _LaundryPageState extends State<LaundryPage> {
  LaundryData? _data;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _data ??= LaundryData(context.services)..addListener(_changed);
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _data?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final data = _data!;
    final states = data.ranked;
    final open = states.where((s) => s.status != LaundryStatus.done).toList();
    final done = states.where((s) => s.status == LaundryStatus.done).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tabLaundry),
        actions: [
          IconButton(
            tooltip: l10n.laundryPrograms,
            icon: const Icon(Icons.tune),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => LaundryProgramsPage(data: data),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'laundry',
        onPressed: () => startLaundry(context, data),
        icon: const Icon(Icons.local_laundry_service_outlined),
        label: Text(l10n.laundryStart),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          if (open.isEmpty)
            EmptyState(
              icon: Icons.local_laundry_service_outlined,
              title: l10n.laundryEmpty,
              message: l10n.laundryEmptyHint,
            ),
          for (final s in open) LoadTile(state: s, data: data),
          if (done.isNotEmpty) ...[
            SectionHeader(l10n.laundryDoneToday, icon: Icons.check),
            for (final s in done) LoadTile(state: s, data: data),
          ],
        ],
      ),
    );
  }
}

/// Ein Waschgang: Name, Zustand, wer, und der nächste Schritt als Knopf.
class LoadTile extends StatelessWidget {
  const LoadTile({super.key, required this.state, required this.data});

  final LoadState state;
  final LaundryData data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final load = state.load;
    final who = data.member(load.assigneeId);
    final status = l10n.laundryStatusText(state.status, state.minutesLeft);
    final action = switch (state.status) {
      LaundryStatus.readyToHang || LaundryStatus.washing => (
        l10n.laundryHang,
        Icons.dry_cleaning_outlined,
      ),
      LaundryStatus.readyToPutAway || LaundryStatus.drying => (
        l10n.laundryPutAway,
        Icons.inventory_2_outlined,
      ),
      LaundryStatus.done => null,
    };
    final urgent = state.status.needsAction;
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      color: urgent ? theme.colorScheme.secondaryContainer : null,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _sheet(context),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Row(
            children: [
              Icon(
                state.status == LaundryStatus.done
                    ? Icons.check_circle_outline
                    : Icons.local_laundry_service_outlined,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(load.label, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(status, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              if (who != null) MemberAvatar(who, size: 26),
              if (action != null)
                IconButton(
                  iconSize: 30,
                  tooltip: action.$1,
                  icon: Icon(action.$2, color: theme.colorScheme.primary),
                  onPressed: () => advanceLoad(context, state),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _sheet(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      final l10n = sheetContext.l10n;
      final services = sheetContext.services;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                state.load.label,
                style: Theme.of(sheetContext).textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),
              if (state.status != LaundryStatus.done) ...[
                Text(l10n.laundryWho),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    ChoiceChip(
                      label: Text(l10n.choreAnyone),
                      selected: state.load.assigneeId == null,
                      onSelected: (_) {
                        Navigator.pop(sheetContext);
                        services.laundry.assign(state.load.id, null);
                      },
                    ),
                    for (final m in data.members)
                      if (m.kind != 'pet')
                        ChoiceChip(
                          avatar: MemberAvatar(m, size: 22),
                          label: Text(m.name),
                          selected: state.load.assigneeId == m.id,
                          onSelected: (_) {
                            Navigator.pop(sheetContext);
                            services.laundry.assign(state.load.id, m.id);
                          },
                        ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              TextButton.icon(
                icon: const Icon(Icons.delete_outline),
                label: Text(l10n.commonDelete),
                onPressed: () {
                  Navigator.pop(sheetContext);
                  final old = state.load;
                  services.laundry.delete(old.id);
                  showUndo(
                    context,
                    l10n.laundryDeleted(old.label),
                    undoLabel: l10n.commonUndo,
                    onUndo: () => services.laundry.restore(old),
                  );
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// Nächster Schritt: aufhängen bzw. in den Trockner, oder wegräumen.
Future<void> advanceLoad(BuildContext context, LoadState state) async {
  final services = context.services;
  final l10n = context.l10n;
  final old = state.load;
  final stage = LaundryStage.of(old.stage);
  if (stage == LaundryStage.washing) {
    final dryer = await showModalBottomSheet<int?>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.dry_cleaning_outlined),
              title: Text(l10n.laundryHangLine),
              onTap: () => Navigator.pop(context, 0),
            ),
            ListTile(
              leading: const Icon(Icons.wind_power_outlined),
              title: Text(l10n.laundryDryer),
              subtitle: Text(
                l10n.laundryMinutes(BuiltinLaundryProgram.dryer.minutes),
              ),
              onTap: () =>
                  Navigator.pop(context, BuiltinLaundryProgram.dryer.minutes),
            ),
            ListTile(
              leading: const Icon(Icons.inventory_2_outlined),
              title: Text(l10n.laundryPutAway),
              onTap: () => Navigator.pop(context, -1),
            ),
          ],
        ),
      ),
    );
    if (dryer == null) return;
    if (dryer < 0) {
      await services.laundry.putAway(old.id);
    } else {
      await services.laundry.hang(
        old.id,
        dryerMinutes: dryer == 0 ? null : dryer,
      );
    }
  } else {
    await services.laundry.putAway(old.id);
  }
  if (!context.mounted) return;
  showUndo(
    context,
    l10n.laundryUpdated(old.label),
    undoLabel: l10n.commonUndo,
    onUndo: () => services.laundry.restore(old),
  );
}

/// Waschgang starten: Programm antippen, optional Name und wer aufhängt.
Future<void> startLaundry(BuildContext context, LaundryData data) async {
  final services = context.services;
  final l10n = context.l10n;
  final picked = await showModalBottomSheet<LaundryProgram>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) => SafeArea(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.only(bottom: 12),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text(
              l10n.laundryStartTitle,
              style: Theme.of(sheetContext).textTheme.titleLarge,
            ),
          ),
          for (final p in data.programs)
            if (p.id != BuiltinLaundryProgram.dryer.id)
              ListTile(
                leading: const Icon(Icons.local_laundry_service_outlined),
                title: Text(l10n.laundryProgramName(p)),
                trailing: Text(l10n.laundryMinutes(p.minutes)),
                onTap: () => Navigator.pop(sheetContext, p),
              ),
        ],
      ),
    ),
  );
  if (picked == null || !context.mounted) return;
  await services.laundry.start(
    label: l10n.laundryProgramName(picked),
    minutes: picked.minutes,
  );
  if (!context.mounted) return;
  showMessage(
    context,
    l10n.laundryStarted(
      TimeOfDay.fromDateTime(
        DateTime.now().add(Duration(minutes: picked.minutes)),
      ).format(context),
    ),
  );
  services.scheduleReminders();
}

/// Waschprogramme: Namen und Dauer anpassen, eigene anlegen.
class LaundryProgramsPage extends StatelessWidget {
  const LaundryProgramsPage({super.key, required this.data});

  final LaundryData data;

  Future<void> _edit(BuildContext context, LaundryProgram? p) async {
    final l10n = context.l10n;
    final services = context.services;
    final name = await askText(
      context,
      title: p == null ? l10n.laundryProgramAdd : l10n.commonEdit,
      initial: p == null ? null : l10n.laundryProgramName(p),
      confirm: l10n.commonSave,
      cancel: l10n.commonCancel,
    );
    if (name == null || name.isEmpty || !context.mounted) return;
    final minutesText = await askText(
      context,
      title: l10n.laundryProgramMinutes,
      initial: '${p?.minutes ?? 60}',
      confirm: l10n.commonSave,
      cancel: l10n.commonCancel,
      keyboardType: TextInputType.number,
    );
    final minutes = int.tryParse(minutesText ?? '');
    if (minutes == null || minutes <= 0 || minutes > 24 * 60) return;
    if (p == null) {
      await services.laundry.addProgram(name, minutes);
    } else {
      await services.laundry.updateProgram(p.id, name: name, minutes: minutes);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: data,
      builder: (context, _) => Scaffold(
        appBar: AppBar(title: Text(l10n.laundryPrograms)),
        floatingActionButton: FloatingActionButton(
          heroTag: 'program',
          tooltip: l10n.laundryProgramAdd,
          onPressed: () => _edit(context, null),
          child: const Icon(Icons.add),
        ),
        body: ListView(
          children: [
            for (final p in data.programs)
              ListTile(
                title: Text(l10n.laundryProgramName(p)),
                subtitle: Text(l10n.laundryMinutes(p.minutes)),
                onTap: () => _edit(context, p),
                trailing: IconButton(
                  tooltip: l10n.commonDelete,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => context.services.laundry.updateProgram(
                    p.id,
                    deleted: true,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
