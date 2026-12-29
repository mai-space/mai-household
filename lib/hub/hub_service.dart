import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:mai_hub_client/mai_hub_client.dart';

import '../data/app_database.dart';
import '../data/data_context.dart';
import 'hub_adapter.dart';

enum HubPhase {
  /// Nicht verbunden (Standard): kein Netzverkehr.
  off,
  idle,
  syncing,

  /// Gerade beigetreten: ein Familienmitglied muss die Schlüssel noch
  /// freigeben (passiert bei dessen nächstem Abgleich).
  waiting,
  error,
}

@immutable
class HubStatus {
  const HubStatus({
    this.phase = HubPhase.off,
    this.server,
    this.handle,
    this.familyId,
    this.familyName,
    this.isFamilyAdmin = false,
    this.lastSyncAt,
    this.error,
  });

  final HubPhase phase;
  final String? server;
  final String? handle;
  final String? familyId;
  final String? familyName;
  final bool isFamilyAdmin;
  final DateTime? lastSyncAt;

  /// Fehlercode (siehe [HubException.code]).
  final String? error;

  bool get connected => phase != HubPhase.off;

  HubStatus copyWith({
    HubPhase? phase,
    String? familyId,
    String? familyName,
    bool? isFamilyAdmin,
    DateTime? lastSyncAt,
    String? error,
    bool clearError = false,
  }) => HubStatus(
    phase: phase ?? this.phase,
    server: server,
    handle: handle,
    familyId: familyId ?? this.familyId,
    familyName: familyName ?? this.familyName,
    isFamilyAdmin: isFamilyAdmin ?? this.isFamilyAdmin,
    lastSyncAt: lastSyncAt ?? this.lastSyncAt,
    error: clearError ? null : (error ?? this.error),
  );
}

class HubException implements Exception {
  const HubException(this.code, [this.detail]);

  /// `unreachable`, `incompatible`, `handle`, `code`, `fingerprint`,
  /// `identity`, `recovery`, `link`, `server`.
  final String code;
  final String? detail;

  @override
  String toString() => 'HubException($code${detail == null ? '' : ': $detail'})';
}

/// Familienserver (Mai Hub): optionaler, Ende-zu-Ende-verschlüsselter
/// Abgleich mit allen Geräten der Familie, Profile und KI-Gateway.
///
/// Ohne eingetragenen Server baut die App keine Verbindung auf. Der
/// Anmeldestand liegt nur in der verschlüsselten Datenbank
/// ([SettingKeys.hubAccount]) und nie in Sicherungen.
class HubService {
  HubService(this.ctx, {http.Client? client})
    : _client = client; // ignore: prefer_initializing_formals

  final DataContext ctx;
  final http.Client? _client;

  final status = ValueNotifier<HubStatus>(const HubStatus());

  HubAccount? _account;
  HubApi? _api;
  StreamSubscription<void>? _changes;
  Timer? _debounce;
  Timer? _periodic;
  Future<void>? _running;
  bool _again = false;

  static const app = HubApps.household;
  static const _syncEvery = Duration(minutes: 5);

  bool get connected => _account != null;
  HubAccount? get account => _account;

  /// Für Tests: Abgleich nach lokalen Änderungen nicht entprellen.
  @visibleForTesting
  Duration debounce = const Duration(seconds: 2);

  // ---------------------------------------------------------------------
  // Anmeldestand
  // ---------------------------------------------------------------------

  Future<void> load() async {
    final raw = await ctx.setting(SettingKeys.hubAccount);
    if (raw == null || raw.isEmpty) {
      status.value = const HubStatus();
      return;
    }
    try {
      _setAccount(await HubAccount.decode(raw));
    } catch (_) {
      status.value = const HubStatus(phase: HubPhase.error, error: 'server');
      return;
    }
    final family = await ctx.setting(SettingKeys.hubFamily);
    final last = int.tryParse(await ctx.setting(SettingKeys.hubLastSync) ?? '');
    status.value = HubStatus(
      phase: HubPhase.idle,
      server: _account!.server,
      handle: _account!.handle,
      familyId: family == null || family.isEmpty ? null : family,
      lastSyncAt: last == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(last),
    );
  }

  void _setAccount(HubAccount acc) {
    _account = acc;
    _api = HubApi(acc, client: _client);
  }

  Future<void> _save() async {
    final acc = _account;
    if (acc == null) return;
    await ctx.setSetting(SettingKeys.hubAccount, acc.encode());
  }

  /// Adresse vereinheitlichen (`hub.example.org` → `https://hub.example.org`).
  static String normalizeServer(String input) {
    var s = input.trim();
    if (s.isEmpty) return s;
    if (!s.contains('://')) s = 'https://$s';
    return s.replaceAll(RegExp(r'/+$'), '');
  }

  static final _handle = RegExp(r'^[a-z0-9][a-z0-9._-]{1,31}$');

  static bool validHandle(String h) => _handle.hasMatch(h);

  /// Vorschlag für den Kontonamen aus dem eigenen Namen.
  static String suggestHandle(String name) {
    var h = name
        .toLowerCase()
        .replaceAll('ä', 'ae')
        .replaceAll('ö', 'oe')
        .replaceAll('ü', 'ue')
        .replaceAll('ß', 'ss')
        .replaceAll(RegExp(r'[^a-z0-9._-]+'), '.')
        .replaceAll(RegExp(r'^[._-]+|[._-]+$'), '');
    if (h.length > 32) h = h.substring(0, 32);
    return h.length < 2 ? 'ich' : h;
  }

  /// Release-Builds sprechen den Server nur über HTTPS an (Klartext ist
  /// zusätzlich in `network_security_config.xml` gesperrt).
  static bool allowedScheme(String server, {bool release = kReleaseMode}) =>
      !release || Uri.tryParse(server)?.scheme == 'https';

  /// Prüft, ob unter der Adresse ein passender Mai Hub läuft.
  Future<Map<String, dynamic>> checkServer(String server) async {
    if (!allowedScheme(normalizeServer(server))) {
      throw const HubException('insecure');
    }
    final Map<String, dynamic> info;
    try {
      info = await HubApi.info(normalizeServer(server), client: _client);
    } on HubApiException catch (e) {
      throw HubException('unreachable', e.message);
    } catch (e) {
      throw HubException('unreachable', '$e');
    }
    final crypto = info['crypto'];
    final ok =
        info['protocol'] == 1 &&
        (crypto == 'mai-hub-1' ||
            (crypto is List && crypto.contains('mai-hub-1')));
    if (!ok) throw const HubException('incompatible');
    return info;
  }

  // ---------------------------------------------------------------------
  // Verbinden
  // ---------------------------------------------------------------------

  /// Neues Konto: erster Nutzer des Servers ([setupCode] aus dem Server-Log)
  /// oder mit einer Server-Einladung ([inviteCode]). Legt eine Familie an,
  /// wenn [familyName] gesetzt ist und noch keine besteht.
  Future<void> createAccount({
    required String server,
    required String handle,
    String? setupCode,
    String? inviteCode,
    String? familyName,
  }) async {
    final url = normalizeServer(server);
    await checkServer(url);
    if (!validHandle(handle)) throw const HubException('handle');
    final acc = await HubAccount.create(
      server: url,
      app: app,
      handle: handle,
      identity: await Identity.generate(),
    );
    try {
      await HubApi.register(
        acc,
        setupCode: setupCode,
        inviteCode: inviteCode,
        client: _client,
      );
    } on HubApiException catch (e) {
      throw _map(e);
    }
    _setAccount(acc);
    await _save();
    await _afterConnect();
    if (familyName != null && familyName.trim().isNotEmpty) {
      await ensureFamily(familyName.trim());
    }
    await syncNow();
    start(syncFirst: false);
  }

  /// Familien-Einladung (QR `maihub:1/invite?…`): ohne Konto wird eines
  /// angelegt, sonst tritt das bestehende Konto bei. Der Sicherheitscode im
  /// QR-Code wird gegen die Familie geprüft und gemerkt.
  Future<void> joinWithInvite(InviteLink link, {String? handle}) async {
    var acc = _account;
    List<Map<String, dynamic>> families;
    if (acc == null) {
      if (handle == null || !validHandle(handle)) {
        throw const HubException('handle');
      }
      await checkServer(link.server);
      acc = await HubAccount.create(
        server: link.server,
        app: app,
        handle: handle,
        identity: await Identity.generate(),
      );
      try {
        final out = await HubApi.register(
          acc,
          inviteCode: link.code,
          client: _client,
        );
        families = ((out['families'] as List?) ?? const [])
            .cast<Map<String, dynamic>>();
      } on HubApiException catch (e) {
        throw _map(e);
      }
      _setAccount(acc);
    } else {
      try {
        families = [await _api!.acceptInvite(link.code)];
      } on HubApiException catch (e) {
        throw _map(e);
      }
    }
    await _save();
    if (families.isEmpty) families = await _api!.families();
    final verified = await _pinInviter(families, link.fingerprint);
    if (families.isNotEmpty) {
      await ctx.setSetting(
        SettingKeys.hubFamily,
        families.first['family_id'] as String,
      );
    }
    await _save();
    await _afterConnect(familyName: link.familyName);
    if (!verified && link.fingerprint.isNotEmpty) {
      await syncNow();
      start(syncFirst: false);
      throw const HubException('fingerprint');
    }
    await syncNow();
    start(syncFirst: false);
  }

  /// Merkt die Identität des Einladenden als geprüft, wenn der
  /// Sicherheitscode aus dem QR-Code passt.
  Future<bool> _pinInviter(
    List<Map<String, dynamic>> families,
    String fingerprint,
  ) async {
    if (fingerprint.isEmpty) return false;
    final want = fingerprint.replaceAll(' ', '').toLowerCase();
    for (final f in families) {
      for (final m in ((f['members'] as List?) ?? const []).cast<Map>()) {
        final id = m['identity'];
        final uid = m['user_id'];
        if (id is! Map || uid is! String || uid == _account!.userId) continue;
        final pub = PublicIdentity.fromJson(id.cast<String, dynamic>());
        final fp = (await pub.fingerprint()).replaceAll(' ', '').toLowerCase();
        if (fp == want) {
          try {
            _account!.pin(uid, pub, verified: true);
          } on IdentityChangedException {
            return false;
          }
          return true;
        }
      }
    }
    return false;
  }

  /// Kopplungs-Link (`maihub:1/link?…`) von einem anderen Gerät oder einer
  /// anderen Mai-App desselben Kontos.
  Future<void> linkDevice(DeviceLink link) async {
    if (!allowedScheme(link.server)) throw const HubException('insecure');
    final Map<String, dynamic> secret;
    try {
      secret = await HubApi.fetchLink(link, client: _client);
    } on HubApiException catch (e) {
      throw HubException('link', e.message);
    } catch (e) {
      throw HubException('link', '$e');
    }
    await _enrollFromSecret(link.server, secret);
  }

  /// Alle Geräte verloren: mit dem Wiederherstellungsschlüssel zurück.
  Future<void> recover({
    required String server,
    required String handle,
    required String recoveryKey,
  }) async {
    final url = normalizeServer(server);
    await checkServer(url);
    final Map<String, dynamic> secret;
    try {
      secret = await HubApi.recover(url, handle, recoveryKey, client: _client);
    } on HubApiException catch (e) {
      throw HubException('recovery', e.message);
    } catch (e) {
      throw HubException('recovery', '$e');
    }
    await _enrollFromSecret(url, secret);
  }

  Future<void> _enrollFromSecret(String server, Map<String, dynamic> s) async {
    final identity = await Identity.fromSecret(s);
    final acc = await HubAccount.create(
      server: (s['server'] as String?) ?? server,
      app: app,
      handle: (s['handle'] as String?) ?? '',
      identity: identity,
    );
    acc.userId = s['user_id'] as String;
    try {
      await HubApi.enroll(acc, client: _client);
    } on HubApiException catch (e) {
      throw _map(e);
    }
    _setAccount(acc);
    await _save();
    final families = await _api!.families();
    if (families.isNotEmpty) {
      await ctx.setSetting(
        SettingKeys.hubFamily,
        families.first['family_id'] as String,
      );
    }
    await _afterConnect();
    await syncNow();
    start(syncFirst: false);
  }

  Future<void> _afterConnect({String? familyName}) async {
    final acc = _account!;
    final family = await ctx.setting(SettingKeys.hubFamily);
    status.value = HubStatus(
      phase: HubPhase.idle,
      server: acc.server,
      handle: acc.handle,
      familyId: family == null || family.isEmpty ? null : family,
      familyName: familyName == null || familyName.isEmpty ? null : familyName,
    );
  }

  /// Familie anlegen (falls noch keine) und den Namen verschlüsselt im
  /// Familienbereich ablegen.
  Future<String> ensureFamily(String name) async {
    final api = _requireApi();
    final families = await api.families();
    final String id;
    if (families.isNotEmpty) {
      id = families.first['family_id'] as String;
    } else {
      id = (await api.createFamily())['family_id'] as String;
      _pendingFamilyName = name;
    }
    await ctx.setSetting(SettingKeys.hubFamily, id);
    status.value = status.value.copyWith(
      familyId: id,
      familyName: name,
      isFamilyAdmin: families.isEmpty || families.first['role'] == 'admin',
    );
    return id;
  }

  String? _pendingFamilyName;

  /// Einladung für ein Familienmitglied (QR-Code). Legt bei Bedarf die
  /// Familie an.
  Future<InviteLink> createInvite({String? familyName}) async {
    final api = _requireApi();
    final id =
        status.value.familyId ??
        await ensureFamily(familyName ?? status.value.familyName ?? '');
    try {
      return await api.createInvite(
        id,
        familyName: status.value.familyName ?? familyName ?? '',
      );
    } on HubApiException catch (e) {
      throw _map(e);
    }
  }

  /// Kopplungs-Link für ein weiteres eigenes Gerät oder eine andere Mai-App.
  Future<DeviceLink> createDeviceLink() async {
    try {
      return await _requireApi().createDeviceLink();
    } on HubApiException catch (e) {
      throw _map(e);
    }
  }

  /// Wiederherstellungsschlüssel erzeugen (zum Aufschreiben).
  Future<String> setupRecovery() async {
    try {
      return await _requireApi().setupRecovery();
    } on HubApiException catch (e) {
      throw _map(e);
    }
  }

  /// Sicherheitscode des eigenen Kontos (zum Vergleichen).
  Future<String> fingerprint() async =>
      _account == null ? '' : _account!.identity.public.fingerprint();

  /// Verbindung lösen: Daten bleiben auf dem Gerät, der Anmeldestand wird
  /// gelöscht. Beim nächsten Verbinden wird alles neu hochgeladen.
  Future<void> disconnect() async {
    stop();
    _account = null;
    _api = null;
    await ctx.setSetting(SettingKeys.hubAccount, '');
    await ctx.setSetting(SettingKeys.hubFamily, '');
    await ctx.setSetting(SettingKeys.hubTargets, '');
    await resetUploadState(ctx.db);
    status.value = const HubStatus();
  }

  /// Alle Zeilen als „noch nicht beim Server“ markieren (neuer Space).
  /// `updated_at` bleibt gleich, darum greift der Auslöser nicht.
  static Future<void> resetUploadState(AppDatabase db) async {
    await db.transaction(() async {
      for (final t in AppDatabase.syncTableNames) {
        await db.customStatement(
          'UPDATE $t SET hub_rev = 0, '
          'hub_dirty = CASE WHEN updated_at > 1 THEN 1 ELSE 0 END',
        );
      }
      await db.customStatement('DELETE FROM hub_state');
    });
  }

  HubApi _requireApi() {
    final api = _api;
    if (api == null) throw const HubException('server', 'nicht verbunden');
    return api;
  }

  static HubException _map(HubApiException e) => switch (e.code) {
    'handle_taken' || 'conflict' => HubException('handle', e.message),
    'invalid_code' ||
    'invite_invalid' ||
    'forbidden' ||
    'setup_required' => HubException('code', e.message),
    _ when e.status == 409 => HubException('handle', e.message),
    _ when e.status == 403 || e.status == 401 => HubException(
      'code',
      e.message,
    ),
    _ => HubException('server', e.message),
  };

  // ---------------------------------------------------------------------
  // Abgleich
  // ---------------------------------------------------------------------

  /// Im Vordergrund: nach lokalen Änderungen (entprellt) und alle paar
  /// Minuten abgleichen.
  void start({bool syncFirst = true}) {
    if (_account == null) return;
    _changes ??= ctx.localChanges.listen((_) {
      _debounce?.cancel();
      _debounce = Timer(debounce, () => syncNow().catchError((_) {}));
    });
    _periodic ??= Timer.periodic(
      _syncEvery,
      (_) => syncNow().catchError((_) {}),
    );
    if (syncFirst) syncNow().catchError((_) {});
  }

  void stop() {
    _debounce?.cancel();
    _debounce = null;
    _periodic?.cancel();
    _periodic = null;
    _changes?.cancel();
    _changes = null;
  }

  /// Einmal abgleichen; läuft schon einer, folgt genau ein weiterer — und
  /// das Ergebnis kommt erst, wenn auch dieser durch ist.
  Future<void> syncNow() {
    if (_account == null) return Future.value();
    final running = _running;
    if (running != null) {
      _again = true;
      return running;
    }
    final run = _loop().whenComplete(() => _running = null);
    _running = run;
    return run;
  }

  Future<void> _loop() async {
    do {
      _again = false;
      await _sync();
    } while (_again && _account != null);
  }

  Future<void> _sync() async {
    final api = _api!;
    final acc = _account!;
    status.value = status.value.copyWith(phase: HubPhase.syncing);
    try {
      final families = await api.families();
      var familyId = await ctx.setting(SettingKeys.hubFamily);
      if (familyId != null &&
          familyId.isNotEmpty &&
          !families.any((f) => f['family_id'] == familyId)) {
        familyId = null; // Familie verlassen oder entfernt worden.
      }
      if ((familyId == null || familyId.isEmpty) && families.isNotEmpty) {
        familyId = families.first['family_id'] as String;
      }
      await ctx.setSetting(SettingKeys.hubFamily, familyId ?? '');
      final family = families
          .where((f) => f['family_id'] == familyId)
          .firstOrNull;

      await _claimOwnProfile(acc.userId);

      final clock = Hlc(ctx.clock.last);
      final kind = familyId == null || familyId.isEmpty ? 'personal' : 'family';
      final fid = kind == 'family' ? familyId : null;
      final probe = HubSync(api, DriftHubAdapter(ctx, const {}, deviceId: ''));
      final hubSpace = await probe.ensureSpace(
        kind: kind,
        familyId: fid,
        app: HubApps.hub,
      );
      final householdSpace = await probe.ensureSpace(
        kind: kind,
        familyId: fid,
        app: HubApps.household,
      );
      final targets = {
        HubApps.hub: hubSpace['space_id'] as String,
        HubApps.household: householdSpace['space_id'] as String,
      };
      final targetsJson = jsonEncode(targets);
      if (await ctx.setting(SettingKeys.hubTargets) != targetsJson) {
        // Neuer Space (Familie beigetreten/gewechselt): alles neu hochladen.
        await resetUploadState(ctx.db);
        await ctx.setSetting(SettingKeys.hubTargets, targetsJson);
      }

      final adapter = DriftHubAdapter(ctx, {
        for (final e in targets.entries) e.value: e.key,
      }, deviceId: acc.deviceId);
      final pendingName = _pendingFamilyName;
      if (pendingName != null) {
        adapter.pendingFamilyName = (name: pendingName, hlc: ctx.clock.now());
      }
      final sync = HubSync(api, adapter, clock: clock);
      var waiting = false;
      for (final space in [hubSpace, householdSpace]) {
        try {
          final s = await sync.maintain(space);
          await sync.syncSpace(s['space_id'] as String);
        } on StateError {
          waiting = true; // Noch kein Schlüssel für uns verpackt.
        }
      }
      if (adapter.familyNamePushed) _pendingFamilyName = null;
      ctx.clock.observe(clock.last);
      adapter.notify();
      // Zusammengeführt → gleich noch einmal, damit es sofort ankommt.
      if (await _adoptOwnProfile(acc.userId)) _again = true;
      await _save(); // gemerkte Identitäten (TOFU)

      final now = DateTime.now();
      await ctx.setSetting(
        SettingKeys.hubLastSync,
        '${now.millisecondsSinceEpoch}',
      );
      status.value = status.value.copyWith(
        phase: waiting ? HubPhase.waiting : HubPhase.idle,
        familyId: familyId,
        familyName: adapter.familyName,
        isFamilyAdmin: family?['role'] == 'admin',
        lastSyncAt: now,
        clearError: true,
      );
    } on IdentityChangedException {
      status.value = status.value.copyWith(
        phase: HubPhase.error,
        error: 'identity',
      );
    } on HubApiException catch (e) {
      status.value = status.value.copyWith(
        phase: HubPhase.error,
        error: e.status == 0 ? 'unreachable' : 'server',
      );
    } catch (e) {
      status.value = status.value.copyWith(
        phase: HubPhase.error,
        error: 'unreachable',
      );
    }
  }

  /// Das eigene Profil gehört zum eigenen Konto (`user_id`), damit andere
  /// Geräte und Apps es zuordnen können.
  Future<void> _claimOwnProfile(String userId) async {
    final db = ctx.db;
    final me = await (db.select(
      db.profiles,
    )..where((t) => t.id.equals(ctx.memberId))).getSingleOrNull();
    if (me == null || me.userId == userId) return;
    final s = ctx.stamp();
    await (db.update(db.profiles)..where((t) => t.id.equals(me.id))).write(
      ProfilesCompanion(
        userId: Value(userId),
        updatedAt: Value(s.updatedAt),
        seq: Value(s.seq),
      ),
    );
  }

  /// Gibt es im Familienbereich schon ein Profil des eigenen Kontos (z. B.
  /// aus einer anderen Mai-App), wird das lokale damit zusammengeführt:
  /// Verweise umschreiben, das lokale Profil als gelöscht markieren.
  Future<bool> _adoptOwnProfile(String userId) async {
    final db = ctx.db;
    final mine = await (db.select(db.profiles)..where(
          (t) =>
              t.userId.equals(userId) &
              t.deleted.equals(false) &
              t.id.equals(ctx.memberId).not(),
        ))
        .get();
    if (mine.isEmpty) return false;
    // Fest nach ID: Alle Geräte und Apps landen beim selben Profil.
    final ids = [ctx.memberId, ...mine.map((p) => p.id)]..sort();
    if (ids.first == ctx.memberId) return false; // Die anderen ziehen nach.
    await remapProfile(ctx, from: ctx.memberId, to: ids.first);
    return true;
  }

  /// Alle Verweise von Profil [from] auf [to] umschreiben (mit Zeitstempel,
  /// damit es auch auf anderen Geräten ankommt).
  static Future<void> remapProfile(
    DataContext ctx, {
    required String from,
    required String to,
  }) async {
    if (from == to) return;
    final db = ctx.db;
    const refs = {
      'chores': ['assignee_id', 'last_done_by'],
      'chore_completions': ['member_id'],
      'waste_pickups': ['assignee_id'],
      'laundry_loads': ['started_by', 'assignee_id', 'done_by'],
    };
    await db.transaction(() async {
      for (final e in refs.entries) {
        for (final col in e.value) {
          final rows = await db
              .customSelect(
                'SELECT id FROM ${e.key} WHERE $col = ?',
                variables: [Variable.withString(from)],
              )
              .get();
          for (final r in rows) {
            final s = ctx.stamp();
            await db.customStatement(
              'UPDATE ${e.key} SET $col = ?, updated_at = ?, seq = ? '
              'WHERE id = ?',
              [to, s.updatedAt, s.seq, r.read<String>('id')],
            );
          }
        }
      }
      // Haushalts-Einstellungen übernehmen, falls das Ziel noch keine hat.
      final pref = await (db.select(
        db.members,
      )..where((t) => t.id.equals(from))).getSingleOrNull();
      final target = await (db.select(
        db.members,
      )..where((t) => t.id.equals(to))).getSingleOrNull();
      if (pref != null && target == null) {
        final s = ctx.stamp();
        await db
            .into(db.members)
            .insert(
              MembersCompanion.insert(
                id: to,
                updatedAt: s.updatedAt,
                seq: s.seq,
                paused: Value(pref.paused),
                sortOrder: Value(pref.sortOrder),
              ),
            );
      }
      final s = ctx.stamp();
      await (db.update(db.profiles)..where((t) => t.id.equals(from))).write(
        ProfilesCompanion(
          deleted: const Value(true),
          updatedAt: Value(s.updatedAt),
          seq: Value(s.seq),
        ),
      );
      if (ctx.memberId == from) await ctx.setMemberId(to);
    });
    ctx.notifyChanged();
  }

  // ---------------------------------------------------------------------
  // KI über den Familienserver (optional)
  // ---------------------------------------------------------------------

  /// KI ist auf dem Server an und für den Haushalt freigegeben.
  Future<bool> aiAvailable() async {
    final api = _api;
    if (api == null) return false;
    try {
      final info = await api.aiInfo();
      return info['enabled'] == true && info['allowed'] == true;
    } catch (_) {
      return false;
    }
  }

  /// Strukturierte Anfrage an das Familienmodell (Antwort = JSON-Text).
  Future<String> aiChat(
    List<Map<String, dynamic>> messages, {
    Map<String, dynamic>? format,
    double temperature = 0.3,
  }) async {
    final api = _requireApi();
    final family = status.value.familyId;
    try {
      return await api.aiChat(
        messages,
        format: format,
        familyId: family,
        temperature: temperature,
      );
    } on HubApiException catch (e) {
      throw HubException(e.status == 403 ? 'ai_forbidden' : 'ai', e.message);
    }
  }

  Future<void> dispose() async {
    stop();
    status.dispose();
  }
}
