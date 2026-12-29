import 'package:drift/drift.dart';

import '../../domain/laundry/laundry.dart';
import '../app_database.dart';
import '../data_context.dart';

/// Ein Waschgang mit seinem aktuellen Zustand.
class LoadState {
  const LoadState(this.load, this.status, this.minutesLeft);

  final LaundryLoad load;
  final LaundryStatus status;
  final int minutesLeft;
}

/// Wäsche: Waschgänge starten, aufhängen/trocknen, wegräumen.
class LaundryRepository {
  LaundryRepository(this.ctx);

  final DataContext ctx;
  AppDatabase get db => ctx.db;

  /// Offene Waschgänge und die heute weggeräumten.
  Stream<List<LaundryLoad>> watchLoads() =>
      (db.select(db.laundryLoads)
            ..where((t) => t.deleted.equals(false) & _recent(t))
            ..orderBy([(t) => OrderingTerm(expression: t.endsAt)]))
          .watch();

  Future<List<LaundryLoad>> loads() =>
      (db.select(db.laundryLoads)
            ..where((t) => t.deleted.equals(false) & _recent(t))
            ..orderBy([(t) => OrderingTerm(expression: t.endsAt)]))
          .get();

  /// Noch nicht weggeräumt oder in den letzten 12 Stunden weggeräumt.
  Expression<bool> _recent($LaundryLoadsTable t) {
    final since = DateTime.now()
        .subtract(const Duration(hours: 12))
        .millisecondsSinceEpoch;
    return t.stage.isNotValue(LaundryStage.done.index) |
        t.doneAt.isBiggerOrEqualValue(since);
  }

  Stream<List<LaundryProgram>> watchPrograms() =>
      (db.select(db.laundryPrograms)
            ..where((t) => t.deleted.equals(false))
            ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
          .watch();

  /// Zustand jetzt, sortiert: zu tun zuerst.
  static List<LoadState> ranked(List<LaundryLoad> loads, DateTime now) {
    final out = [
      for (final l in loads)
        LoadState(
          l,
          Laundry.status(stage: l.stage, endsAt: l.endsAt, now: now),
          Laundry.minutesLeft(l.endsAt, now),
        ),
    ];
    out.sort(
      (a, b) => Laundry.compare(
        (status: a.status, endsAt: a.load.endsAt),
        (status: b.status, endsAt: b.load.endsAt),
      ),
    );
    return out;
  }

  Future<String> start({
    required String label,
    required int minutes,
    String? assigneeId,
    DateTime? now,
  }) async {
    final t = now ?? DateTime.now();
    final id = DataContext.newId();
    final s = ctx.stamp();
    await db
        .into(db.laundryLoads)
        .insert(
          LaundryLoadsCompanion.insert(
            id: id,
            updatedAt: s.updatedAt,
            seq: s.seq,
            label: label.trim(),
            startedAt: t.millisecondsSinceEpoch,
            endsAt: t.add(Duration(minutes: minutes)).millisecondsSinceEpoch,
            startedBy: Value(ctx.memberId),
            assigneeId: Value(assigneeId),
          ),
        );
    ctx.notifyChanged();
    return id;
  }

  /// Aufgehängt ([dryerMinutes] = null) oder in den Trockner.
  Future<void> hang(String id, {int? dryerMinutes, DateTime? now}) =>
      _write(
        id,
        LaundryLoadsCompanion(
          stage: Value(LaundryStage.drying.index),
          endsAt: Value(
            Laundry.dryingEndsAt(now ?? DateTime.now(), dryerMinutes: dryerMinutes),
          ),
        ),
      );

  /// Weggeräumt.
  Future<void> putAway(String id, {DateTime? now}) => _write(
    id,
    LaundryLoadsCompanion(
      stage: Value(LaundryStage.done.index),
      doneAt: Value((now ?? DateTime.now()).millisecondsSinceEpoch),
      doneBy: Value(ctx.memberId),
    ),
  );

  Future<void> assign(String id, String? memberId) =>
      _write(id, LaundryLoadsCompanion(assigneeId: Value(memberId)));

  Future<void> delete(String id) =>
      _write(id, const LaundryLoadsCompanion(deleted: Value(true)));

  /// Rückgängig: Zeile wieder auf den alten Stand (neuer Zeitstempel).
  Future<void> restore(LaundryLoad old) => _write(
    old.id,
    LaundryLoadsCompanion(
      stage: Value(old.stage),
      endsAt: Value(old.endsAt),
      doneAt: Value(old.doneAt),
      doneBy: Value(old.doneBy),
      deleted: Value(old.deleted),
    ),
  );

  Future<void> _write(String id, LaundryLoadsCompanion c) async {
    final s = ctx.stamp();
    await (db.update(db.laundryLoads)..where((t) => t.id.equals(id))).write(
      c.copyWith(updatedAt: Value(s.updatedAt), seq: Value(s.seq)),
    );
    ctx.notifyChanged();
  }

  Future<String> addProgram(String name, int minutes) async {
    final id = DataContext.newId();
    final count = (await db.select(db.laundryPrograms).get()).length;
    final s = ctx.stamp();
    await db
        .into(db.laundryPrograms)
        .insert(
          LaundryProgramsCompanion.insert(
            id: id,
            updatedAt: s.updatedAt,
            seq: s.seq,
            name: name.trim(),
            minutes: minutes,
            sortOrder: Value(count),
          ),
        );
    ctx.notifyChanged();
    return id;
  }

  Future<void> updateProgram(
    String id, {
    String? name,
    int? minutes,
    bool? deleted,
  }) async {
    final s = ctx.stamp();
    await (db.update(db.laundryPrograms)..where((t) => t.id.equals(id))).write(
      LaundryProgramsCompanion(
        name: name == null ? const Value.absent() : Value(name.trim()),
        minutes: minutes == null ? const Value.absent() : Value(minutes),
        deleted: deleted == null ? const Value.absent() : Value(deleted),
        updatedAt: Value(s.updatedAt),
        seq: Value(s.seq),
      ),
    );
    ctx.notifyChanged();
  }
}
