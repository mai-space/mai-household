import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:mai_hub_client/mai_hub_client.dart';

import '../data/app_database.dart';
import '../data/data_context.dart';
import '../data/repositories/household_repository.dart';
import '../sync/sync_engine.dart';

/// Bereiche des Familienservers, die der Haushalt nutzt.
abstract final class HubApps {
  /// App-Namensraum des Haushalts (Protokoll § 8).
  static const household = 'household';

  /// Gemeinsamer Bereich aller Mai-Apps (Profile, § 9).
  static const hub = 'hub';
}

/// Brücke zwischen [HubSync] und der drift-Datenbank (CLIENT-GUIDE § 5).
///
/// * Sammlung = Tabellenname (stabil), Profile als `profile` im Bereich
///   `hub`; Schlüssel = Primärschlüssel.
/// * Inhalt `d` = Zeile ohne `id`/`updated_at`/`seq`/`deleted`/`hub_*`,
///   Profile in den Feldern aus § 9 (unbekannte Felder bleiben erhalten).
/// * Fremde Stände werden tolerant gelesen: unbekannte Felder ignoriert,
///   fehlende behalten ihren Wert bzw. Standard.
///
/// Jede Tabelle gehört genau zu einem Space ([spaceApps]: Space-ID → App).
class DriftHubAdapter implements HubSyncAdapter {
  DriftHubAdapter(this.ctx, this.spaceApps, {required this.deviceId});

  final DataContext ctx;
  final Map<String, String> spaceApps;

  /// Geräte-ID beim Hub (für eigene Zeilen ohne `hub_node`).
  final String deviceId;

  AppDatabase get db => ctx.db;

  /// Tabellen, die sich durch Abholen geändert haben (für Benachrichtigung).
  final touched = <String>{};

  static const profileCollection = 'profile';

  /// Sammlung des gemeinsamen Bereichs mit dem Familiennamen.
  static const familyCollection = 'family';

  /// Familienname, falls beim Abholen gesehen.
  String? familyName;

  /// Familienname, der noch in den gemeinsamen Familienbereich soll
  /// (nach dem Anlegen einer Familie) — mit Zeitstempel.
  ({String name, int hlc})? pendingFamilyName;
  bool familyNamePushed = false;

  static String collectionOf(String table) =>
      table == 'profiles' ? profileCollection : table;

  static String? tableOf(String app, String collection) {
    if (app == HubApps.hub) {
      return collection == profileCollection ? 'profiles' : null;
    }
    if (collection == 'profiles') return null;
    return AppDatabase.syncTableNames.contains(collection) &&
            !AppDatabase.hubTables.contains(collection)
        ? collection
        : null;
  }

  List<String> _tables(String spaceId) {
    final app = spaceApps[spaceId];
    if (app == null) return const [];
    return [
      for (final t in AppDatabase.syncTableNames)
        if ((app == HubApps.hub) == AppDatabase.hubTables.contains(t)) t,
    ];
  }

  late final Map<String, List<String>> _columns = {
    for (final t in db.allTables)
      if (AppDatabase.syncTableNames.contains(t.actualTableName))
        t.actualTableName: [for (final c in t.$columns) c.name],
  };

  static const _meta = {'id', 'updated_at', 'seq', 'deleted'};

  // --- Abhol-Stand ---------------------------------------------------------

  @override
  Future<int> cursor(String spaceId) async {
    final row = await (db.select(
      db.hubState,
    )..where((t) => t.spaceId.equals(spaceId))).getSingleOrNull();
    return row?.cursor ?? 0;
  }

  @override
  Future<void> saveCursor(String spaceId, int cursor) => db
      .into(db.hubState)
      .insertOnConflictUpdate(
        HubStateCompanion.insert(spaceId: spaceId, cursor: Value(cursor)),
      );

  // --- Hochladen -----------------------------------------------------------

  @override
  Future<List<LocalRecord>> pending(String spaceId) async {
    final out = <LocalRecord>[];
    final family = pendingFamilyName;
    if (family != null && spaceApps[spaceId] == HubApps.hub) {
      out.add(
        LocalRecord(
          collection: familyCollection,
          key: 'main',
          hlc: family.hlc,
          baseRev: 0,
          data: {'name': family.name},
        ),
      );
    }
    for (final table in _tables(spaceId)) {
      final rows = await db
          .customSelect('SELECT * FROM $table WHERE hub_dirty = 1')
          .get();
      for (final r in rows) {
        final row = r.data;
        final deleted = _bool(row['deleted']);
        out.add(
          LocalRecord(
            collection: collectionOf(table),
            key: row['id'] as String,
            hlc: row['updated_at'] as int,
            baseRev: (row['hub_rev'] as int?) ?? 0,
            deleted: deleted,
            data: deleted ? const {} : await _data(table, row),
          ),
        );
      }
    }
    return out;
  }

  Future<Map<String, dynamic>> _data(
    String table,
    Map<String, Object?> row,
  ) async {
    if (table == 'profiles') {
      final p = await (db.select(
        db.profiles,
      )..where((t) => t.id.equals(row['id'] as String))).getSingle();
      return HouseholdRepository.profileToHub(p);
    }
    return {
      for (final e in row.entries)
        if (!_meta.contains(e.key) && !SyncEngine.isLocalColumn(e.key))
          e.key: _json(table, e.key, e.value),
    };
  }

  /// Wahrheitswerte als JSON-bool (SQLite liefert 0/1).
  Object? _json(String table, String column, Object? v) {
    final info = db.allTables.firstWhere((t) => t.actualTableName == table);
    final col = info.columnsByName[column];
    if (col != null && col.type == DriftSqlType.bool && v is int) return v != 0;
    return v;
  }

  static bool _bool(Object? v) => v == true || v == 1;

  @override
  Future<void> markPushed(
    String spaceId,
    String collection,
    String key,
    int rev,
    int hlc,
  ) async {
    final app = spaceApps[spaceId] ?? '';
    if (app == HubApps.hub && collection == familyCollection) {
      familyNamePushed = true;
      return;
    }
    final table = tableOf(app, collection);
    if (table == null) return;
    // `updated_at` bleibt gleich → der Auslöser für „geändert“ greift nicht.
    await db.customStatement(
      'UPDATE $table SET hub_rev = ?, '
      'hub_dirty = CASE WHEN updated_at = ? THEN 0 ELSE hub_dirty END '
      'WHERE id = ?',
      [rev, hlc, key],
    );
  }

  // --- Abholen -------------------------------------------------------------

  @override
  Future<LocalVersion?> localVersion(
    String spaceId,
    String collection,
    String key,
  ) async {
    final app = spaceApps[spaceId] ?? '';
    if (app == HubApps.hub && collection == familyCollection) return null;
    final table = tableOf(app, collection);
    // Unbekannte Sammlung (z. B. `diet` anderer Apps): nicht übernehmen.
    if (table == null) return const LocalVersion(1 << 62, '~');
    final row = await db
        .customSelect(
          'SELECT updated_at, hub_node FROM $table WHERE id = ?',
          variables: [Variable.withString(key)],
        )
        .getSingleOrNull();
    if (row == null) return null;
    final node = row.read<String>('hub_node');
    return LocalVersion(row.read<int>('updated_at'), node.isEmpty ? deviceId : node);
  }

  @override
  Future<void> applyRemote(
    String spaceId,
    RemoteRecord r, {
    required bool apply,
  }) async {
    ctx.clock.observe(r.hlc);
    final app = spaceApps[spaceId] ?? '';
    if (app == HubApps.hub && r.collection == familyCollection) {
      final name = r.data['name'];
      if (name is String && !r.deleted) familyName = name;
      // Es gibt schon einen Namen; unserer ist dann erledigt.
      familyNamePushed = true;
      return;
    }
    final table = tableOf(app, r.collection);
    if (table == null) return;
    final exists = await db
        .customSelect(
          'SELECT id FROM $table WHERE id = ?',
          variables: [Variable.withString(r.key)],
        )
        .getSingleOrNull();
    if (!apply) {
      if (exists != null) {
        await db.customStatement(
          'UPDATE $table SET hub_rev = ? WHERE id = ?',
          [r.rev, r.key],
        );
      }
      return;
    }
    final values = <String, Object?>{};
    if (!r.deleted) {
      if (table == 'profiles') {
        final previous = await (db.select(
          db.profiles,
        )..where((t) => t.id.equals(r.key))).getSingleOrNull();
        final c = HouseholdRepository.profileFromHub(
          r.key,
          r.data,
          updatedAt: r.hlc,
          seq: 0,
          previous: previous,
        );
        for (final e in c.toColumns(false).entries) {
          if (_meta.contains(e.key) || SyncEngine.isLocalColumn(e.key)) {
            continue;
          }
          values[e.key] = (e.value as Variable).value;
        }
      } else {
        final columns = _columns[table]!;
        for (final e in r.data.entries) {
          if (!columns.contains(e.key)) continue;
          if (_meta.contains(e.key) || SyncEngine.isLocalColumn(e.key)) {
            continue;
          }
          values[e.key] = _sql(e.value);
        }
      }
    }
    values['updated_at'] = r.hlc;
    values['seq'] = ctx.nextSeq();
    values['deleted'] = r.deleted ? 1 : 0;
    values['hub_rev'] = r.rev;
    values['hub_node'] = r.node;
    try {
      if (exists != null) {
        final names = values.keys.toList();
        await db.customStatement(
          'UPDATE $table SET ${names.map((n) => '$n = ?').join(', ')} '
          'WHERE id = ?',
          [...values.values, r.key],
        );
      } else {
        if (r.deleted) return; // Nichts zu löschen.
        values['id'] = r.key;
        values['hub_dirty'] = 0;
        final names = values.keys.toList();
        await db.customStatement(
          'INSERT INTO $table (${names.join(', ')}) '
          'VALUES (${List.filled(names.length, '?').join(', ')})',
          values.values.toList(),
        );
      }
      // Der Auslöser hat die Zeile als „geändert“ markiert — sie kommt aber
      // vom Server, also nicht wieder hochladen.
      await db.customStatement(
        'UPDATE $table SET hub_dirty = 0, hub_node = ? WHERE id = ?',
        [r.node, r.key],
      );
      touched.add(table);
    } on Object {
      // Unvollständiger Datensatz (z. B. Pflichtfeld fehlt): überspringen,
      // nur die Revision merken.
      if (exists != null) {
        await db.customStatement(
          'UPDATE $table SET hub_rev = ? WHERE id = ?',
          [r.rev, r.key],
        );
      }
    }
  }

  static Object? _sql(Object? v) => switch (v) {
    bool b => b ? 1 : 0,
    int() || double() || String() || null => v,
    _ => jsonEncode(v),
  };

  /// drift über geänderte Tabellen informieren (Listen aktualisieren sich).
  void notify() {
    if (touched.isEmpty) return;
    db.notifyUpdates({
      for (final t in db.allTables)
        if (touched.contains(t.actualTableName))
          TableUpdate.onTable(t, kind: UpdateKind.update),
    });
    touched.clear();
  }
}
