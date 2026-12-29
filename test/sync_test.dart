import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:mai_household/data/app_database.dart';
import 'package:mai_household/data/data_context.dart';
import 'package:mai_household/data/repositories/chore_repository.dart';
import 'package:mai_household/data/repositories/household_repository.dart';
import 'package:mai_household/domain/chores/templates.dart';
import 'package:mai_household/sync/invite.dart';
import 'package:mai_household/sync/sync_crypto.dart';
import 'package:mai_household/sync/sync_engine.dart';
import 'package:mai_household/sync/sync_service.dart';

import 'helpers.dart';

Future<void> exchange(DataContext a, DataContext b) async {
  await SyncEngine(b).import(await SyncEngine(a).exportSince(0));
  await SyncEngine(a).import(await SyncEngine(b).exportSince(0));
}

void main() {
  test('zwei Geräte laufen zusammen, ohne Doppelte', () async {
    final a = await testContext(name: 'Lena');
    final b = await testContext(name: 'Tom');
    await addChore(a, 'Staubsaugen');
    await addChore(b, 'Bad putzen');

    await exchange(a, b);

    for (final ctx in [a, b]) {
      expect(await choreNames(ctx), {'Staubsaugen', 'Bad putzen'});
      final areas = await ctx.db.select(ctx.db.areas).get();
      expect(areas, hasLength(BuiltinArea.values.length));
      final members = await HouseholdRepository(ctx).members();
      expect(members.map((m) => m.name).toSet(), {'Lena', 'Tom'});
    }
  });

  test('spätere Änderung gewinnt, Löschungen kommen an', () async {
    final a = await testContext();
    final b = await testContext();
    final repoA = ChoreRepository(a);
    final repoB = ChoreRepository(b);
    final id = await addChore(a, 'Müll');
    await exchange(a, b);

    await repoB.updateChore(id, const ChoresCompanion(name: Value('Müll raus')));
    await exchange(a, b);
    expect(await choreNames(a), {'Müll raus'});

    await repoA.updateChore(id, const ChoresCompanion(name: Value('Gelber Sack')));
    await exchange(a, b);
    expect(await choreNames(b), {'Gelber Sack'});

    await repoB.deleteChore(id);
    await exchange(a, b);
    expect(await choreNames(a), isEmpty);
  });

  test('übernommene Zeilen werden an Dritte weitergereicht', () async {
    final a = await testContext();
    final b = await testContext();
    final c = await testContext();
    await addChore(a, 'Fenster');
    await exchange(a, b);
    // C kennt nur B.
    await SyncEngine(c).import(await SyncEngine(b).exportSince(0));
    expect(await choreNames(c), contains('Fenster'));
  });

  test('Import ist idempotent (keine Endlosschleife)', () async {
    final a = await testContext();
    final b = await testContext();
    await addChore(a, 'Blumen');
    await exchange(a, b);
    final seq = b.currentSeq;
    final again = await SyncEngine(b).import(await SyncEngine(a).exportSince(0));
    expect(again, 0);
    expect(b.currentSeq, seq);
  });

  test('Stand beim Familienserver wandert nicht per WLAN', () async {
    final a = await testContext();
    final b = await testContext();
    final id = await addChore(a, 'Wäsche');
    await a.db.customStatement(
      "UPDATE chores SET hub_rev = 42, hub_dirty = 0, hub_node = 'dev_a'",
    );
    final batch = await SyncEngine(a).exportSince(0);
    expect(batch['chores']!.single.keys.where((k) => k.startsWith('hub_')), isEmpty);
    await SyncEngine(b).import(batch);
    final row = await (b.db.select(b.db.chores)..where((t) => t.id.equals(id)))
        .getSingle();
    // Für B neu: muss B selbst noch hochladen.
    expect((row.hubRev, row.hubDirty), (0, true));
  });

  test('Verschlüsselung: falscher Schlüssel wird abgewiesen', () async {
    final k1 = SyncCrypto(SyncCrypto.newKey());
    final k2 = SyncCrypto(SyncCrypto.newKey());
    final sealed = await k1.seal({'x': 1});
    expect((await k1.open(sealed))['x'], 1);
    expect(() => k2.open(sealed), throwsA(isA<SyncAuthException>()));
  });

  test('Einladung: kodieren und lesen', () {
    final key = SyncCrypto.encodeKey(SyncCrypto.newKey());
    final invite = Invite(
      householdId: 'h1',
      key: key,
      deviceId: 'd1',
      name: 'Lena & Tom',
      addresses: const ['192.168.0.5:47232'],
    );
    final parsed = Invite.tryParse(invite.encode())!;
    expect(parsed.key, key);
    expect(parsed.name, 'Lena & Tom');
    expect(parsed.addresses, ['192.168.0.5:47232']);
    expect(Invite.tryParse('https://example.com'), isNull);
  });

  test('Abgleich über HTTP (localhost) mit Einladung', () async {
    final a = await testContext(name: 'Lena');
    final b = await testContext(name: 'Tom');
    await addChore(a, 'Honig');
    await addChore(b, 'Senf');
    final serviceA = SyncService(a);
    final serviceB = SyncService(b);
    addTearDown(serviceA.dispose);
    addTearDown(serviceB.dispose);

    final invite = await serviceA.createInvite();
    final local = Invite(
      householdId: invite.householdId,
      key: invite.key,
      deviceId: invite.deviceId,
      name: invite.name,
      addresses: ['127.0.0.1:${serviceA.port}'],
    );
    final reached = await serviceB.join(local, keepMine: true);
    expect(reached, isTrue);
    for (final ctx in [a, b]) {
      expect(await choreNames(ctx), {'Honig', 'Senf'});
    }

    // Folgeabgleich überträgt nur Neues.
    await addChore(a, 'Tee');
    final changed = await serviceB.syncWith(
      '127.0.0.1',
      serviceA.port!,
      deviceId: a.deviceId,
    );
    expect(changed, 1);
    final peers = await b.db.select(b.db.peers).get();
    expect(peers.single.name, 'Lena');
    expect(peers.single.theirSeq, greaterThan(0));
  });

  test('Beitritt ohne eigene Daten verwirft lokale Einträge', () async {
    final a = await testContext();
    final b = await testContext();
    await addChore(b, 'Alt');
    final serviceA = SyncService(a);
    final serviceB = SyncService(b);
    addTearDown(serviceA.dispose);
    addTearDown(serviceB.dispose);
    final invite = await serviceA.createInvite();
    await serviceB.join(
      Invite(
        householdId: invite.householdId,
        key: invite.key,
        deviceId: invite.deviceId,
        name: invite.name,
        addresses: ['127.0.0.1:${serviceA.port}'],
      ),
      keepMine: false,
    );
    expect(await choreNames(b), isEmpty);
    final areas = await (b.db.select(b.db.areas)
          ..where((t) => t.deleted.equals(false)))
        .get();
    expect(areas, isNotEmpty);
  });
}
