import 'dart:convert';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mai_household/data/app_database.dart';
import 'package:mai_household/data/data_context.dart';
import 'package:mai_household/data/repositories/household_repository.dart';
import 'package:mai_household/data/repositories/laundry_repository.dart';
import 'package:mai_household/domain/chores/fair_split.dart';
import 'package:mai_household/domain/chores/schedule.dart';
import 'package:mai_household/domain/laundry/laundry.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

import 'helpers.dart';

void main() {
  group('Wäsche', () {
    final t0 = DateTime(2026, 12, 29, 10);

    test('Zustand aus Schritt und Uhrzeit', () {
      final end = t0.add(const Duration(minutes: 90)).millisecondsSinceEpoch;
      expect(
        Laundry.status(stage: 0, endsAt: end, now: t0),
        LaundryStatus.washing,
      );
      expect(Laundry.minutesLeft(end, t0), 90);
      expect(
        Laundry.minutesLeft(end, t0.add(const Duration(seconds: 30))),
        90,
        reason: 'aufgerundet',
      );
      final later = t0.add(const Duration(minutes: 91));
      expect(
        Laundry.status(stage: 0, endsAt: end, now: later),
        LaundryStatus.readyToHang,
      );
      expect(Laundry.minutesLeft(end, later), 0);
      expect(
        Laundry.status(stage: 1, endsAt: end, now: t0),
        LaundryStatus.drying,
      );
      expect(
        Laundry.status(stage: 1, endsAt: end, now: later),
        LaundryStatus.readyToPutAway,
      );
      expect(Laundry.status(stage: 2, endsAt: end, now: t0), LaundryStatus.done);
      // Unbekannter Schritt (neuere Version) → wie Waschen.
      expect(LaundryStage.of(9), LaundryStage.washing);
    });

    test('Trocknen: Trockner nach Programm, Ständer über Nacht', () {
      expect(
        Laundry.dryingEndsAt(t0, dryerMinutes: 90),
        t0.add(const Duration(minutes: 90)).millisecondsSinceEpoch,
      );
      expect(
        Laundry.dryingEndsAt(t0),
        t0.add(const Duration(hours: Laundry.lineDryHours)).millisecondsSinceEpoch,
      );
    });

    test('Waschgang: starten, aufhängen, wegräumen, rückgängig', () async {
      final ctx = await testContext();
      final repo = LaundryRepository(ctx);
      final id = await repo.start(label: 'Buntwäsche', minutes: 60, now: t0);
      var load = (await repo.loads()).single;
      expect(load.startedBy, ctx.memberId);
      expect(load.endsAt, t0.add(const Duration(hours: 1)).millisecondsSinceEpoch);

      await repo.hang(id, now: t0.add(const Duration(hours: 1)));
      load = (await repo.loads()).single;
      expect(LaundryStage.of(load.stage), LaundryStage.drying);

      final before = load;
      await repo.putAway(id);
      load = (await repo.loads()).single;
      expect(LaundryStage.of(load.stage), LaundryStage.done);
      expect(load.doneBy, ctx.memberId);

      await repo.restore(before);
      expect(LaundryStage.of((await repo.loads()).single.stage), LaundryStage.drying);
    });

    test('zu tun steht oben', () async {
      final ctx = await testContext();
      final repo = LaundryRepository(ctx);
      final now = DateTime.now();
      await repo.start(label: 'läuft', minutes: 30, now: now);
      await repo.start(
        label: 'fertig',
        minutes: 30,
        now: now.subtract(const Duration(hours: 1)),
      );
      final ranked = LaundryRepository.ranked(await repo.loads(), now);
      expect(ranked.map((l) => l.load.label), ['fertig', 'läuft']);
      expect(ranked.first.status, LaundryStatus.readyToHang);
    });
  });

  group('Fair verteilen', () {
    const people = [
      SplitPerson(id: 'lena', kind: 'adult'),
      SplitPerson(id: 'tom', kind: 'adult'),
      SplitPerson(id: 'mia', kind: 'child', share: 0.5),
    ];
    const chores = [
      SplitChore(id: 'bad', name: 'Bad', minutes: 45, perWeek: 1),
      SplitChore(id: 'saugen', name: 'Saugen', minutes: 15, perWeek: 2),
      SplitChore(id: 'muell', name: 'Müll', minutes: 5, perWeek: 3.5),
      SplitChore(id: 'blumen', name: 'Blumen', minutes: 5, perWeek: 2),
      SplitChore(id: 'fenster', name: 'Fenster', minutes: 60, perWeek: 0),
    ];

    test('Wochen-Häufigkeit', () {
      expect(SplitChore.perWeekOf(recurrence: Recurrence.floating, intervalDays: 14), 0.5);
      expect(SplitChore.perWeekOf(recurrence: Recurrence.weekly, weekdays: 0x15), 3);
      expect(SplitChore.perWeekOf(recurrence: Recurrence.once), 0);
    });

    test('ohne KI: ausgeglichen nach Anteil, Einmaliges bleibt draußen', () {
      final p = FairSplit.balance(chores, people);
      expect(p.assignments.keys.toSet(), {'bad', 'saugen', 'muell', 'blumen'});
      final load = p.load(chores);
      // Kind bekommt höchstens etwa halb so viel wie ein Erwachsener.
      expect(load['mia'] ?? 0, lessThanOrEqualTo((load['lena']! + load['tom']!) / 2));
      expect(load.values.every((v) => v > 0), isTrue);
      // Gleiche Eingabe → gleicher Vorschlag.
      expect(FairSplit.balance(chores, people).assignments, p.assignments);
    });

    test('bisherige Zuständige bleiben, wenn es fair ist', () {
      const mine = [
        SplitChore(id: 'a', name: 'A', minutes: 10, perWeek: 1, current: 'tom'),
        SplitChore(id: 'b', name: 'B', minutes: 10, perWeek: 1, current: 'tom'),
      ];
      final p = FairSplit.balance(mine, people.take(2).toList());
      expect(p.assignments.values.toSet(), {'lena', 'tom'});
      expect(p.assignments.values.where((v) => v == 'tom'), hasLength(1));
    });

    test('KI-Anfrage enthält keine Namen von Personen', () {
      final req = FairSplit.request(chores, people);
      final text = jsonEncode(req.messages);
      expect(text, isNot(contains('lena')));
      expect(text, contains('P1'));
      expect(req.refs, {'P1': 'lena', 'P2': 'tom', 'P3': 'mia'});
      expect(text, isNot(contains('fenster')), reason: 'nur Wiederkehrendes');
    });

    test('KI-Antwort wird geprüft und ergänzt', () {
      final req = FairSplit.request(chores, people);
      final raw = '```json\n${jsonEncode({
        'assignments': [
          {'chore': 'bad', 'person': 'P2', 'reason': 'Tom hat Zeit'},
          {'chore': 'bad', 'person': 'P1'},
          {'chore': 'gibts-nicht', 'person': 'P1'},
          {'chore': 'muell', 'person': 'P9'},
          {'chore': 'blumen', 'person': 'P3'},
        ],
      })}\n```';
      final p = FairSplit.parse(raw, req.refs, chores, people);
      expect(p.assignments['bad'], 'tom');
      expect(p.assignments['blumen'], 'mia');
      expect(p.reasons['bad'], 'Tom hat Zeit');
      // Ausgelassenes ohne KI ergänzt.
      expect(p.assignments.keys.toSet(), {'bad', 'saugen', 'muell', 'blumen'});
      expect(() => FairSplit.parse('kein json', req.refs, chores, people),
          throwsFormatException);
      expect(() => FairSplit.parse('{"assignments":[]}', req.refs, chores, people),
          throwsFormatException);
    });

    test('Haustiere machen nicht mit, Kinder halb', () {
      expect(FairSplit.shareOf('pet'), 0);
      expect(FairSplit.shareOf('child'), 0.5);
      expect(FairSplit.shareOf('adult'), 1);
    });
  });

  test('Profile: Art und Pause, Haustier nicht in der Reihum-Liste', () async {
    final ctx = await testContext(name: 'Lena');
    final repo = HouseholdRepository(ctx);
    final mia = await repo.add('Mia', kind: 'child');
    await repo.add('Bello', kind: 'pet');
    await repo.update(mia, paused: true);
    final all = await repo.members();
    expect(all.map((m) => (m.name, m.kind)).toList(), [
      ('Lena', 'adult'),
      ('Mia', 'child'),
      ('Bello', 'pet'),
    ]);
    expect(all[1].paused, isTrue);
    // Ausblenden lässt das gemeinsame Profil bestehen.
    await repo.setActive(mia, false);
    expect((await repo.members()).map((m) => m.name), isNot(contains('Mia')));
    final profile = await (ctx.db.select(ctx.db.profiles)
          ..where((t) => t.id.equals(mia)))
        .getSingle();
    expect(profile.deleted, isFalse);
  });

  test('Auslöser: lokale Änderung markiert für den Familienserver', () async {
    final ctx = await testContext();
    final id = await addChore(ctx, 'Saugen');
    await ctx.db.customStatement('UPDATE chores SET hub_dirty = 0');
    // Ohne neuen Zeitstempel (z. B. Server-Revision merken): bleibt sauber.
    await ctx.db.customStatement('UPDATE chores SET hub_rev = 3');
    var row = await (ctx.db.select(ctx.db.chores)..where((t) => t.id.equals(id))).getSingle();
    expect(row.hubDirty, isFalse);
    final s = ctx.stamp();
    await (ctx.db.update(ctx.db.chores)..where((t) => t.id.equals(id))).write(
      ChoresCompanion(name: const Value('Saugen!'), updatedAt: Value(s.updatedAt)),
    );
    row = await (ctx.db.select(ctx.db.chores)..where((t) => t.id.equals(id))).getSingle();
    expect(row.hubDirty, isTrue);
    expect(row.hubRev, 3);
  });

  test('Uhr im Hub-Format (ms << 16), nie rückwärts', () {
    var wall = 1000;
    final c = HybridClock(wallClock: () => wall);
    final a = c.now();
    final b = c.now();
    expect(a, 1000 << 16);
    expect(b, a + 1);
    wall = 900;
    expect(c.now(), greaterThan(b));
    expect(HybridClock.millisOf(a), 1000);
  });

  test('Vorabversion (Schema 1) wird beim Öffnen frisch angelegt', () async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final raw = sqlite.sqlite3.openInMemory();
    raw.execute('CREATE TABLE recipes (id TEXT PRIMARY KEY, title TEXT)');
    raw.execute("INSERT INTO recipes VALUES ('r1', 'Lasagne')");
    raw.execute('CREATE TABLE local_settings (key TEXT PRIMARY KEY, value TEXT)');
    raw.execute("INSERT INTO local_settings VALUES ('onboarded', '1')");
    raw.execute('PRAGMA user_version = 1');
    final db = AppDatabase(NativeDatabase.opened(raw));
    final ctx = DataContext(db);
    await ctx.load();
    final tables = await db
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'table'")
        .get();
    final names = tables.map((r) => r.read<String>('name')).toSet();
    expect(names, containsAll(['profiles', 'laundry_loads', 'hub_state']));
    expect(names, isNot(contains('recipes')));
    // Neu einrichten (Onboarding), keine alten Einstellungen.
    expect(await ctx.setting(SettingKeys.onboarded), isNull);
    await db.close();
  });
}
