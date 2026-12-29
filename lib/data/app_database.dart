import 'package:drift/drift.dart';

import 'connection/connection.dart';

part 'app_database.g.dart';

/// Spalten jeder geteilten Tabelle.
///
/// * `id` — UUID oder feste ID eingebauter Einträge (`area-kitchen`).
/// * `updatedAt` — Zeitstempel (hybride Uhr im Format des Mai Hub:
///   Millisekunden << 16) der letzten Änderung; beim Zusammenführen gewinnt
///   der neuere Stand (pro Zeile).
/// * `seq` — lokale, streng steigende Änderungsnummer für den WLAN-Abgleich;
///   Geräte fragen „alles nach seq X“ ab. Auch übernommene Zeilen bekommen
///   eine neue lokale seq, damit sie an Dritte weitergereicht werden.
/// * `deleted` — Grabstein statt Löschen, damit Löschungen ankommen.
/// * `hubRev`/`hubDirty`/`hubNode` — Stand beim Familienserver (Mai Hub):
///   zuletzt bekannte Server-Revision, noch hochzuladen, Gerät der letzten
///   Änderung. Gehören nur zu diesem Gerät und wandern nie per WLAN.
mixin SyncColumns on Table {
  TextColumn get id => text()();
  IntColumn get updatedAt => integer()();
  IntColumn get seq => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  IntColumn get hubRev => integer().withDefault(const Constant(0))();
  BoolColumn get hubDirty => boolean().withDefault(const Constant(true))();
  TextColumn get hubNode => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// Profile (gemeinsam mit allen Mai-Apps, Hub-Sammlung `profile`)
// ---------------------------------------------------------------------------

/// Nutzerprofil. ID = Profil-ID im Mai Hub (UUID); jede Mai-App kennt
/// dieselben Personen. Felder wie im Protokoll § 9.
class Profiles extends Table with SyncColumns {
  TextColumn get name => text()();

  /// Kürzel (z. B. „L“), sonst aus dem Namen.
  TextColumn get short => text().withDefault(const Constant(''))();
  IntColumn get color => integer()();

  /// `adult`, `child` oder `pet`.
  TextColumn get kind => text().withDefault(const Constant('adult'))();
  IntColumn get birthYear => integer().nullable()();

  /// Konto im Mai Hub, wenn das Profil einer Person mit eigenem Konto gehört.
  TextColumn get userId => text().nullable()();

  /// Unbekannte Felder des Hub-Datensatzes (JSON), damit andere Apps beim
  /// Zurückschreiben nichts verlieren (`managed_by`, `avatar_blob` …).
  TextColumn get extra => text().withDefault(const Constant('{}'))();
}

/// Haushalts-Einstellungen je Profil. ID = Profil-ID.
@DataClassName('MemberPref')
class Members extends Table with SyncColumns {
  /// Pausiert (Urlaub): wird bei „reihum“ übersprungen.
  BoolColumn get paused => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  /// Macht im Haushalt mit (Kinder/Haustiere aus anderen Apps nicht immer).
  BoolColumn get active => boolean().withDefault(const Constant(true))();
}

// ---------------------------------------------------------------------------
// Aufgaben
// ---------------------------------------------------------------------------

class Areas extends Table with SyncColumns {
  TextColumn get name => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

class Chores extends Table with SyncColumns {
  TextColumn get name => text()();
  TextColumn get areaId => text()();
  IntColumn get effortMinutes => integer().withDefault(const Constant(15))();

  /// `Recurrence`-Index.
  IntColumn get recurrence => integer().withDefault(const Constant(0))();
  IntColumn get intervalDays => integer().withDefault(const Constant(7))();
  IntColumn get weekdays => integer().withDefault(const Constant(0))();
  IntColumn get dueDate => integer().nullable()();

  /// `Assignment`-Index: niemand, Person, reihum.
  IntColumn get assignment => integer().withDefault(const Constant(0))();
  TextColumn get assigneeId => text().nullable()();
  IntColumn get lastDoneAt => integer().nullable()();
  TextColumn get lastDoneBy => text().nullable()();
  IntColumn get snoozedUntil => integer().nullable()();
  BoolColumn get remind => boolean().withDefault(const Constant(true))();
  IntColumn get createdAt => integer()();
}

class ChoreCompletions extends Table with SyncColumns {
  TextColumn get choreId => text()();
  TextColumn get memberId => text().nullable()();
  IntColumn get doneAt => integer()();
  IntColumn get effortMinutes => integer().withDefault(const Constant(0))();
}

class WastePickups extends Table with SyncColumns {
  /// `WasteType`-Index.
  IntColumn get type => integer()();

  /// Tag als `yyyy-MM-dd`.
  TextColumn get day => text()();
  TextColumn get assigneeId => text().nullable()();
}

// ---------------------------------------------------------------------------
// Wäsche
// ---------------------------------------------------------------------------

/// Ein Waschgang: läuft → fertig (aufhängen/trocknen) → weggeräumt.
class LaundryLoads extends Table with SyncColumns {
  /// Freitext, z. B. „Buntwäsche 40°“ oder „Handtücher“.
  TextColumn get label => text()();

  /// `LaundryStage`-Index.
  IntColumn get stage => integer().withDefault(const Constant(0))();
  IntColumn get startedAt => integer()();

  /// Ende des Programms (Erinnerung „Wäsche ist fertig“).
  IntColumn get endsAt => integer()();
  TextColumn get startedBy => text().nullable()();

  /// Wer aufhängt/wegräumt (Profil-ID); `null` = wer Zeit hat.
  TextColumn get assigneeId => text().nullable()();
  IntColumn get doneAt => integer().nullable()();
  TextColumn get doneBy => text().nullable()();
}

/// Waschprogramme zum schnellen Starten (Name + Dauer).
class LaundryPrograms extends Table with SyncColumns {
  TextColumn get name => text()();
  IntColumn get minutes => integer()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

// ---------------------------------------------------------------------------
// Nur lokal (nicht geteilt)
// ---------------------------------------------------------------------------

class LocalSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Abhol-Stand je Space beim Familienserver (Mai Hub).
class HubState extends Table {
  TextColumn get spaceId => text()();
  IntColumn get cursor => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {spaceId};
}

/// Bekannte Geräte im Haushalt und Sync-Stand (WLAN, ohne Server).
class Peers extends Table {
  TextColumn get deviceId => text()();
  TextColumn get name => text()();
  TextColumn get lastAddress => text().nullable()();
  IntColumn get lastSyncAt => integer().nullable()();

  /// Höchste seq des Partners, die wir schon haben.
  IntColumn get theirSeq => integer().withDefault(const Constant(0))();

  /// Höchste eigene seq, die der Partner bestätigt hat.
  IntColumn get ourSeqAcked => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {deviceId};
}

@DriftDatabase(
  tables: [
    Profiles,
    Members,
    Areas,
    Chores,
    ChoreCompletions,
    WastePickups,
    LaundryLoads,
    LaundryPrograms,
    LocalSettings,
    HubState,
    Peers,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? openAppDatabase());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _createIndexes();
    },
    // Version 2 ist der Neuanfang (Haushalt ohne Küche/Einkauf, Profile,
    // Familienserver): Bestände der Vorabversion werden verworfen, die App
    // richtet sich neu ein. Ab hier wieder nur additive Schritte, je ein
    // `if (from < n)`-Block.
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        final tables = await customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'table' "
          "AND name NOT LIKE 'sqlite_%'",
        ).get();
        for (final t in tables) {
          await customStatement('DROP TABLE IF EXISTS "${t.read<String>('name')}"');
        }
        await m.createAll();
        await _createIndexes();
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = OFF');
    },
  );

  Future<void> _createIndexes() async {
    for (final table in syncTableNames) {
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_${table}_seq ON $table (seq)',
      );
    }
    for (final table in syncTableNames) {
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_${table}_hub ON $table (hub_dirty)',
      );
      // Jede lokale Änderung (neuer Zeitstempel) muss zum Familienserver.
      // Der Hub-Abgleich setzt `hub_dirty` danach in einem eigenen Schritt
      // zurück, wenn er selbst geschrieben hat.
      await customStatement(
        'CREATE TRIGGER IF NOT EXISTS trg_${table}_hub_dirty '
        'AFTER UPDATE OF updated_at ON $table '
        'WHEN NEW.updated_at <> OLD.updated_at '
        "BEGIN UPDATE $table SET hub_dirty = 1, hub_node = '' "
        'WHERE id = NEW.id; END',
      );
    }
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_chore_completions_chore '
      'ON chore_completions (chore_id, done_at)',
    );
  }

  /// SQL-Namen aller geteilten Tabellen (Reihenfolge = Sync-Reihenfolge).
  static const syncTableNames = [
    'profiles',
    'members',
    'areas',
    'chores',
    'chore_completions',
    'waste_pickups',
    'laundry_programs',
    'laundry_loads',
  ];

  /// Tabellen im gemeinsamen Hub-Bereich (`hub`, Profile) — alle anderen
  /// geteilten Tabellen liegen im Bereich `household`.
  static const hubTables = {'profiles'};
}
