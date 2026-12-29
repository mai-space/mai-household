import 'dart:convert';

import 'package:drift/drift.dart';

import '../app_database.dart';
import '../data_context.dart';
import '../seed.dart';

/// Eine Person im Haushalt: gemeinsames Profil (alle Mai-Apps) plus die
/// Haushalts-Einstellungen dazu (pausiert, Reihenfolge).
class Member {
  const Member({
    required this.id,
    required this.name,
    required this.color,
    this.short = '',
    this.kind = 'adult',
    this.paused = false,
    this.sortOrder = 0,
    this.userId,
  });

  final String id;
  final String name;
  final String short;
  final int color;

  /// `adult`, `child` oder `pet`.
  final String kind;
  final bool paused;
  final int sortOrder;

  /// Konto im Mai Hub (eigenes Profil eines Familienmitglieds).
  final String? userId;

  /// Kürzel für Avatare.
  String get initials {
    if (short.trim().isNotEmpty) return short.trim();
    final t = name.trim();
    return t.isEmpty ? '?' : t.characters.first.toUpperCase();
  }

  @override
  bool operator ==(Object other) =>
      other is Member &&
      other.id == id &&
      other.name == name &&
      other.short == short &&
      other.color == color &&
      other.kind == kind &&
      other.paused == paused &&
      other.sortOrder == sortOrder &&
      other.userId == userId;

  @override
  int get hashCode =>
      Object.hash(id, name, short, color, kind, paused, sortOrder, userId);
}

extension on String {
  Iterable<String> get characters => runes.map(String.fromCharCode);
}

/// Profile und Personen im Haushalt (mit oder ohne eigenes Gerät).
class HouseholdRepository {
  HouseholdRepository(this.ctx);

  final DataContext ctx;
  AppDatabase get db => ctx.db;

  static const _query =
      'SELECT p.id, p.name, p.short, p.color, p.kind, p.user_id, '
      'COALESCE(m.paused, 0) AS paused, '
      'COALESCE(m.sort_order, 0) AS sort_order '
      'FROM profiles p LEFT JOIN members m ON m.id = p.id '
      'WHERE p.deleted = 0 AND COALESCE(m.active, 1) = 1 '
      'AND COALESCE(m.deleted, 0) = 0 '
      'ORDER BY sort_order, LOWER(p.name)';

  static Member _read(QueryRow r) => Member(
    id: r.read<String>('id'),
    name: r.read<String>('name'),
    short: r.read<String>('short'),
    color: r.read<int>('color'),
    kind: r.read<String>('kind'),
    userId: r.readNullable<String>('user_id'),
    paused: r.read<int>('paused') != 0,
    sortOrder: r.read<int>('sort_order'),
  );

  /// Alle aktiven Personen, sortiert.
  Stream<List<Member>> watchMembers() => db
      .customSelect(_query, readsFrom: {db.profiles, db.members})
      .watch()
      .map((rows) => rows.map(_read).toList());

  Future<List<Member>> members() async =>
      (await db.customSelect(_query).get()).map(_read).toList();

  /// Personen nach ID (auch für Anzeigen in Listen).
  Future<Map<String, Member>> byId() async => {
    for (final m in await members()) m.id: m,
  };

  Stream<Member?> watchMe() => watchMembers().map((all) {
    for (final m in all) {
      if (m.id == ctx.memberId) return m;
    }
    return null;
  });

  /// Legt das Profil dieses Geräts an oder benennt es um.
  Future<void> setMyName(String name) async {
    final existing = await (db.select(
      db.profiles,
    )..where((t) => t.id.equals(ctx.memberId))).getSingleOrNull();
    if (existing == null) {
      await _insert(ctx.memberId, name);
    } else {
      await update(ctx.memberId, name: name, deleted: false);
    }
  }

  Future<String> add(String name, {String kind = 'adult'}) async {
    final id = DataContext.newId();
    await _insert(id, name, kind: kind);
    return id;
  }

  Future<void> _insert(String id, String name, {String kind = 'adult'}) async {
    final count = (await members()).length;
    await db.transaction(() async {
      final s = ctx.stamp();
      await db
          .into(db.profiles)
          .insert(
            ProfilesCompanion.insert(
              id: id,
              updatedAt: s.updatedAt,
              seq: s.seq,
              name: name.trim(),
              color: memberColors[count % memberColors.length],
              kind: Value(kind),
            ),
            mode: InsertMode.insertOrReplace,
          );
      final p = ctx.stamp();
      await db
          .into(db.members)
          .insert(
            MembersCompanion.insert(
              id: id,
              updatedAt: p.updatedAt,
              seq: p.seq,
              sortOrder: Value(count),
            ),
            mode: InsertMode.insertOrReplace,
          );
    });
    ctx.notifyChanged();
  }

  Future<void> update(
    String id, {
    String? name,
    int? color,
    String? kind,
    bool? paused,
    bool? deleted,
  }) async {
    await db.transaction(() async {
      if (name != null || color != null || kind != null || deleted != null) {
        final s = ctx.stamp();
        await (db.update(db.profiles)..where((t) => t.id.equals(id))).write(
          ProfilesCompanion(
            name: name == null ? const Value.absent() : Value(name.trim()),
            color: color == null ? const Value.absent() : Value(color),
            kind: kind == null ? const Value.absent() : Value(kind),
            deleted: deleted == null ? const Value.absent() : Value(deleted),
            updatedAt: Value(s.updatedAt),
            seq: Value(s.seq),
          ),
        );
      }
      if (paused != null) await _pref(id, paused: paused);
    });
    ctx.notifyChanged();
  }

  /// Person im Haushalt aus- oder einblenden, ohne das gemeinsame Profil zu
  /// löschen (andere Apps nutzen es weiter).
  Future<void> setActive(String id, bool active) async {
    await _pref(id, active: active);
    ctx.notifyChanged();
  }

  Future<void> _pref(String id, {bool? paused, bool? active}) async {
    final s = ctx.stamp();
    final existing = await (db.select(
      db.members,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (existing == null) {
      await db
          .into(db.members)
          .insert(
            MembersCompanion.insert(
              id: id,
              updatedAt: s.updatedAt,
              seq: s.seq,
              paused: Value(paused ?? false),
              active: Value(active ?? true),
            ),
          );
      return;
    }
    await (db.update(db.members)..where((t) => t.id.equals(id))).write(
      MembersCompanion(
        paused: paused == null ? const Value.absent() : Value(paused),
        active: active == null ? const Value.absent() : Value(active),
        updatedAt: Value(s.updatedAt),
        seq: Value(s.seq),
      ),
    );
  }

  /// Hub-Felder eines Profils (Protokoll § 9), unbekannte Felder bleiben.
  static Map<String, dynamic> profileToHub(Profile p) {
    Map<String, dynamic> extra;
    try {
      extra = (jsonDecode(p.extra) as Map).cast<String, dynamic>();
    } catch (_) {
      extra = {};
    }
    return {
      ...extra,
      'name': p.name,
      'short': p.short,
      'color': colorToHex(p.color),
      'kind': p.kind,
      'birth_year': p.birthYear,
      'user_id': p.userId,
    };
  }

  static const _known = {
    'name',
    'short',
    'color',
    'kind',
    'birth_year',
    'user_id',
  };

  /// Zeile aus einem Hub-Datensatz (tolerant: fehlende Felder → Standard).
  static ProfilesCompanion profileFromHub(
    String id,
    Map<String, dynamic> d, {
    required int updatedAt,
    required int seq,
    Profile? previous,
  }) {
    final name = d['name'];
    return ProfilesCompanion.insert(
      id: id,
      updatedAt: updatedAt,
      seq: seq,
      name: name is String ? name : (previous?.name ?? '?'),
      short: Value(d['short'] is String ? d['short'] as String : ''),
      color: colorFromHex(d['color']) ?? previous?.color ?? memberColors.first,
      kind: Value(
        const {'adult', 'child', 'pet'}.contains(d['kind'])
            ? d['kind'] as String
            : 'adult',
      ),
      birthYear: Value(d['birth_year'] is int ? d['birth_year'] as int : null),
      userId: Value(d['user_id'] is String ? d['user_id'] as String : null),
      extra: Value(
        jsonEncode({
          for (final e in d.entries)
            if (!_known.contains(e.key)) e.key: e.value,
        }),
      ),
    );
  }

  static String colorToHex(int argb) =>
      '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

  /// `#RGB` oder `#RRGGBB` → ARGB.
  static int? colorFromHex(Object? v) {
    if (v is! String) return null;
    var h = v.startsWith('#') ? v.substring(1) : v;
    if (h.length == 3) h = h.split('').map((c) => '$c$c').join();
    if (h.length != 6) return null;
    final n = int.tryParse(h, radix: 16);
    return n == null ? null : 0xFF000000 | n;
  }
}
