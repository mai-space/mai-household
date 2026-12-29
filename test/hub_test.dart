import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:mai_hub_client/mai_hub_client.dart';
import 'package:mai_household/data/app_database.dart';
import 'package:mai_household/data/data_context.dart';
import 'package:mai_household/data/repositories/chore_repository.dart';
import 'package:mai_household/data/repositories/household_repository.dart';
import 'package:mai_household/data/repositories/laundry_repository.dart';
import 'package:mai_household/hub/hub_adapter.dart';
import 'package:mai_household/hub/hub_service.dart';

import 'helpers.dart';

const _hubSpace = 'spc_hub';
const _hhSpace = 'spc_household';
const _spaces = {_hubSpace: HubApps.hub, _hhSpace: HubApps.household};

DriftHubAdapter _adapter(DataContext ctx, String device) =>
    DriftHubAdapter(ctx, _spaces, deviceId: device);

/// Simuliert den Server: Ausstehendes von [from] hochladen (mit Revision)
/// und bei [to] einspielen — wie `HubSync.syncSpace`, nur ohne Netz.
Future<int> _relay(
  DataContext from,
  DataContext to, {
  required Map<String, int> revs,
  String fromDevice = 'dev_a',
  String toDevice = 'dev_b',
}) async {
  final a = _adapter(from, fromDevice);
  final b = _adapter(to, toDevice);
  var n = 0;
  for (final space in _spaces.keys) {
    for (final l in await a.pending(space)) {
      final key = '${l.collection}/${l.key}';
      final rev = revs[key] = (revs[key] ?? 0) + 1;
      await a.markPushed(space, l.collection, l.key, rev, l.hlc);
      final r = RemoteRecord(
        collection: l.collection,
        key: l.key,
        hlc: l.hlc,
        node: fromDevice,
        by: 'usr_a',
        deleted: l.deleted,
        // Wie über das Netz: einmal durch JSON.
        data: (jsonDecode(jsonEncode(l.data)) as Map).cast<String, dynamic>(),
        rev: rev,
      );
      final wins = HubSync.remoteWins(
        r,
        await b.localVersion(space, r.collection, r.key),
      );
      await b.applyRemote(space, r, apply: wins);
      n++;
    }
  }
  b.notify();
  return n;
}

void main() {
  test('Tabellen landen im richtigen Bereich, Profile nach Protokoll § 9', () async {
    final ctx = await testContext(name: 'Lena');
    await addChore(ctx, 'Staubsaugen');
    final a = _adapter(ctx, 'dev_a');

    final hub = await a.pending(_hubSpace);
    expect(hub.map((r) => r.collection).toSet(), {'profile'});
    final me = hub.single;
    expect(me.key, ctx.memberId);
    expect(me.data['name'], 'Lena');
    expect(me.data['kind'], 'adult');
    expect(me.data['color'], matches(RegExp(r'^#[0-9A-F]{6}$')));

    final household = await a.pending(_hhSpace);
    final collections = household.map((r) => r.collection).toSet();
    expect(collections, containsAll(['chores', 'members']));
    expect(collections, isNot(contains('profile')));
    // Vorbelegte Bereiche (Zeitstempel 1) müssen nicht hoch.
    expect(collections, isNot(contains('areas')));
    final chore = household.firstWhere((r) => r.collection == 'chores');
    expect(chore.data['name'], 'Staubsaugen');
    expect(chore.data['remind'], isTrue, reason: 'bool als JSON-bool');
    expect(chore.data.keys.where((k) => k.startsWith('hub_')), isEmpty);
    expect(chore.data.containsKey('seq'), isFalse);
  });

  test('zwei Geräte über den Server: zusammenführen, ändern, löschen', () async {
    final a = await testContext(name: 'Lena');
    final b = await testContext(name: 'Tom');
    final revs = <String, int>{};
    final id = await addChore(a, 'Bad putzen');
    await LaundryRepository(a).start(label: 'Buntwäsche', minutes: 90);

    await _relay(a, b, revs: revs);
    await _relay(b, a, revs: revs, fromDevice: 'dev_b', toDevice: 'dev_a');
    for (final ctx in [a, b]) {
      expect(await choreNames(ctx), {'Bad putzen'});
      final names = (await HouseholdRepository(ctx).members()).map((m) => m.name);
      expect(names.toSet(), {'Lena', 'Tom'});
      expect((await LaundryRepository(ctx).loads()).single.label, 'Buntwäsche');
    }

    // Nichts mehr ausstehend: Übernommenes wird nicht zurückgeschickt.
    expect(await _relay(a, b, revs: revs), 0);
    expect(
      await _relay(b, a, revs: revs, fromDevice: 'dev_b', toDevice: 'dev_a'),
      0,
    );

    // Änderung auf B kommt bei A an.
    await ChoreRepository(b).updateChore(
      id,
      const ChoresCompanion(name: Value('Bad gründlich')),
    );
    expect(
      await _relay(b, a, revs: revs, fromDevice: 'dev_b', toDevice: 'dev_a'),
      1,
    );
    expect(await choreNames(a), {'Bad gründlich'});

    // Löschen als Grabstein.
    await ChoreRepository(a).deleteChore(id);
    await _relay(a, b, revs: revs);
    expect(await choreNames(b), isEmpty);
  });

  test('ältere Fremdänderung verliert gegen neuere lokale', () async {
    final a = await testContext();
    final b = await testContext();
    final revs = <String, int>{};
    final id = await addChore(a, 'Fenster');
    await _relay(a, b, revs: revs);
    // A ändert zuerst (älter), B danach (neuer).
    await ChoreRepository(a).updateChore(
      id,
      const ChoresCompanion(name: Value('von A')),
    );
    await Future<void>.delayed(const Duration(milliseconds: 5));
    await ChoreRepository(b).updateChore(
      id,
      const ChoresCompanion(name: Value('von B')),
    );
    await _relay(a, b, revs: revs);
    expect(await choreNames(b), {'von B'});
    // B behält seine Änderung als ausstehend und schickt sie später.
    await _relay(b, a, revs: revs, fromDevice: 'dev_b', toDevice: 'dev_a');
    expect(await choreNames(a), {'von B'});
  });

  test('unbekannte Felder und Sammlungen anderer App-Versionen', () async {
    final ctx = await testContext();
    final a = _adapter(ctx, 'dev_a');
    // Profil aus Meal Prep mit Feldern, die der Haushalt nicht kennt.
    await a.applyRemote(
      _hubSpace,
      const RemoteRecord(
        collection: 'profile',
        key: 'p-kind',
        hlc: 5 << 16,
        node: 'dev_x',
        by: 'usr_x',
        deleted: false,
        data: {
          'name': 'Mia',
          'kind': 'child',
          'color': '#4A7',
          'managed_by': ['usr_x'],
          'avatar_blob': 'blob_1',
        },
        rev: 3,
      ),
      apply: true,
    );
    // `diet` gehört Meal Prep: nicht übernehmen, nicht abstürzen.
    final diet = await a.localVersion(_hubSpace, 'diet', 'p-kind');
    expect(diet, isNotNull);
    await a.applyRemote(
      _hubSpace,
      const RemoteRecord(
        collection: 'diet',
        key: 'p-kind',
        hlc: 6 << 16,
        node: 'dev_x',
        by: 'usr_x',
        deleted: false,
        data: {'intolerances': ['lactose']},
        rev: 4,
      ),
      apply: false,
    );
    // Aufgabe mit einem Feld aus einer neueren Version.
    await a.applyRemote(
      _hhSpace,
      const RemoteRecord(
        collection: 'chores',
        key: 'c-neu',
        hlc: 7 << 16,
        node: 'dev_x',
        by: 'usr_x',
        deleted: false,
        data: {
          'name': 'Keller',
          'area_id': 'area-general',
          'created_at': 1,
          'kommt_spaeter': 'egal',
        },
        rev: 5,
      ),
      apply: true,
    );
    // Unvollständig (Pflichtfeld fehlt): wird übersprungen.
    await a.applyRemote(
      _hhSpace,
      const RemoteRecord(
        collection: 'chores',
        key: 'c-kaputt',
        hlc: 8 << 16,
        node: 'dev_x',
        by: 'usr_x',
        deleted: false,
        data: {'name': 'ohne Bereich'},
        rev: 6,
      ),
      apply: true,
    );

    final mia = (await HouseholdRepository(ctx).members()).firstWhere(
      (m) => m.name == 'Mia',
    );
    expect(mia.kind, 'child');
    expect(mia.color, 0xFF44AA77);
    expect(await choreNames(ctx), {'Keller'});
    // Nichts davon wird zurückgeschickt …
    final pending = await a.pending(_hubSpace);
    expect(pending.where((r) => r.key == 'p-kind'), isEmpty);
    // … und ändert der Haushalt Mia, bleiben fremde Felder erhalten.
    await HouseholdRepository(ctx).update('p-kind', name: 'Mia M.');
    final again = (await a.pending(_hubSpace)).firstWhere((r) => r.key == 'p-kind');
    expect(again.data['name'], 'Mia M.');
    expect(again.data['managed_by'], ['usr_x']);
    expect(again.data['avatar_blob'], 'blob_1');
    expect(again.baseRev, 3);
  });

  test('eigenes Profil wird mit dem des Kontos zusammengeführt', () async {
    final ctx = await testContext(name: 'Lena');
    final local = ctx.memberId;
    final chore = await ChoreRepository(ctx).addChore(
      name: 'Bad',
      areaId: 'area-bath',
      assigneeId: local,
    );
    await HubService.remapProfile(ctx, from: local, to: '0000-aus-hub');
    expect(ctx.memberId, '0000-aus-hub');
    expect(await ctx.setting(SettingKeys.memberId), '0000-aus-hub');
    final row = await (ctx.db.select(ctx.db.chores)
          ..where((t) => t.id.equals(chore)))
        .getSingle();
    expect(row.assigneeId, '0000-aus-hub');
    expect(row.hubDirty, isTrue);
    final old = await (ctx.db.select(ctx.db.profiles)
          ..where((t) => t.id.equals(local)))
        .getSingle();
    expect(old.deleted, isTrue);
  });

  test('Kontoname und Adresse', () {
    expect(HubService.suggestHandle('Lena Müller'), 'lena.mueller');
    expect(HubService.suggestHandle('Ö'), 'oe');
    expect(HubService.suggestHandle('!'), 'ich');
    expect(HubService.validHandle('lena.mueller'), isTrue);
    expect(HubService.validHandle('Lena'), isFalse);
    expect(HubService.normalizeServer('hub.example.org/'), 'https://hub.example.org');
    expect(HubService.normalizeServer('http://10.0.2.2:8080'), 'http://10.0.2.2:8080');
    // Release nur HTTPS, Debug auch lokal über HTTP.
    expect(HubService.allowedScheme('https://hub.example.org', release: true), isTrue);
    expect(HubService.allowedScheme('http://10.0.2.2:8080', release: true), isFalse);
    expect(HubService.allowedScheme('http://10.0.2.2:8080', release: false), isTrue);
  });

  test('Farben: #RGB und #RRGGBB', () {
    expect(HouseholdRepository.colorFromHex('#4A7'), 0xFF44AA77);
    expect(HouseholdRepository.colorFromHex('#2A9D8F'), 0xFF2A9D8F);
    expect(HouseholdRepository.colorFromHex('rot'), isNull);
    expect(HouseholdRepository.colorToHex(0xFF2A9D8F), '#2A9D8F');
  });

  // Gegen einen echten Mai Hub (app-hub, `go run ./cmd/mai-hub`):
  //   HUB_E2E_URL=http://localhost:8080 HUB_E2E_SETUP=dev flutter test test/hub_test.dart
  final url = Platform.environment['HUB_E2E_URL'];
  final setup = Platform.environment['HUB_E2E_SETUP'];
  test('Ende-zu-Ende: Familie anlegen, einladen, beitreten, abgleichen', () async {
    final a = await testContext(name: 'Lena');
    final b = await testContext(name: 'Tom');
    final hubA = HubService(a)..debounce = Duration.zero;
    final hubB = HubService(b)..debounce = Duration.zero;
    addTearDown(hubA.stop);
    addTearDown(hubB.stop);
    final suffix = DateTime.now().microsecondsSinceEpoch % 100000;
    await addChore(a, 'Staubsaugen');
    await hubA.createAccount(
      server: url!,
      handle: 'lena$suffix',
      setupCode: setup,
      familyName: 'Familie Test',
    );
    expect(hubA.status.value.phase, HubPhase.idle, reason: '${hubA.status.value.error}');
    final invite = await hubA.createInvite();
    expect(invite.familyName, 'Familie Test');

    await addChore(b, 'Müll');
    await hubB.joinWithInvite(
      HubLink.tryParse(invite.encode())! as InviteLink,
      handle: 'tom$suffix',
    );
    // B wartet, bis A die Schlüssel freigibt.
    expect(hubB.status.value.phase, HubPhase.waiting);
    await hubA.syncNow();
    await hubB.syncNow();
    expect(hubB.status.value.phase, HubPhase.idle, reason: '${hubB.status.value.error}');
    expect(hubB.status.value.familyName, 'Familie Test');
    await hubA.syncNow();
    for (final ctx in [a, b]) {
      expect(await choreNames(ctx), {'Staubsaugen', 'Müll'});
      final names = (await HouseholdRepository(ctx).members()).map((m) => m.name);
      expect(names.toSet(), {'Lena', 'Tom'});
    }
    // Profil von Tom gehört Toms Konto.
    final tom = (await HouseholdRepository(a).members()).firstWhere(
      (m) => m.name == 'Tom',
    );
    expect(tom.userId, hubB.account!.userId);

    // Kopplung: zweites Gerät von Lena.
    final a2 = await testContext(name: 'Lena (Tablet)');
    final hubA2 = HubService(a2);
    addTearDown(hubA2.stop);
    final link = await hubA.createDeviceLink();
    await hubA2.linkDevice(HubLink.tryParse(link.encode())! as DeviceLink);
    await hubA2.syncNow();
    expect(await choreNames(a2), containsAll(['Staubsaugen', 'Müll']));
    // Gleiches Konto → beide Profile zusammengeführt (eine Lena).
    await hubA.syncNow();
    await hubA2.syncNow();
    await hubA.syncNow();
    final lenas = (await HouseholdRepository(a2).members())
        .where((m) => m.userId == hubA.account!.userId)
        .toList();
    expect(lenas, hasLength(1));
    final onA = (await HouseholdRepository(a).members())
        .where((m) => m.userId == hubA.account!.userId)
        .toList();
    expect(onA.single.id, lenas.single.id);
    expect(a.memberId, a2.memberId);
  }, skip: url == null ? 'HUB_E2E_URL nicht gesetzt' : false, timeout: const Timeout(Duration(minutes: 2)));
}
