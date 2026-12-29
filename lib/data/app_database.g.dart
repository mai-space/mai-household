// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProfilesTable extends Profiles with TableInfo<$ProfilesTable, Profile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubDirtyMeta = const VerificationMeta(
    'hubDirty',
  );
  @override
  late final GeneratedColumn<bool> hubDirty = GeneratedColumn<bool>(
    'hub_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hub_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shortMeta = const VerificationMeta('short');
  @override
  late final GeneratedColumn<String> short = GeneratedColumn<String>(
    'short',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('adult'),
  );
  static const VerificationMeta _birthYearMeta = const VerificationMeta(
    'birthYear',
  );
  @override
  late final GeneratedColumn<int> birthYear = GeneratedColumn<int>(
    'birth_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _extraMeta = const VerificationMeta('extra');
  @override
  late final GeneratedColumn<String> extra = GeneratedColumn<String>(
    'extra',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    name,
    short,
    color,
    kind,
    birthYear,
    userId,
    extra,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Profile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_dirty')) {
      context.handle(
        _hubDirtyMeta,
        hubDirty.isAcceptableOrUnknown(data['hub_dirty']!, _hubDirtyMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('short')) {
      context.handle(
        _shortMeta,
        short.isAcceptableOrUnknown(data['short']!, _shortMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('birth_year')) {
      context.handle(
        _birthYearMeta,
        birthYear.isAcceptableOrUnknown(data['birth_year']!, _birthYearMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('extra')) {
      context.handle(
        _extraMeta,
        extra.isAcceptableOrUnknown(data['extra']!, _extraMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hub_dirty'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      short: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}short'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      birthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}birth_year'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      extra: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extra'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class Profile extends DataClass implements Insertable<Profile> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubRev;
  final bool hubDirty;
  final String hubNode;
  final String name;

  /// Kürzel (z. B. „L“), sonst aus dem Namen.
  final String short;
  final int color;

  /// `adult`, `child` oder `pet`.
  final String kind;
  final int? birthYear;

  /// Konto im Mai Hub, wenn das Profil einer Person mit eigenem Konto gehört.
  final String? userId;

  /// Unbekannte Felder des Hub-Datensatzes (JSON), damit andere Apps beim
  /// Zurückschreiben nichts verlieren (`managed_by`, `avatar_blob` …).
  final String extra;
  const Profile({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubRev,
    required this.hubDirty,
    required this.hubNode,
    required this.name,
    required this.short,
    required this.color,
    required this.kind,
    this.birthYear,
    this.userId,
    required this.extra,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_dirty'] = Variable<bool>(hubDirty);
    map['hub_node'] = Variable<String>(hubNode);
    map['name'] = Variable<String>(name);
    map['short'] = Variable<String>(short);
    map['color'] = Variable<int>(color);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || birthYear != null) {
      map['birth_year'] = Variable<int>(birthYear);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['extra'] = Variable<String>(extra);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubRev: Value(hubRev),
      hubDirty: Value(hubDirty),
      hubNode: Value(hubNode),
      name: Value(name),
      short: Value(short),
      color: Value(color),
      kind: Value(kind),
      birthYear: birthYear == null && nullToAbsent
          ? const Value.absent()
          : Value(birthYear),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      extra: Value(extra),
    );
  }

  factory Profile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profile(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubDirty: serializer.fromJson<bool>(json['hubDirty']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      name: serializer.fromJson<String>(json['name']),
      short: serializer.fromJson<String>(json['short']),
      color: serializer.fromJson<int>(json['color']),
      kind: serializer.fromJson<String>(json['kind']),
      birthYear: serializer.fromJson<int?>(json['birthYear']),
      userId: serializer.fromJson<String?>(json['userId']),
      extra: serializer.fromJson<String>(json['extra']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubDirty': serializer.toJson<bool>(hubDirty),
      'hubNode': serializer.toJson<String>(hubNode),
      'name': serializer.toJson<String>(name),
      'short': serializer.toJson<String>(short),
      'color': serializer.toJson<int>(color),
      'kind': serializer.toJson<String>(kind),
      'birthYear': serializer.toJson<int?>(birthYear),
      'userId': serializer.toJson<String?>(userId),
      'extra': serializer.toJson<String>(extra),
    };
  }

  Profile copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubRev,
    bool? hubDirty,
    String? hubNode,
    String? name,
    String? short,
    int? color,
    String? kind,
    Value<int?> birthYear = const Value.absent(),
    Value<String?> userId = const Value.absent(),
    String? extra,
  }) => Profile(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubRev: hubRev ?? this.hubRev,
    hubDirty: hubDirty ?? this.hubDirty,
    hubNode: hubNode ?? this.hubNode,
    name: name ?? this.name,
    short: short ?? this.short,
    color: color ?? this.color,
    kind: kind ?? this.kind,
    birthYear: birthYear.present ? birthYear.value : this.birthYear,
    userId: userId.present ? userId.value : this.userId,
    extra: extra ?? this.extra,
  );
  Profile copyWithCompanion(ProfilesCompanion data) {
    return Profile(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubDirty: data.hubDirty.present ? data.hubDirty.value : this.hubDirty,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      name: data.name.present ? data.name.value : this.name,
      short: data.short.present ? data.short.value : this.short,
      color: data.color.present ? data.color.value : this.color,
      kind: data.kind.present ? data.kind.value : this.kind,
      birthYear: data.birthYear.present ? data.birthYear.value : this.birthYear,
      userId: data.userId.present ? data.userId.value : this.userId,
      extra: data.extra.present ? data.extra.value : this.extra,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profile(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('short: $short, ')
          ..write('color: $color, ')
          ..write('kind: $kind, ')
          ..write('birthYear: $birthYear, ')
          ..write('userId: $userId, ')
          ..write('extra: $extra')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    name,
    short,
    color,
    kind,
    birthYear,
    userId,
    extra,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profile &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubRev == this.hubRev &&
          other.hubDirty == this.hubDirty &&
          other.hubNode == this.hubNode &&
          other.name == this.name &&
          other.short == this.short &&
          other.color == this.color &&
          other.kind == this.kind &&
          other.birthYear == this.birthYear &&
          other.userId == this.userId &&
          other.extra == this.extra);
}

class ProfilesCompanion extends UpdateCompanion<Profile> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubRev;
  final Value<bool> hubDirty;
  final Value<String> hubNode;
  final Value<String> name;
  final Value<String> short;
  final Value<int> color;
  final Value<String> kind;
  final Value<int?> birthYear;
  final Value<String?> userId;
  final Value<String> extra;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.short = const Value.absent(),
    this.color = const Value.absent(),
    this.kind = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.userId = const Value.absent(),
    this.extra = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String name,
    this.short = const Value.absent(),
    required int color,
    this.kind = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.userId = const Value.absent(),
    this.extra = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       name = Value(name),
       color = Value(color);
  static Insertable<Profile> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubRev,
    Expression<bool>? hubDirty,
    Expression<String>? hubNode,
    Expression<String>? name,
    Expression<String>? short,
    Expression<int>? color,
    Expression<String>? kind,
    Expression<int>? birthYear,
    Expression<String>? userId,
    Expression<String>? extra,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubDirty != null) 'hub_dirty': hubDirty,
      if (hubNode != null) 'hub_node': hubNode,
      if (name != null) 'name': name,
      if (short != null) 'short': short,
      if (color != null) 'color': color,
      if (kind != null) 'kind': kind,
      if (birthYear != null) 'birth_year': birthYear,
      if (userId != null) 'user_id': userId,
      if (extra != null) 'extra': extra,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubRev,
    Value<bool>? hubDirty,
    Value<String>? hubNode,
    Value<String>? name,
    Value<String>? short,
    Value<int>? color,
    Value<String>? kind,
    Value<int?>? birthYear,
    Value<String?>? userId,
    Value<String>? extra,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubRev: hubRev ?? this.hubRev,
      hubDirty: hubDirty ?? this.hubDirty,
      hubNode: hubNode ?? this.hubNode,
      name: name ?? this.name,
      short: short ?? this.short,
      color: color ?? this.color,
      kind: kind ?? this.kind,
      birthYear: birthYear ?? this.birthYear,
      userId: userId ?? this.userId,
      extra: extra ?? this.extra,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubDirty.present) {
      map['hub_dirty'] = Variable<bool>(hubDirty.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (short.present) {
      map['short'] = Variable<String>(short.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (birthYear.present) {
      map['birth_year'] = Variable<int>(birthYear.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (extra.present) {
      map['extra'] = Variable<String>(extra.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('short: $short, ')
          ..write('color: $color, ')
          ..write('kind: $kind, ')
          ..write('birthYear: $birthYear, ')
          ..write('userId: $userId, ')
          ..write('extra: $extra, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MembersTable extends Members with TableInfo<$MembersTable, MemberPref> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubDirtyMeta = const VerificationMeta(
    'hubDirty',
  );
  @override
  late final GeneratedColumn<bool> hubDirty = GeneratedColumn<bool>(
    'hub_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hub_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _pausedMeta = const VerificationMeta('paused');
  @override
  late final GeneratedColumn<bool> paused = GeneratedColumn<bool>(
    'paused',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("paused" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    paused,
    sortOrder,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'members';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemberPref> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_dirty')) {
      context.handle(
        _hubDirtyMeta,
        hubDirty.isAcceptableOrUnknown(data['hub_dirty']!, _hubDirtyMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('paused')) {
      context.handle(
        _pausedMeta,
        paused.isAcceptableOrUnknown(data['paused']!, _pausedMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MemberPref map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemberPref(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hub_dirty'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      paused: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}paused'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $MembersTable createAlias(String alias) {
    return $MembersTable(attachedDatabase, alias);
  }
}

class MemberPref extends DataClass implements Insertable<MemberPref> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubRev;
  final bool hubDirty;
  final String hubNode;

  /// Pausiert (Urlaub): wird bei „reihum“ übersprungen.
  final bool paused;
  final int sortOrder;

  /// Macht im Haushalt mit (Kinder/Haustiere aus anderen Apps nicht immer).
  final bool active;
  const MemberPref({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubRev,
    required this.hubDirty,
    required this.hubNode,
    required this.paused,
    required this.sortOrder,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_dirty'] = Variable<bool>(hubDirty);
    map['hub_node'] = Variable<String>(hubNode);
    map['paused'] = Variable<bool>(paused);
    map['sort_order'] = Variable<int>(sortOrder);
    map['active'] = Variable<bool>(active);
    return map;
  }

  MembersCompanion toCompanion(bool nullToAbsent) {
    return MembersCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubRev: Value(hubRev),
      hubDirty: Value(hubDirty),
      hubNode: Value(hubNode),
      paused: Value(paused),
      sortOrder: Value(sortOrder),
      active: Value(active),
    );
  }

  factory MemberPref.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemberPref(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubDirty: serializer.fromJson<bool>(json['hubDirty']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      paused: serializer.fromJson<bool>(json['paused']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubDirty': serializer.toJson<bool>(hubDirty),
      'hubNode': serializer.toJson<String>(hubNode),
      'paused': serializer.toJson<bool>(paused),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'active': serializer.toJson<bool>(active),
    };
  }

  MemberPref copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubRev,
    bool? hubDirty,
    String? hubNode,
    bool? paused,
    int? sortOrder,
    bool? active,
  }) => MemberPref(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubRev: hubRev ?? this.hubRev,
    hubDirty: hubDirty ?? this.hubDirty,
    hubNode: hubNode ?? this.hubNode,
    paused: paused ?? this.paused,
    sortOrder: sortOrder ?? this.sortOrder,
    active: active ?? this.active,
  );
  MemberPref copyWithCompanion(MembersCompanion data) {
    return MemberPref(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubDirty: data.hubDirty.present ? data.hubDirty.value : this.hubDirty,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      paused: data.paused.present ? data.paused.value : this.paused,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemberPref(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('paused: $paused, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    paused,
    sortOrder,
    active,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemberPref &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubRev == this.hubRev &&
          other.hubDirty == this.hubDirty &&
          other.hubNode == this.hubNode &&
          other.paused == this.paused &&
          other.sortOrder == this.sortOrder &&
          other.active == this.active);
}

class MembersCompanion extends UpdateCompanion<MemberPref> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubRev;
  final Value<bool> hubDirty;
  final Value<String> hubNode;
  final Value<bool> paused;
  final Value<int> sortOrder;
  final Value<bool> active;
  final Value<int> rowid;
  const MembersCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.paused = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MembersCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.paused = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq);
  static Insertable<MemberPref> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubRev,
    Expression<bool>? hubDirty,
    Expression<String>? hubNode,
    Expression<bool>? paused,
    Expression<int>? sortOrder,
    Expression<bool>? active,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubDirty != null) 'hub_dirty': hubDirty,
      if (hubNode != null) 'hub_node': hubNode,
      if (paused != null) 'paused': paused,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (active != null) 'active': active,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MembersCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubRev,
    Value<bool>? hubDirty,
    Value<String>? hubNode,
    Value<bool>? paused,
    Value<int>? sortOrder,
    Value<bool>? active,
    Value<int>? rowid,
  }) {
    return MembersCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubRev: hubRev ?? this.hubRev,
      hubDirty: hubDirty ?? this.hubDirty,
      hubNode: hubNode ?? this.hubNode,
      paused: paused ?? this.paused,
      sortOrder: sortOrder ?? this.sortOrder,
      active: active ?? this.active,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubDirty.present) {
      map['hub_dirty'] = Variable<bool>(hubDirty.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (paused.present) {
      map['paused'] = Variable<bool>(paused.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MembersCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('paused: $paused, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('active: $active, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AreasTable extends Areas with TableInfo<$AreasTable, Area> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AreasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubDirtyMeta = const VerificationMeta(
    'hubDirty',
  );
  @override
  late final GeneratedColumn<bool> hubDirty = GeneratedColumn<bool>(
    'hub_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hub_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    name,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'areas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Area> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_dirty')) {
      context.handle(
        _hubDirtyMeta,
        hubDirty.isAcceptableOrUnknown(data['hub_dirty']!, _hubDirtyMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Area map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Area(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hub_dirty'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $AreasTable createAlias(String alias) {
    return $AreasTable(attachedDatabase, alias);
  }
}

class Area extends DataClass implements Insertable<Area> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubRev;
  final bool hubDirty;
  final String hubNode;
  final String? name;
  final int sortOrder;
  const Area({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubRev,
    required this.hubDirty,
    required this.hubNode,
    this.name,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_dirty'] = Variable<bool>(hubDirty);
    map['hub_node'] = Variable<String>(hubNode);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  AreasCompanion toCompanion(bool nullToAbsent) {
    return AreasCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubRev: Value(hubRev),
      hubDirty: Value(hubDirty),
      hubNode: Value(hubNode),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      sortOrder: Value(sortOrder),
    );
  }

  factory Area.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Area(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubDirty: serializer.fromJson<bool>(json['hubDirty']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      name: serializer.fromJson<String?>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubDirty': serializer.toJson<bool>(hubDirty),
      'hubNode': serializer.toJson<String>(hubNode),
      'name': serializer.toJson<String?>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  Area copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubRev,
    bool? hubDirty,
    String? hubNode,
    Value<String?> name = const Value.absent(),
    int? sortOrder,
  }) => Area(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubRev: hubRev ?? this.hubRev,
    hubDirty: hubDirty ?? this.hubDirty,
    hubNode: hubNode ?? this.hubNode,
    name: name.present ? name.value : this.name,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  Area copyWithCompanion(AreasCompanion data) {
    return Area(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubDirty: data.hubDirty.present ? data.hubDirty.value : this.hubDirty,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Area(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    name,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Area &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubRev == this.hubRev &&
          other.hubDirty == this.hubDirty &&
          other.hubNode == this.hubNode &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder);
}

class AreasCompanion extends UpdateCompanion<Area> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubRev;
  final Value<bool> hubDirty;
  final Value<String> hubNode;
  final Value<String?> name;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const AreasCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AreasCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq);
  static Insertable<Area> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubRev,
    Expression<bool>? hubDirty,
    Expression<String>? hubNode,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubDirty != null) 'hub_dirty': hubDirty,
      if (hubNode != null) 'hub_node': hubNode,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AreasCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubRev,
    Value<bool>? hubDirty,
    Value<String>? hubNode,
    Value<String?>? name,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return AreasCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubRev: hubRev ?? this.hubRev,
      hubDirty: hubDirty ?? this.hubDirty,
      hubNode: hubNode ?? this.hubNode,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubDirty.present) {
      map['hub_dirty'] = Variable<bool>(hubDirty.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AreasCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChoresTable extends Chores with TableInfo<$ChoresTable, Chore> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChoresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubDirtyMeta = const VerificationMeta(
    'hubDirty',
  );
  @override
  late final GeneratedColumn<bool> hubDirty = GeneratedColumn<bool>(
    'hub_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hub_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _areaIdMeta = const VerificationMeta('areaId');
  @override
  late final GeneratedColumn<String> areaId = GeneratedColumn<String>(
    'area_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effortMinutesMeta = const VerificationMeta(
    'effortMinutes',
  );
  @override
  late final GeneratedColumn<int> effortMinutes = GeneratedColumn<int>(
    'effort_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(15),
  );
  static const VerificationMeta _recurrenceMeta = const VerificationMeta(
    'recurrence',
  );
  @override
  late final GeneratedColumn<int> recurrence = GeneratedColumn<int>(
    'recurrence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
  );
  static const VerificationMeta _weekdaysMeta = const VerificationMeta(
    'weekdays',
  );
  @override
  late final GeneratedColumn<int> weekdays = GeneratedColumn<int>(
    'weekdays',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<int> dueDate = GeneratedColumn<int>(
    'due_date',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _assignmentMeta = const VerificationMeta(
    'assignment',
  );
  @override
  late final GeneratedColumn<int> assignment = GeneratedColumn<int>(
    'assignment',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _assigneeIdMeta = const VerificationMeta(
    'assigneeId',
  );
  @override
  late final GeneratedColumn<String> assigneeId = GeneratedColumn<String>(
    'assignee_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastDoneAtMeta = const VerificationMeta(
    'lastDoneAt',
  );
  @override
  late final GeneratedColumn<int> lastDoneAt = GeneratedColumn<int>(
    'last_done_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastDoneByMeta = const VerificationMeta(
    'lastDoneBy',
  );
  @override
  late final GeneratedColumn<String> lastDoneBy = GeneratedColumn<String>(
    'last_done_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _snoozedUntilMeta = const VerificationMeta(
    'snoozedUntil',
  );
  @override
  late final GeneratedColumn<int> snoozedUntil = GeneratedColumn<int>(
    'snoozed_until',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remindMeta = const VerificationMeta('remind');
  @override
  late final GeneratedColumn<bool> remind = GeneratedColumn<bool>(
    'remind',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remind" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    name,
    areaId,
    effortMinutes,
    recurrence,
    intervalDays,
    weekdays,
    dueDate,
    assignment,
    assigneeId,
    lastDoneAt,
    lastDoneBy,
    snoozedUntil,
    remind,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chores';
  @override
  VerificationContext validateIntegrity(
    Insertable<Chore> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_dirty')) {
      context.handle(
        _hubDirtyMeta,
        hubDirty.isAcceptableOrUnknown(data['hub_dirty']!, _hubDirtyMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('area_id')) {
      context.handle(
        _areaIdMeta,
        areaId.isAcceptableOrUnknown(data['area_id']!, _areaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_areaIdMeta);
    }
    if (data.containsKey('effort_minutes')) {
      context.handle(
        _effortMinutesMeta,
        effortMinutes.isAcceptableOrUnknown(
          data['effort_minutes']!,
          _effortMinutesMeta,
        ),
      );
    }
    if (data.containsKey('recurrence')) {
      context.handle(
        _recurrenceMeta,
        recurrence.isAcceptableOrUnknown(data['recurrence']!, _recurrenceMeta),
      );
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('weekdays')) {
      context.handle(
        _weekdaysMeta,
        weekdays.isAcceptableOrUnknown(data['weekdays']!, _weekdaysMeta),
      );
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    }
    if (data.containsKey('assignment')) {
      context.handle(
        _assignmentMeta,
        assignment.isAcceptableOrUnknown(data['assignment']!, _assignmentMeta),
      );
    }
    if (data.containsKey('assignee_id')) {
      context.handle(
        _assigneeIdMeta,
        assigneeId.isAcceptableOrUnknown(data['assignee_id']!, _assigneeIdMeta),
      );
    }
    if (data.containsKey('last_done_at')) {
      context.handle(
        _lastDoneAtMeta,
        lastDoneAt.isAcceptableOrUnknown(
          data['last_done_at']!,
          _lastDoneAtMeta,
        ),
      );
    }
    if (data.containsKey('last_done_by')) {
      context.handle(
        _lastDoneByMeta,
        lastDoneBy.isAcceptableOrUnknown(
          data['last_done_by']!,
          _lastDoneByMeta,
        ),
      );
    }
    if (data.containsKey('snoozed_until')) {
      context.handle(
        _snoozedUntilMeta,
        snoozedUntil.isAcceptableOrUnknown(
          data['snoozed_until']!,
          _snoozedUntilMeta,
        ),
      );
    }
    if (data.containsKey('remind')) {
      context.handle(
        _remindMeta,
        remind.isAcceptableOrUnknown(data['remind']!, _remindMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Chore map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Chore(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hub_dirty'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      areaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}area_id'],
      )!,
      effortMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effort_minutes'],
      )!,
      recurrence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recurrence'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      weekdays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekdays'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_date'],
      ),
      assignment: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}assignment'],
      )!,
      assigneeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assignee_id'],
      ),
      lastDoneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_done_at'],
      ),
      lastDoneBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_done_by'],
      ),
      snoozedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}snoozed_until'],
      ),
      remind: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remind'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ChoresTable createAlias(String alias) {
    return $ChoresTable(attachedDatabase, alias);
  }
}

class Chore extends DataClass implements Insertable<Chore> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubRev;
  final bool hubDirty;
  final String hubNode;
  final String name;
  final String areaId;
  final int effortMinutes;

  /// `Recurrence`-Index.
  final int recurrence;
  final int intervalDays;
  final int weekdays;
  final int? dueDate;

  /// `Assignment`-Index: niemand, Person, reihum.
  final int assignment;
  final String? assigneeId;
  final int? lastDoneAt;
  final String? lastDoneBy;
  final int? snoozedUntil;
  final bool remind;
  final int createdAt;
  const Chore({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubRev,
    required this.hubDirty,
    required this.hubNode,
    required this.name,
    required this.areaId,
    required this.effortMinutes,
    required this.recurrence,
    required this.intervalDays,
    required this.weekdays,
    this.dueDate,
    required this.assignment,
    this.assigneeId,
    this.lastDoneAt,
    this.lastDoneBy,
    this.snoozedUntil,
    required this.remind,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_dirty'] = Variable<bool>(hubDirty);
    map['hub_node'] = Variable<String>(hubNode);
    map['name'] = Variable<String>(name);
    map['area_id'] = Variable<String>(areaId);
    map['effort_minutes'] = Variable<int>(effortMinutes);
    map['recurrence'] = Variable<int>(recurrence);
    map['interval_days'] = Variable<int>(intervalDays);
    map['weekdays'] = Variable<int>(weekdays);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<int>(dueDate);
    }
    map['assignment'] = Variable<int>(assignment);
    if (!nullToAbsent || assigneeId != null) {
      map['assignee_id'] = Variable<String>(assigneeId);
    }
    if (!nullToAbsent || lastDoneAt != null) {
      map['last_done_at'] = Variable<int>(lastDoneAt);
    }
    if (!nullToAbsent || lastDoneBy != null) {
      map['last_done_by'] = Variable<String>(lastDoneBy);
    }
    if (!nullToAbsent || snoozedUntil != null) {
      map['snoozed_until'] = Variable<int>(snoozedUntil);
    }
    map['remind'] = Variable<bool>(remind);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  ChoresCompanion toCompanion(bool nullToAbsent) {
    return ChoresCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubRev: Value(hubRev),
      hubDirty: Value(hubDirty),
      hubNode: Value(hubNode),
      name: Value(name),
      areaId: Value(areaId),
      effortMinutes: Value(effortMinutes),
      recurrence: Value(recurrence),
      intervalDays: Value(intervalDays),
      weekdays: Value(weekdays),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      assignment: Value(assignment),
      assigneeId: assigneeId == null && nullToAbsent
          ? const Value.absent()
          : Value(assigneeId),
      lastDoneAt: lastDoneAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastDoneAt),
      lastDoneBy: lastDoneBy == null && nullToAbsent
          ? const Value.absent()
          : Value(lastDoneBy),
      snoozedUntil: snoozedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(snoozedUntil),
      remind: Value(remind),
      createdAt: Value(createdAt),
    );
  }

  factory Chore.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Chore(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubDirty: serializer.fromJson<bool>(json['hubDirty']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      name: serializer.fromJson<String>(json['name']),
      areaId: serializer.fromJson<String>(json['areaId']),
      effortMinutes: serializer.fromJson<int>(json['effortMinutes']),
      recurrence: serializer.fromJson<int>(json['recurrence']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      weekdays: serializer.fromJson<int>(json['weekdays']),
      dueDate: serializer.fromJson<int?>(json['dueDate']),
      assignment: serializer.fromJson<int>(json['assignment']),
      assigneeId: serializer.fromJson<String?>(json['assigneeId']),
      lastDoneAt: serializer.fromJson<int?>(json['lastDoneAt']),
      lastDoneBy: serializer.fromJson<String?>(json['lastDoneBy']),
      snoozedUntil: serializer.fromJson<int?>(json['snoozedUntil']),
      remind: serializer.fromJson<bool>(json['remind']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubDirty': serializer.toJson<bool>(hubDirty),
      'hubNode': serializer.toJson<String>(hubNode),
      'name': serializer.toJson<String>(name),
      'areaId': serializer.toJson<String>(areaId),
      'effortMinutes': serializer.toJson<int>(effortMinutes),
      'recurrence': serializer.toJson<int>(recurrence),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'weekdays': serializer.toJson<int>(weekdays),
      'dueDate': serializer.toJson<int?>(dueDate),
      'assignment': serializer.toJson<int>(assignment),
      'assigneeId': serializer.toJson<String?>(assigneeId),
      'lastDoneAt': serializer.toJson<int?>(lastDoneAt),
      'lastDoneBy': serializer.toJson<String?>(lastDoneBy),
      'snoozedUntil': serializer.toJson<int?>(snoozedUntil),
      'remind': serializer.toJson<bool>(remind),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  Chore copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubRev,
    bool? hubDirty,
    String? hubNode,
    String? name,
    String? areaId,
    int? effortMinutes,
    int? recurrence,
    int? intervalDays,
    int? weekdays,
    Value<int?> dueDate = const Value.absent(),
    int? assignment,
    Value<String?> assigneeId = const Value.absent(),
    Value<int?> lastDoneAt = const Value.absent(),
    Value<String?> lastDoneBy = const Value.absent(),
    Value<int?> snoozedUntil = const Value.absent(),
    bool? remind,
    int? createdAt,
  }) => Chore(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubRev: hubRev ?? this.hubRev,
    hubDirty: hubDirty ?? this.hubDirty,
    hubNode: hubNode ?? this.hubNode,
    name: name ?? this.name,
    areaId: areaId ?? this.areaId,
    effortMinutes: effortMinutes ?? this.effortMinutes,
    recurrence: recurrence ?? this.recurrence,
    intervalDays: intervalDays ?? this.intervalDays,
    weekdays: weekdays ?? this.weekdays,
    dueDate: dueDate.present ? dueDate.value : this.dueDate,
    assignment: assignment ?? this.assignment,
    assigneeId: assigneeId.present ? assigneeId.value : this.assigneeId,
    lastDoneAt: lastDoneAt.present ? lastDoneAt.value : this.lastDoneAt,
    lastDoneBy: lastDoneBy.present ? lastDoneBy.value : this.lastDoneBy,
    snoozedUntil: snoozedUntil.present ? snoozedUntil.value : this.snoozedUntil,
    remind: remind ?? this.remind,
    createdAt: createdAt ?? this.createdAt,
  );
  Chore copyWithCompanion(ChoresCompanion data) {
    return Chore(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubDirty: data.hubDirty.present ? data.hubDirty.value : this.hubDirty,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      name: data.name.present ? data.name.value : this.name,
      areaId: data.areaId.present ? data.areaId.value : this.areaId,
      effortMinutes: data.effortMinutes.present
          ? data.effortMinutes.value
          : this.effortMinutes,
      recurrence: data.recurrence.present
          ? data.recurrence.value
          : this.recurrence,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      weekdays: data.weekdays.present ? data.weekdays.value : this.weekdays,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      assignment: data.assignment.present
          ? data.assignment.value
          : this.assignment,
      assigneeId: data.assigneeId.present
          ? data.assigneeId.value
          : this.assigneeId,
      lastDoneAt: data.lastDoneAt.present
          ? data.lastDoneAt.value
          : this.lastDoneAt,
      lastDoneBy: data.lastDoneBy.present
          ? data.lastDoneBy.value
          : this.lastDoneBy,
      snoozedUntil: data.snoozedUntil.present
          ? data.snoozedUntil.value
          : this.snoozedUntil,
      remind: data.remind.present ? data.remind.value : this.remind,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Chore(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('areaId: $areaId, ')
          ..write('effortMinutes: $effortMinutes, ')
          ..write('recurrence: $recurrence, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('weekdays: $weekdays, ')
          ..write('dueDate: $dueDate, ')
          ..write('assignment: $assignment, ')
          ..write('assigneeId: $assigneeId, ')
          ..write('lastDoneAt: $lastDoneAt, ')
          ..write('lastDoneBy: $lastDoneBy, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('remind: $remind, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    name,
    areaId,
    effortMinutes,
    recurrence,
    intervalDays,
    weekdays,
    dueDate,
    assignment,
    assigneeId,
    lastDoneAt,
    lastDoneBy,
    snoozedUntil,
    remind,
    createdAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Chore &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubRev == this.hubRev &&
          other.hubDirty == this.hubDirty &&
          other.hubNode == this.hubNode &&
          other.name == this.name &&
          other.areaId == this.areaId &&
          other.effortMinutes == this.effortMinutes &&
          other.recurrence == this.recurrence &&
          other.intervalDays == this.intervalDays &&
          other.weekdays == this.weekdays &&
          other.dueDate == this.dueDate &&
          other.assignment == this.assignment &&
          other.assigneeId == this.assigneeId &&
          other.lastDoneAt == this.lastDoneAt &&
          other.lastDoneBy == this.lastDoneBy &&
          other.snoozedUntil == this.snoozedUntil &&
          other.remind == this.remind &&
          other.createdAt == this.createdAt);
}

class ChoresCompanion extends UpdateCompanion<Chore> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubRev;
  final Value<bool> hubDirty;
  final Value<String> hubNode;
  final Value<String> name;
  final Value<String> areaId;
  final Value<int> effortMinutes;
  final Value<int> recurrence;
  final Value<int> intervalDays;
  final Value<int> weekdays;
  final Value<int?> dueDate;
  final Value<int> assignment;
  final Value<String?> assigneeId;
  final Value<int?> lastDoneAt;
  final Value<String?> lastDoneBy;
  final Value<int?> snoozedUntil;
  final Value<bool> remind;
  final Value<int> createdAt;
  final Value<int> rowid;
  const ChoresCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.areaId = const Value.absent(),
    this.effortMinutes = const Value.absent(),
    this.recurrence = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.weekdays = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.assignment = const Value.absent(),
    this.assigneeId = const Value.absent(),
    this.lastDoneAt = const Value.absent(),
    this.lastDoneBy = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.remind = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChoresCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String name,
    required String areaId,
    this.effortMinutes = const Value.absent(),
    this.recurrence = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.weekdays = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.assignment = const Value.absent(),
    this.assigneeId = const Value.absent(),
    this.lastDoneAt = const Value.absent(),
    this.lastDoneBy = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.remind = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       name = Value(name),
       areaId = Value(areaId),
       createdAt = Value(createdAt);
  static Insertable<Chore> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubRev,
    Expression<bool>? hubDirty,
    Expression<String>? hubNode,
    Expression<String>? name,
    Expression<String>? areaId,
    Expression<int>? effortMinutes,
    Expression<int>? recurrence,
    Expression<int>? intervalDays,
    Expression<int>? weekdays,
    Expression<int>? dueDate,
    Expression<int>? assignment,
    Expression<String>? assigneeId,
    Expression<int>? lastDoneAt,
    Expression<String>? lastDoneBy,
    Expression<int>? snoozedUntil,
    Expression<bool>? remind,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubDirty != null) 'hub_dirty': hubDirty,
      if (hubNode != null) 'hub_node': hubNode,
      if (name != null) 'name': name,
      if (areaId != null) 'area_id': areaId,
      if (effortMinutes != null) 'effort_minutes': effortMinutes,
      if (recurrence != null) 'recurrence': recurrence,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (weekdays != null) 'weekdays': weekdays,
      if (dueDate != null) 'due_date': dueDate,
      if (assignment != null) 'assignment': assignment,
      if (assigneeId != null) 'assignee_id': assigneeId,
      if (lastDoneAt != null) 'last_done_at': lastDoneAt,
      if (lastDoneBy != null) 'last_done_by': lastDoneBy,
      if (snoozedUntil != null) 'snoozed_until': snoozedUntil,
      if (remind != null) 'remind': remind,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChoresCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubRev,
    Value<bool>? hubDirty,
    Value<String>? hubNode,
    Value<String>? name,
    Value<String>? areaId,
    Value<int>? effortMinutes,
    Value<int>? recurrence,
    Value<int>? intervalDays,
    Value<int>? weekdays,
    Value<int?>? dueDate,
    Value<int>? assignment,
    Value<String?>? assigneeId,
    Value<int?>? lastDoneAt,
    Value<String?>? lastDoneBy,
    Value<int?>? snoozedUntil,
    Value<bool>? remind,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return ChoresCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubRev: hubRev ?? this.hubRev,
      hubDirty: hubDirty ?? this.hubDirty,
      hubNode: hubNode ?? this.hubNode,
      name: name ?? this.name,
      areaId: areaId ?? this.areaId,
      effortMinutes: effortMinutes ?? this.effortMinutes,
      recurrence: recurrence ?? this.recurrence,
      intervalDays: intervalDays ?? this.intervalDays,
      weekdays: weekdays ?? this.weekdays,
      dueDate: dueDate ?? this.dueDate,
      assignment: assignment ?? this.assignment,
      assigneeId: assigneeId ?? this.assigneeId,
      lastDoneAt: lastDoneAt ?? this.lastDoneAt,
      lastDoneBy: lastDoneBy ?? this.lastDoneBy,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
      remind: remind ?? this.remind,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubDirty.present) {
      map['hub_dirty'] = Variable<bool>(hubDirty.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (areaId.present) {
      map['area_id'] = Variable<String>(areaId.value);
    }
    if (effortMinutes.present) {
      map['effort_minutes'] = Variable<int>(effortMinutes.value);
    }
    if (recurrence.present) {
      map['recurrence'] = Variable<int>(recurrence.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (weekdays.present) {
      map['weekdays'] = Variable<int>(weekdays.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<int>(dueDate.value);
    }
    if (assignment.present) {
      map['assignment'] = Variable<int>(assignment.value);
    }
    if (assigneeId.present) {
      map['assignee_id'] = Variable<String>(assigneeId.value);
    }
    if (lastDoneAt.present) {
      map['last_done_at'] = Variable<int>(lastDoneAt.value);
    }
    if (lastDoneBy.present) {
      map['last_done_by'] = Variable<String>(lastDoneBy.value);
    }
    if (snoozedUntil.present) {
      map['snoozed_until'] = Variable<int>(snoozedUntil.value);
    }
    if (remind.present) {
      map['remind'] = Variable<bool>(remind.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChoresCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('areaId: $areaId, ')
          ..write('effortMinutes: $effortMinutes, ')
          ..write('recurrence: $recurrence, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('weekdays: $weekdays, ')
          ..write('dueDate: $dueDate, ')
          ..write('assignment: $assignment, ')
          ..write('assigneeId: $assigneeId, ')
          ..write('lastDoneAt: $lastDoneAt, ')
          ..write('lastDoneBy: $lastDoneBy, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('remind: $remind, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChoreCompletionsTable extends ChoreCompletions
    with TableInfo<$ChoreCompletionsTable, ChoreCompletion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChoreCompletionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubDirtyMeta = const VerificationMeta(
    'hubDirty',
  );
  @override
  late final GeneratedColumn<bool> hubDirty = GeneratedColumn<bool>(
    'hub_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hub_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _choreIdMeta = const VerificationMeta(
    'choreId',
  );
  @override
  late final GeneratedColumn<String> choreId = GeneratedColumn<String>(
    'chore_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doneAtMeta = const VerificationMeta('doneAt');
  @override
  late final GeneratedColumn<int> doneAt = GeneratedColumn<int>(
    'done_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effortMinutesMeta = const VerificationMeta(
    'effortMinutes',
  );
  @override
  late final GeneratedColumn<int> effortMinutes = GeneratedColumn<int>(
    'effort_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    choreId,
    memberId,
    doneAt,
    effortMinutes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chore_completions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChoreCompletion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_dirty')) {
      context.handle(
        _hubDirtyMeta,
        hubDirty.isAcceptableOrUnknown(data['hub_dirty']!, _hubDirtyMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('chore_id')) {
      context.handle(
        _choreIdMeta,
        choreId.isAcceptableOrUnknown(data['chore_id']!, _choreIdMeta),
      );
    } else if (isInserting) {
      context.missing(_choreIdMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    }
    if (data.containsKey('done_at')) {
      context.handle(
        _doneAtMeta,
        doneAt.isAcceptableOrUnknown(data['done_at']!, _doneAtMeta),
      );
    } else if (isInserting) {
      context.missing(_doneAtMeta);
    }
    if (data.containsKey('effort_minutes')) {
      context.handle(
        _effortMinutesMeta,
        effortMinutes.isAcceptableOrUnknown(
          data['effort_minutes']!,
          _effortMinutesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChoreCompletion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChoreCompletion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hub_dirty'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      choreId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chore_id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      ),
      doneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}done_at'],
      )!,
      effortMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effort_minutes'],
      )!,
    );
  }

  @override
  $ChoreCompletionsTable createAlias(String alias) {
    return $ChoreCompletionsTable(attachedDatabase, alias);
  }
}

class ChoreCompletion extends DataClass implements Insertable<ChoreCompletion> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubRev;
  final bool hubDirty;
  final String hubNode;
  final String choreId;
  final String? memberId;
  final int doneAt;
  final int effortMinutes;
  const ChoreCompletion({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubRev,
    required this.hubDirty,
    required this.hubNode,
    required this.choreId,
    this.memberId,
    required this.doneAt,
    required this.effortMinutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_dirty'] = Variable<bool>(hubDirty);
    map['hub_node'] = Variable<String>(hubNode);
    map['chore_id'] = Variable<String>(choreId);
    if (!nullToAbsent || memberId != null) {
      map['member_id'] = Variable<String>(memberId);
    }
    map['done_at'] = Variable<int>(doneAt);
    map['effort_minutes'] = Variable<int>(effortMinutes);
    return map;
  }

  ChoreCompletionsCompanion toCompanion(bool nullToAbsent) {
    return ChoreCompletionsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubRev: Value(hubRev),
      hubDirty: Value(hubDirty),
      hubNode: Value(hubNode),
      choreId: Value(choreId),
      memberId: memberId == null && nullToAbsent
          ? const Value.absent()
          : Value(memberId),
      doneAt: Value(doneAt),
      effortMinutes: Value(effortMinutes),
    );
  }

  factory ChoreCompletion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChoreCompletion(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubDirty: serializer.fromJson<bool>(json['hubDirty']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      choreId: serializer.fromJson<String>(json['choreId']),
      memberId: serializer.fromJson<String?>(json['memberId']),
      doneAt: serializer.fromJson<int>(json['doneAt']),
      effortMinutes: serializer.fromJson<int>(json['effortMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubDirty': serializer.toJson<bool>(hubDirty),
      'hubNode': serializer.toJson<String>(hubNode),
      'choreId': serializer.toJson<String>(choreId),
      'memberId': serializer.toJson<String?>(memberId),
      'doneAt': serializer.toJson<int>(doneAt),
      'effortMinutes': serializer.toJson<int>(effortMinutes),
    };
  }

  ChoreCompletion copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubRev,
    bool? hubDirty,
    String? hubNode,
    String? choreId,
    Value<String?> memberId = const Value.absent(),
    int? doneAt,
    int? effortMinutes,
  }) => ChoreCompletion(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubRev: hubRev ?? this.hubRev,
    hubDirty: hubDirty ?? this.hubDirty,
    hubNode: hubNode ?? this.hubNode,
    choreId: choreId ?? this.choreId,
    memberId: memberId.present ? memberId.value : this.memberId,
    doneAt: doneAt ?? this.doneAt,
    effortMinutes: effortMinutes ?? this.effortMinutes,
  );
  ChoreCompletion copyWithCompanion(ChoreCompletionsCompanion data) {
    return ChoreCompletion(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubDirty: data.hubDirty.present ? data.hubDirty.value : this.hubDirty,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      choreId: data.choreId.present ? data.choreId.value : this.choreId,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      doneAt: data.doneAt.present ? data.doneAt.value : this.doneAt,
      effortMinutes: data.effortMinutes.present
          ? data.effortMinutes.value
          : this.effortMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChoreCompletion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('choreId: $choreId, ')
          ..write('memberId: $memberId, ')
          ..write('doneAt: $doneAt, ')
          ..write('effortMinutes: $effortMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    choreId,
    memberId,
    doneAt,
    effortMinutes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChoreCompletion &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubRev == this.hubRev &&
          other.hubDirty == this.hubDirty &&
          other.hubNode == this.hubNode &&
          other.choreId == this.choreId &&
          other.memberId == this.memberId &&
          other.doneAt == this.doneAt &&
          other.effortMinutes == this.effortMinutes);
}

class ChoreCompletionsCompanion extends UpdateCompanion<ChoreCompletion> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubRev;
  final Value<bool> hubDirty;
  final Value<String> hubNode;
  final Value<String> choreId;
  final Value<String?> memberId;
  final Value<int> doneAt;
  final Value<int> effortMinutes;
  final Value<int> rowid;
  const ChoreCompletionsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.choreId = const Value.absent(),
    this.memberId = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.effortMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChoreCompletionsCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String choreId,
    this.memberId = const Value.absent(),
    required int doneAt,
    this.effortMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       choreId = Value(choreId),
       doneAt = Value(doneAt);
  static Insertable<ChoreCompletion> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubRev,
    Expression<bool>? hubDirty,
    Expression<String>? hubNode,
    Expression<String>? choreId,
    Expression<String>? memberId,
    Expression<int>? doneAt,
    Expression<int>? effortMinutes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubDirty != null) 'hub_dirty': hubDirty,
      if (hubNode != null) 'hub_node': hubNode,
      if (choreId != null) 'chore_id': choreId,
      if (memberId != null) 'member_id': memberId,
      if (doneAt != null) 'done_at': doneAt,
      if (effortMinutes != null) 'effort_minutes': effortMinutes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChoreCompletionsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubRev,
    Value<bool>? hubDirty,
    Value<String>? hubNode,
    Value<String>? choreId,
    Value<String?>? memberId,
    Value<int>? doneAt,
    Value<int>? effortMinutes,
    Value<int>? rowid,
  }) {
    return ChoreCompletionsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubRev: hubRev ?? this.hubRev,
      hubDirty: hubDirty ?? this.hubDirty,
      hubNode: hubNode ?? this.hubNode,
      choreId: choreId ?? this.choreId,
      memberId: memberId ?? this.memberId,
      doneAt: doneAt ?? this.doneAt,
      effortMinutes: effortMinutes ?? this.effortMinutes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubDirty.present) {
      map['hub_dirty'] = Variable<bool>(hubDirty.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (choreId.present) {
      map['chore_id'] = Variable<String>(choreId.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (doneAt.present) {
      map['done_at'] = Variable<int>(doneAt.value);
    }
    if (effortMinutes.present) {
      map['effort_minutes'] = Variable<int>(effortMinutes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChoreCompletionsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('choreId: $choreId, ')
          ..write('memberId: $memberId, ')
          ..write('doneAt: $doneAt, ')
          ..write('effortMinutes: $effortMinutes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WastePickupsTable extends WastePickups
    with TableInfo<$WastePickupsTable, WastePickup> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WastePickupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubDirtyMeta = const VerificationMeta(
    'hubDirty',
  );
  @override
  late final GeneratedColumn<bool> hubDirty = GeneratedColumn<bool>(
    'hub_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hub_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<int> type = GeneratedColumn<int>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assigneeIdMeta = const VerificationMeta(
    'assigneeId',
  );
  @override
  late final GeneratedColumn<String> assigneeId = GeneratedColumn<String>(
    'assignee_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    type,
    day,
    assigneeId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'waste_pickups';
  @override
  VerificationContext validateIntegrity(
    Insertable<WastePickup> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_dirty')) {
      context.handle(
        _hubDirtyMeta,
        hubDirty.isAcceptableOrUnknown(data['hub_dirty']!, _hubDirtyMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('assignee_id')) {
      context.handle(
        _assigneeIdMeta,
        assigneeId.isAcceptableOrUnknown(data['assignee_id']!, _assigneeIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WastePickup map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WastePickup(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hub_dirty'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}type'],
      )!,
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      assigneeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assignee_id'],
      ),
    );
  }

  @override
  $WastePickupsTable createAlias(String alias) {
    return $WastePickupsTable(attachedDatabase, alias);
  }
}

class WastePickup extends DataClass implements Insertable<WastePickup> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubRev;
  final bool hubDirty;
  final String hubNode;

  /// `WasteType`-Index.
  final int type;

  /// Tag als `yyyy-MM-dd`.
  final String day;
  final String? assigneeId;
  const WastePickup({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubRev,
    required this.hubDirty,
    required this.hubNode,
    required this.type,
    required this.day,
    this.assigneeId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_dirty'] = Variable<bool>(hubDirty);
    map['hub_node'] = Variable<String>(hubNode);
    map['type'] = Variable<int>(type);
    map['day'] = Variable<String>(day);
    if (!nullToAbsent || assigneeId != null) {
      map['assignee_id'] = Variable<String>(assigneeId);
    }
    return map;
  }

  WastePickupsCompanion toCompanion(bool nullToAbsent) {
    return WastePickupsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubRev: Value(hubRev),
      hubDirty: Value(hubDirty),
      hubNode: Value(hubNode),
      type: Value(type),
      day: Value(day),
      assigneeId: assigneeId == null && nullToAbsent
          ? const Value.absent()
          : Value(assigneeId),
    );
  }

  factory WastePickup.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WastePickup(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubDirty: serializer.fromJson<bool>(json['hubDirty']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      type: serializer.fromJson<int>(json['type']),
      day: serializer.fromJson<String>(json['day']),
      assigneeId: serializer.fromJson<String?>(json['assigneeId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubDirty': serializer.toJson<bool>(hubDirty),
      'hubNode': serializer.toJson<String>(hubNode),
      'type': serializer.toJson<int>(type),
      'day': serializer.toJson<String>(day),
      'assigneeId': serializer.toJson<String?>(assigneeId),
    };
  }

  WastePickup copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubRev,
    bool? hubDirty,
    String? hubNode,
    int? type,
    String? day,
    Value<String?> assigneeId = const Value.absent(),
  }) => WastePickup(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubRev: hubRev ?? this.hubRev,
    hubDirty: hubDirty ?? this.hubDirty,
    hubNode: hubNode ?? this.hubNode,
    type: type ?? this.type,
    day: day ?? this.day,
    assigneeId: assigneeId.present ? assigneeId.value : this.assigneeId,
  );
  WastePickup copyWithCompanion(WastePickupsCompanion data) {
    return WastePickup(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubDirty: data.hubDirty.present ? data.hubDirty.value : this.hubDirty,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      type: data.type.present ? data.type.value : this.type,
      day: data.day.present ? data.day.value : this.day,
      assigneeId: data.assigneeId.present
          ? data.assigneeId.value
          : this.assigneeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WastePickup(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('type: $type, ')
          ..write('day: $day, ')
          ..write('assigneeId: $assigneeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    type,
    day,
    assigneeId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WastePickup &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubRev == this.hubRev &&
          other.hubDirty == this.hubDirty &&
          other.hubNode == this.hubNode &&
          other.type == this.type &&
          other.day == this.day &&
          other.assigneeId == this.assigneeId);
}

class WastePickupsCompanion extends UpdateCompanion<WastePickup> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubRev;
  final Value<bool> hubDirty;
  final Value<String> hubNode;
  final Value<int> type;
  final Value<String> day;
  final Value<String?> assigneeId;
  final Value<int> rowid;
  const WastePickupsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.type = const Value.absent(),
    this.day = const Value.absent(),
    this.assigneeId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WastePickupsCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    required int type,
    required String day,
    this.assigneeId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       type = Value(type),
       day = Value(day);
  static Insertable<WastePickup> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubRev,
    Expression<bool>? hubDirty,
    Expression<String>? hubNode,
    Expression<int>? type,
    Expression<String>? day,
    Expression<String>? assigneeId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubDirty != null) 'hub_dirty': hubDirty,
      if (hubNode != null) 'hub_node': hubNode,
      if (type != null) 'type': type,
      if (day != null) 'day': day,
      if (assigneeId != null) 'assignee_id': assigneeId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WastePickupsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubRev,
    Value<bool>? hubDirty,
    Value<String>? hubNode,
    Value<int>? type,
    Value<String>? day,
    Value<String?>? assigneeId,
    Value<int>? rowid,
  }) {
    return WastePickupsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubRev: hubRev ?? this.hubRev,
      hubDirty: hubDirty ?? this.hubDirty,
      hubNode: hubNode ?? this.hubNode,
      type: type ?? this.type,
      day: day ?? this.day,
      assigneeId: assigneeId ?? this.assigneeId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubDirty.present) {
      map['hub_dirty'] = Variable<bool>(hubDirty.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (type.present) {
      map['type'] = Variable<int>(type.value);
    }
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (assigneeId.present) {
      map['assignee_id'] = Variable<String>(assigneeId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WastePickupsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('type: $type, ')
          ..write('day: $day, ')
          ..write('assigneeId: $assigneeId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LaundryLoadsTable extends LaundryLoads
    with TableInfo<$LaundryLoadsTable, LaundryLoad> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LaundryLoadsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubDirtyMeta = const VerificationMeta(
    'hubDirty',
  );
  @override
  late final GeneratedColumn<bool> hubDirty = GeneratedColumn<bool>(
    'hub_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hub_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stageMeta = const VerificationMeta('stage');
  @override
  late final GeneratedColumn<int> stage = GeneratedColumn<int>(
    'stage',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endsAtMeta = const VerificationMeta('endsAt');
  @override
  late final GeneratedColumn<int> endsAt = GeneratedColumn<int>(
    'ends_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedByMeta = const VerificationMeta(
    'startedBy',
  );
  @override
  late final GeneratedColumn<String> startedBy = GeneratedColumn<String>(
    'started_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _assigneeIdMeta = const VerificationMeta(
    'assigneeId',
  );
  @override
  late final GeneratedColumn<String> assigneeId = GeneratedColumn<String>(
    'assignee_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doneAtMeta = const VerificationMeta('doneAt');
  @override
  late final GeneratedColumn<int> doneAt = GeneratedColumn<int>(
    'done_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doneByMeta = const VerificationMeta('doneBy');
  @override
  late final GeneratedColumn<String> doneBy = GeneratedColumn<String>(
    'done_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    label,
    stage,
    startedAt,
    endsAt,
    startedBy,
    assigneeId,
    doneAt,
    doneBy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'laundry_loads';
  @override
  VerificationContext validateIntegrity(
    Insertable<LaundryLoad> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_dirty')) {
      context.handle(
        _hubDirtyMeta,
        hubDirty.isAcceptableOrUnknown(data['hub_dirty']!, _hubDirtyMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('stage')) {
      context.handle(
        _stageMeta,
        stage.isAcceptableOrUnknown(data['stage']!, _stageMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ends_at')) {
      context.handle(
        _endsAtMeta,
        endsAt.isAcceptableOrUnknown(data['ends_at']!, _endsAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endsAtMeta);
    }
    if (data.containsKey('started_by')) {
      context.handle(
        _startedByMeta,
        startedBy.isAcceptableOrUnknown(data['started_by']!, _startedByMeta),
      );
    }
    if (data.containsKey('assignee_id')) {
      context.handle(
        _assigneeIdMeta,
        assigneeId.isAcceptableOrUnknown(data['assignee_id']!, _assigneeIdMeta),
      );
    }
    if (data.containsKey('done_at')) {
      context.handle(
        _doneAtMeta,
        doneAt.isAcceptableOrUnknown(data['done_at']!, _doneAtMeta),
      );
    }
    if (data.containsKey('done_by')) {
      context.handle(
        _doneByMeta,
        doneBy.isAcceptableOrUnknown(data['done_by']!, _doneByMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LaundryLoad map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LaundryLoad(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hub_dirty'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      stage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stage'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at'],
      )!,
      endsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ends_at'],
      )!,
      startedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}started_by'],
      ),
      assigneeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assignee_id'],
      ),
      doneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}done_at'],
      ),
      doneBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}done_by'],
      ),
    );
  }

  @override
  $LaundryLoadsTable createAlias(String alias) {
    return $LaundryLoadsTable(attachedDatabase, alias);
  }
}

class LaundryLoad extends DataClass implements Insertable<LaundryLoad> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubRev;
  final bool hubDirty;
  final String hubNode;

  /// Freitext, z. B. „Buntwäsche 40°“ oder „Handtücher“.
  final String label;

  /// `LaundryStage`-Index.
  final int stage;
  final int startedAt;

  /// Ende des Programms (Erinnerung „Wäsche ist fertig“).
  final int endsAt;
  final String? startedBy;

  /// Wer aufhängt/wegräumt (Profil-ID); `null` = wer Zeit hat.
  final String? assigneeId;
  final int? doneAt;
  final String? doneBy;
  const LaundryLoad({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubRev,
    required this.hubDirty,
    required this.hubNode,
    required this.label,
    required this.stage,
    required this.startedAt,
    required this.endsAt,
    this.startedBy,
    this.assigneeId,
    this.doneAt,
    this.doneBy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_dirty'] = Variable<bool>(hubDirty);
    map['hub_node'] = Variable<String>(hubNode);
    map['label'] = Variable<String>(label);
    map['stage'] = Variable<int>(stage);
    map['started_at'] = Variable<int>(startedAt);
    map['ends_at'] = Variable<int>(endsAt);
    if (!nullToAbsent || startedBy != null) {
      map['started_by'] = Variable<String>(startedBy);
    }
    if (!nullToAbsent || assigneeId != null) {
      map['assignee_id'] = Variable<String>(assigneeId);
    }
    if (!nullToAbsent || doneAt != null) {
      map['done_at'] = Variable<int>(doneAt);
    }
    if (!nullToAbsent || doneBy != null) {
      map['done_by'] = Variable<String>(doneBy);
    }
    return map;
  }

  LaundryLoadsCompanion toCompanion(bool nullToAbsent) {
    return LaundryLoadsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubRev: Value(hubRev),
      hubDirty: Value(hubDirty),
      hubNode: Value(hubNode),
      label: Value(label),
      stage: Value(stage),
      startedAt: Value(startedAt),
      endsAt: Value(endsAt),
      startedBy: startedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(startedBy),
      assigneeId: assigneeId == null && nullToAbsent
          ? const Value.absent()
          : Value(assigneeId),
      doneAt: doneAt == null && nullToAbsent
          ? const Value.absent()
          : Value(doneAt),
      doneBy: doneBy == null && nullToAbsent
          ? const Value.absent()
          : Value(doneBy),
    );
  }

  factory LaundryLoad.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LaundryLoad(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubDirty: serializer.fromJson<bool>(json['hubDirty']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      label: serializer.fromJson<String>(json['label']),
      stage: serializer.fromJson<int>(json['stage']),
      startedAt: serializer.fromJson<int>(json['startedAt']),
      endsAt: serializer.fromJson<int>(json['endsAt']),
      startedBy: serializer.fromJson<String?>(json['startedBy']),
      assigneeId: serializer.fromJson<String?>(json['assigneeId']),
      doneAt: serializer.fromJson<int?>(json['doneAt']),
      doneBy: serializer.fromJson<String?>(json['doneBy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubDirty': serializer.toJson<bool>(hubDirty),
      'hubNode': serializer.toJson<String>(hubNode),
      'label': serializer.toJson<String>(label),
      'stage': serializer.toJson<int>(stage),
      'startedAt': serializer.toJson<int>(startedAt),
      'endsAt': serializer.toJson<int>(endsAt),
      'startedBy': serializer.toJson<String?>(startedBy),
      'assigneeId': serializer.toJson<String?>(assigneeId),
      'doneAt': serializer.toJson<int?>(doneAt),
      'doneBy': serializer.toJson<String?>(doneBy),
    };
  }

  LaundryLoad copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubRev,
    bool? hubDirty,
    String? hubNode,
    String? label,
    int? stage,
    int? startedAt,
    int? endsAt,
    Value<String?> startedBy = const Value.absent(),
    Value<String?> assigneeId = const Value.absent(),
    Value<int?> doneAt = const Value.absent(),
    Value<String?> doneBy = const Value.absent(),
  }) => LaundryLoad(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubRev: hubRev ?? this.hubRev,
    hubDirty: hubDirty ?? this.hubDirty,
    hubNode: hubNode ?? this.hubNode,
    label: label ?? this.label,
    stage: stage ?? this.stage,
    startedAt: startedAt ?? this.startedAt,
    endsAt: endsAt ?? this.endsAt,
    startedBy: startedBy.present ? startedBy.value : this.startedBy,
    assigneeId: assigneeId.present ? assigneeId.value : this.assigneeId,
    doneAt: doneAt.present ? doneAt.value : this.doneAt,
    doneBy: doneBy.present ? doneBy.value : this.doneBy,
  );
  LaundryLoad copyWithCompanion(LaundryLoadsCompanion data) {
    return LaundryLoad(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubDirty: data.hubDirty.present ? data.hubDirty.value : this.hubDirty,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      label: data.label.present ? data.label.value : this.label,
      stage: data.stage.present ? data.stage.value : this.stage,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endsAt: data.endsAt.present ? data.endsAt.value : this.endsAt,
      startedBy: data.startedBy.present ? data.startedBy.value : this.startedBy,
      assigneeId: data.assigneeId.present
          ? data.assigneeId.value
          : this.assigneeId,
      doneAt: data.doneAt.present ? data.doneAt.value : this.doneAt,
      doneBy: data.doneBy.present ? data.doneBy.value : this.doneBy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LaundryLoad(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('label: $label, ')
          ..write('stage: $stage, ')
          ..write('startedAt: $startedAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('startedBy: $startedBy, ')
          ..write('assigneeId: $assigneeId, ')
          ..write('doneAt: $doneAt, ')
          ..write('doneBy: $doneBy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    label,
    stage,
    startedAt,
    endsAt,
    startedBy,
    assigneeId,
    doneAt,
    doneBy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LaundryLoad &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubRev == this.hubRev &&
          other.hubDirty == this.hubDirty &&
          other.hubNode == this.hubNode &&
          other.label == this.label &&
          other.stage == this.stage &&
          other.startedAt == this.startedAt &&
          other.endsAt == this.endsAt &&
          other.startedBy == this.startedBy &&
          other.assigneeId == this.assigneeId &&
          other.doneAt == this.doneAt &&
          other.doneBy == this.doneBy);
}

class LaundryLoadsCompanion extends UpdateCompanion<LaundryLoad> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubRev;
  final Value<bool> hubDirty;
  final Value<String> hubNode;
  final Value<String> label;
  final Value<int> stage;
  final Value<int> startedAt;
  final Value<int> endsAt;
  final Value<String?> startedBy;
  final Value<String?> assigneeId;
  final Value<int?> doneAt;
  final Value<String?> doneBy;
  final Value<int> rowid;
  const LaundryLoadsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.label = const Value.absent(),
    this.stage = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endsAt = const Value.absent(),
    this.startedBy = const Value.absent(),
    this.assigneeId = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.doneBy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LaundryLoadsCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String label,
    this.stage = const Value.absent(),
    required int startedAt,
    required int endsAt,
    this.startedBy = const Value.absent(),
    this.assigneeId = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.doneBy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       label = Value(label),
       startedAt = Value(startedAt),
       endsAt = Value(endsAt);
  static Insertable<LaundryLoad> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubRev,
    Expression<bool>? hubDirty,
    Expression<String>? hubNode,
    Expression<String>? label,
    Expression<int>? stage,
    Expression<int>? startedAt,
    Expression<int>? endsAt,
    Expression<String>? startedBy,
    Expression<String>? assigneeId,
    Expression<int>? doneAt,
    Expression<String>? doneBy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubDirty != null) 'hub_dirty': hubDirty,
      if (hubNode != null) 'hub_node': hubNode,
      if (label != null) 'label': label,
      if (stage != null) 'stage': stage,
      if (startedAt != null) 'started_at': startedAt,
      if (endsAt != null) 'ends_at': endsAt,
      if (startedBy != null) 'started_by': startedBy,
      if (assigneeId != null) 'assignee_id': assigneeId,
      if (doneAt != null) 'done_at': doneAt,
      if (doneBy != null) 'done_by': doneBy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LaundryLoadsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubRev,
    Value<bool>? hubDirty,
    Value<String>? hubNode,
    Value<String>? label,
    Value<int>? stage,
    Value<int>? startedAt,
    Value<int>? endsAt,
    Value<String?>? startedBy,
    Value<String?>? assigneeId,
    Value<int?>? doneAt,
    Value<String?>? doneBy,
    Value<int>? rowid,
  }) {
    return LaundryLoadsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubRev: hubRev ?? this.hubRev,
      hubDirty: hubDirty ?? this.hubDirty,
      hubNode: hubNode ?? this.hubNode,
      label: label ?? this.label,
      stage: stage ?? this.stage,
      startedAt: startedAt ?? this.startedAt,
      endsAt: endsAt ?? this.endsAt,
      startedBy: startedBy ?? this.startedBy,
      assigneeId: assigneeId ?? this.assigneeId,
      doneAt: doneAt ?? this.doneAt,
      doneBy: doneBy ?? this.doneBy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubDirty.present) {
      map['hub_dirty'] = Variable<bool>(hubDirty.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (stage.present) {
      map['stage'] = Variable<int>(stage.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (endsAt.present) {
      map['ends_at'] = Variable<int>(endsAt.value);
    }
    if (startedBy.present) {
      map['started_by'] = Variable<String>(startedBy.value);
    }
    if (assigneeId.present) {
      map['assignee_id'] = Variable<String>(assigneeId.value);
    }
    if (doneAt.present) {
      map['done_at'] = Variable<int>(doneAt.value);
    }
    if (doneBy.present) {
      map['done_by'] = Variable<String>(doneBy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LaundryLoadsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('label: $label, ')
          ..write('stage: $stage, ')
          ..write('startedAt: $startedAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('startedBy: $startedBy, ')
          ..write('assigneeId: $assigneeId, ')
          ..write('doneAt: $doneAt, ')
          ..write('doneBy: $doneBy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LaundryProgramsTable extends LaundryPrograms
    with TableInfo<$LaundryProgramsTable, LaundryProgram> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LaundryProgramsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubDirtyMeta = const VerificationMeta(
    'hubDirty',
  );
  @override
  late final GeneratedColumn<bool> hubDirty = GeneratedColumn<bool>(
    'hub_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hub_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minutesMeta = const VerificationMeta(
    'minutes',
  );
  @override
  late final GeneratedColumn<int> minutes = GeneratedColumn<int>(
    'minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    name,
    minutes,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'laundry_programs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LaundryProgram> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_dirty')) {
      context.handle(
        _hubDirtyMeta,
        hubDirty.isAcceptableOrUnknown(data['hub_dirty']!, _hubDirtyMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('minutes')) {
      context.handle(
        _minutesMeta,
        minutes.isAcceptableOrUnknown(data['minutes']!, _minutesMeta),
      );
    } else if (isInserting) {
      context.missing(_minutesMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LaundryProgram map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LaundryProgram(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hub_dirty'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      minutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $LaundryProgramsTable createAlias(String alias) {
    return $LaundryProgramsTable(attachedDatabase, alias);
  }
}

class LaundryProgram extends DataClass implements Insertable<LaundryProgram> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubRev;
  final bool hubDirty;
  final String hubNode;
  final String name;
  final int minutes;
  final int sortOrder;
  const LaundryProgram({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubRev,
    required this.hubDirty,
    required this.hubNode,
    required this.name,
    required this.minutes,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_dirty'] = Variable<bool>(hubDirty);
    map['hub_node'] = Variable<String>(hubNode);
    map['name'] = Variable<String>(name);
    map['minutes'] = Variable<int>(minutes);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  LaundryProgramsCompanion toCompanion(bool nullToAbsent) {
    return LaundryProgramsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubRev: Value(hubRev),
      hubDirty: Value(hubDirty),
      hubNode: Value(hubNode),
      name: Value(name),
      minutes: Value(minutes),
      sortOrder: Value(sortOrder),
    );
  }

  factory LaundryProgram.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LaundryProgram(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubDirty: serializer.fromJson<bool>(json['hubDirty']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      name: serializer.fromJson<String>(json['name']),
      minutes: serializer.fromJson<int>(json['minutes']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubDirty': serializer.toJson<bool>(hubDirty),
      'hubNode': serializer.toJson<String>(hubNode),
      'name': serializer.toJson<String>(name),
      'minutes': serializer.toJson<int>(minutes),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  LaundryProgram copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubRev,
    bool? hubDirty,
    String? hubNode,
    String? name,
    int? minutes,
    int? sortOrder,
  }) => LaundryProgram(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubRev: hubRev ?? this.hubRev,
    hubDirty: hubDirty ?? this.hubDirty,
    hubNode: hubNode ?? this.hubNode,
    name: name ?? this.name,
    minutes: minutes ?? this.minutes,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  LaundryProgram copyWithCompanion(LaundryProgramsCompanion data) {
    return LaundryProgram(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubDirty: data.hubDirty.present ? data.hubDirty.value : this.hubDirty,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      name: data.name.present ? data.name.value : this.name,
      minutes: data.minutes.present ? data.minutes.value : this.minutes,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LaundryProgram(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('minutes: $minutes, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubRev,
    hubDirty,
    hubNode,
    name,
    minutes,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LaundryProgram &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubRev == this.hubRev &&
          other.hubDirty == this.hubDirty &&
          other.hubNode == this.hubNode &&
          other.name == this.name &&
          other.minutes == this.minutes &&
          other.sortOrder == this.sortOrder);
}

class LaundryProgramsCompanion extends UpdateCompanion<LaundryProgram> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubRev;
  final Value<bool> hubDirty;
  final Value<String> hubNode;
  final Value<String> name;
  final Value<int> minutes;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const LaundryProgramsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.minutes = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LaundryProgramsCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubDirty = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String name,
    required int minutes,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       name = Value(name),
       minutes = Value(minutes);
  static Insertable<LaundryProgram> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubRev,
    Expression<bool>? hubDirty,
    Expression<String>? hubNode,
    Expression<String>? name,
    Expression<int>? minutes,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubDirty != null) 'hub_dirty': hubDirty,
      if (hubNode != null) 'hub_node': hubNode,
      if (name != null) 'name': name,
      if (minutes != null) 'minutes': minutes,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LaundryProgramsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubRev,
    Value<bool>? hubDirty,
    Value<String>? hubNode,
    Value<String>? name,
    Value<int>? minutes,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return LaundryProgramsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubRev: hubRev ?? this.hubRev,
      hubDirty: hubDirty ?? this.hubDirty,
      hubNode: hubNode ?? this.hubNode,
      name: name ?? this.name,
      minutes: minutes ?? this.minutes,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubDirty.present) {
      map['hub_dirty'] = Variable<bool>(hubDirty.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (minutes.present) {
      map['minutes'] = Variable<int>(minutes.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LaundryProgramsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubDirty: $hubDirty, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('minutes: $minutes, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalSettingsTable extends LocalSettings
    with TableInfo<$LocalSettingsTable, LocalSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  LocalSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $LocalSettingsTable createAlias(String alias) {
    return $LocalSettingsTable(attachedDatabase, alias);
  }
}

class LocalSetting extends DataClass implements Insertable<LocalSetting> {
  final String key;
  final String value;
  const LocalSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  LocalSettingsCompanion toCompanion(bool nullToAbsent) {
    return LocalSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory LocalSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  LocalSetting copyWith({String? key, String? value}) =>
      LocalSetting(key: key ?? this.key, value: value ?? this.value);
  LocalSetting copyWithCompanion(LocalSettingsCompanion data) {
    return LocalSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class LocalSettingsCompanion extends UpdateCompanion<LocalSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const LocalSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<LocalSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return LocalSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HubStateTable extends HubState
    with TableInfo<$HubStateTable, HubStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HubStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _spaceIdMeta = const VerificationMeta(
    'spaceId',
  );
  @override
  late final GeneratedColumn<String> spaceId = GeneratedColumn<String>(
    'space_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cursorMeta = const VerificationMeta('cursor');
  @override
  late final GeneratedColumn<int> cursor = GeneratedColumn<int>(
    'cursor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [spaceId, cursor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hub_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<HubStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('space_id')) {
      context.handle(
        _spaceIdMeta,
        spaceId.isAcceptableOrUnknown(data['space_id']!, _spaceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_spaceIdMeta);
    }
    if (data.containsKey('cursor')) {
      context.handle(
        _cursorMeta,
        cursor.isAcceptableOrUnknown(data['cursor']!, _cursorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {spaceId};
  @override
  HubStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HubStateData(
      spaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}space_id'],
      )!,
      cursor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cursor'],
      )!,
    );
  }

  @override
  $HubStateTable createAlias(String alias) {
    return $HubStateTable(attachedDatabase, alias);
  }
}

class HubStateData extends DataClass implements Insertable<HubStateData> {
  final String spaceId;
  final int cursor;
  const HubStateData({required this.spaceId, required this.cursor});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['space_id'] = Variable<String>(spaceId);
    map['cursor'] = Variable<int>(cursor);
    return map;
  }

  HubStateCompanion toCompanion(bool nullToAbsent) {
    return HubStateCompanion(spaceId: Value(spaceId), cursor: Value(cursor));
  }

  factory HubStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HubStateData(
      spaceId: serializer.fromJson<String>(json['spaceId']),
      cursor: serializer.fromJson<int>(json['cursor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'spaceId': serializer.toJson<String>(spaceId),
      'cursor': serializer.toJson<int>(cursor),
    };
  }

  HubStateData copyWith({String? spaceId, int? cursor}) => HubStateData(
    spaceId: spaceId ?? this.spaceId,
    cursor: cursor ?? this.cursor,
  );
  HubStateData copyWithCompanion(HubStateCompanion data) {
    return HubStateData(
      spaceId: data.spaceId.present ? data.spaceId.value : this.spaceId,
      cursor: data.cursor.present ? data.cursor.value : this.cursor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HubStateData(')
          ..write('spaceId: $spaceId, ')
          ..write('cursor: $cursor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(spaceId, cursor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HubStateData &&
          other.spaceId == this.spaceId &&
          other.cursor == this.cursor);
}

class HubStateCompanion extends UpdateCompanion<HubStateData> {
  final Value<String> spaceId;
  final Value<int> cursor;
  final Value<int> rowid;
  const HubStateCompanion({
    this.spaceId = const Value.absent(),
    this.cursor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HubStateCompanion.insert({
    required String spaceId,
    this.cursor = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : spaceId = Value(spaceId);
  static Insertable<HubStateData> custom({
    Expression<String>? spaceId,
    Expression<int>? cursor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (spaceId != null) 'space_id': spaceId,
      if (cursor != null) 'cursor': cursor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HubStateCompanion copyWith({
    Value<String>? spaceId,
    Value<int>? cursor,
    Value<int>? rowid,
  }) {
    return HubStateCompanion(
      spaceId: spaceId ?? this.spaceId,
      cursor: cursor ?? this.cursor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (spaceId.present) {
      map['space_id'] = Variable<String>(spaceId.value);
    }
    if (cursor.present) {
      map['cursor'] = Variable<int>(cursor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HubStateCompanion(')
          ..write('spaceId: $spaceId, ')
          ..write('cursor: $cursor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PeersTable extends Peers with TableInfo<$PeersTable, Peer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastAddressMeta = const VerificationMeta(
    'lastAddress',
  );
  @override
  late final GeneratedColumn<String> lastAddress = GeneratedColumn<String>(
    'last_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncAtMeta = const VerificationMeta(
    'lastSyncAt',
  );
  @override
  late final GeneratedColumn<int> lastSyncAt = GeneratedColumn<int>(
    'last_sync_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _theirSeqMeta = const VerificationMeta(
    'theirSeq',
  );
  @override
  late final GeneratedColumn<int> theirSeq = GeneratedColumn<int>(
    'their_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ourSeqAckedMeta = const VerificationMeta(
    'ourSeqAcked',
  );
  @override
  late final GeneratedColumn<int> ourSeqAcked = GeneratedColumn<int>(
    'our_seq_acked',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    deviceId,
    name,
    lastAddress,
    lastSyncAt,
    theirSeq,
    ourSeqAcked,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'peers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Peer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('last_address')) {
      context.handle(
        _lastAddressMeta,
        lastAddress.isAcceptableOrUnknown(
          data['last_address']!,
          _lastAddressMeta,
        ),
      );
    }
    if (data.containsKey('last_sync_at')) {
      context.handle(
        _lastSyncAtMeta,
        lastSyncAt.isAcceptableOrUnknown(
          data['last_sync_at']!,
          _lastSyncAtMeta,
        ),
      );
    }
    if (data.containsKey('their_seq')) {
      context.handle(
        _theirSeqMeta,
        theirSeq.isAcceptableOrUnknown(data['their_seq']!, _theirSeqMeta),
      );
    }
    if (data.containsKey('our_seq_acked')) {
      context.handle(
        _ourSeqAckedMeta,
        ourSeqAcked.isAcceptableOrUnknown(
          data['our_seq_acked']!,
          _ourSeqAckedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId};
  @override
  Peer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Peer(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      lastAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_address'],
      ),
      lastSyncAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_sync_at'],
      ),
      theirSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}their_seq'],
      )!,
      ourSeqAcked: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}our_seq_acked'],
      )!,
    );
  }

  @override
  $PeersTable createAlias(String alias) {
    return $PeersTable(attachedDatabase, alias);
  }
}

class Peer extends DataClass implements Insertable<Peer> {
  final String deviceId;
  final String name;
  final String? lastAddress;
  final int? lastSyncAt;

  /// Höchste seq des Partners, die wir schon haben.
  final int theirSeq;

  /// Höchste eigene seq, die der Partner bestätigt hat.
  final int ourSeqAcked;
  const Peer({
    required this.deviceId,
    required this.name,
    this.lastAddress,
    this.lastSyncAt,
    required this.theirSeq,
    required this.ourSeqAcked,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || lastAddress != null) {
      map['last_address'] = Variable<String>(lastAddress);
    }
    if (!nullToAbsent || lastSyncAt != null) {
      map['last_sync_at'] = Variable<int>(lastSyncAt);
    }
    map['their_seq'] = Variable<int>(theirSeq);
    map['our_seq_acked'] = Variable<int>(ourSeqAcked);
    return map;
  }

  PeersCompanion toCompanion(bool nullToAbsent) {
    return PeersCompanion(
      deviceId: Value(deviceId),
      name: Value(name),
      lastAddress: lastAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAddress),
      lastSyncAt: lastSyncAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncAt),
      theirSeq: Value(theirSeq),
      ourSeqAcked: Value(ourSeqAcked),
    );
  }

  factory Peer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Peer(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      name: serializer.fromJson<String>(json['name']),
      lastAddress: serializer.fromJson<String?>(json['lastAddress']),
      lastSyncAt: serializer.fromJson<int?>(json['lastSyncAt']),
      theirSeq: serializer.fromJson<int>(json['theirSeq']),
      ourSeqAcked: serializer.fromJson<int>(json['ourSeqAcked']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'name': serializer.toJson<String>(name),
      'lastAddress': serializer.toJson<String?>(lastAddress),
      'lastSyncAt': serializer.toJson<int?>(lastSyncAt),
      'theirSeq': serializer.toJson<int>(theirSeq),
      'ourSeqAcked': serializer.toJson<int>(ourSeqAcked),
    };
  }

  Peer copyWith({
    String? deviceId,
    String? name,
    Value<String?> lastAddress = const Value.absent(),
    Value<int?> lastSyncAt = const Value.absent(),
    int? theirSeq,
    int? ourSeqAcked,
  }) => Peer(
    deviceId: deviceId ?? this.deviceId,
    name: name ?? this.name,
    lastAddress: lastAddress.present ? lastAddress.value : this.lastAddress,
    lastSyncAt: lastSyncAt.present ? lastSyncAt.value : this.lastSyncAt,
    theirSeq: theirSeq ?? this.theirSeq,
    ourSeqAcked: ourSeqAcked ?? this.ourSeqAcked,
  );
  Peer copyWithCompanion(PeersCompanion data) {
    return Peer(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      name: data.name.present ? data.name.value : this.name,
      lastAddress: data.lastAddress.present
          ? data.lastAddress.value
          : this.lastAddress,
      lastSyncAt: data.lastSyncAt.present
          ? data.lastSyncAt.value
          : this.lastSyncAt,
      theirSeq: data.theirSeq.present ? data.theirSeq.value : this.theirSeq,
      ourSeqAcked: data.ourSeqAcked.present
          ? data.ourSeqAcked.value
          : this.ourSeqAcked,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Peer(')
          ..write('deviceId: $deviceId, ')
          ..write('name: $name, ')
          ..write('lastAddress: $lastAddress, ')
          ..write('lastSyncAt: $lastSyncAt, ')
          ..write('theirSeq: $theirSeq, ')
          ..write('ourSeqAcked: $ourSeqAcked')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    deviceId,
    name,
    lastAddress,
    lastSyncAt,
    theirSeq,
    ourSeqAcked,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Peer &&
          other.deviceId == this.deviceId &&
          other.name == this.name &&
          other.lastAddress == this.lastAddress &&
          other.lastSyncAt == this.lastSyncAt &&
          other.theirSeq == this.theirSeq &&
          other.ourSeqAcked == this.ourSeqAcked);
}

class PeersCompanion extends UpdateCompanion<Peer> {
  final Value<String> deviceId;
  final Value<String> name;
  final Value<String?> lastAddress;
  final Value<int?> lastSyncAt;
  final Value<int> theirSeq;
  final Value<int> ourSeqAcked;
  final Value<int> rowid;
  const PeersCompanion({
    this.deviceId = const Value.absent(),
    this.name = const Value.absent(),
    this.lastAddress = const Value.absent(),
    this.lastSyncAt = const Value.absent(),
    this.theirSeq = const Value.absent(),
    this.ourSeqAcked = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PeersCompanion.insert({
    required String deviceId,
    required String name,
    this.lastAddress = const Value.absent(),
    this.lastSyncAt = const Value.absent(),
    this.theirSeq = const Value.absent(),
    this.ourSeqAcked = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       name = Value(name);
  static Insertable<Peer> custom({
    Expression<String>? deviceId,
    Expression<String>? name,
    Expression<String>? lastAddress,
    Expression<int>? lastSyncAt,
    Expression<int>? theirSeq,
    Expression<int>? ourSeqAcked,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (name != null) 'name': name,
      if (lastAddress != null) 'last_address': lastAddress,
      if (lastSyncAt != null) 'last_sync_at': lastSyncAt,
      if (theirSeq != null) 'their_seq': theirSeq,
      if (ourSeqAcked != null) 'our_seq_acked': ourSeqAcked,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PeersCompanion copyWith({
    Value<String>? deviceId,
    Value<String>? name,
    Value<String?>? lastAddress,
    Value<int?>? lastSyncAt,
    Value<int>? theirSeq,
    Value<int>? ourSeqAcked,
    Value<int>? rowid,
  }) {
    return PeersCompanion(
      deviceId: deviceId ?? this.deviceId,
      name: name ?? this.name,
      lastAddress: lastAddress ?? this.lastAddress,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
      theirSeq: theirSeq ?? this.theirSeq,
      ourSeqAcked: ourSeqAcked ?? this.ourSeqAcked,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (lastAddress.present) {
      map['last_address'] = Variable<String>(lastAddress.value);
    }
    if (lastSyncAt.present) {
      map['last_sync_at'] = Variable<int>(lastSyncAt.value);
    }
    if (theirSeq.present) {
      map['their_seq'] = Variable<int>(theirSeq.value);
    }
    if (ourSeqAcked.present) {
      map['our_seq_acked'] = Variable<int>(ourSeqAcked.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeersCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('name: $name, ')
          ..write('lastAddress: $lastAddress, ')
          ..write('lastSyncAt: $lastSyncAt, ')
          ..write('theirSeq: $theirSeq, ')
          ..write('ourSeqAcked: $ourSeqAcked, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $MembersTable members = $MembersTable(this);
  late final $AreasTable areas = $AreasTable(this);
  late final $ChoresTable chores = $ChoresTable(this);
  late final $ChoreCompletionsTable choreCompletions = $ChoreCompletionsTable(
    this,
  );
  late final $WastePickupsTable wastePickups = $WastePickupsTable(this);
  late final $LaundryLoadsTable laundryLoads = $LaundryLoadsTable(this);
  late final $LaundryProgramsTable laundryPrograms = $LaundryProgramsTable(
    this,
  );
  late final $LocalSettingsTable localSettings = $LocalSettingsTable(this);
  late final $HubStateTable hubState = $HubStateTable(this);
  late final $PeersTable peers = $PeersTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profiles,
    members,
    areas,
    chores,
    choreCompletions,
    wastePickups,
    laundryLoads,
    laundryPrograms,
    localSettings,
    hubState,
    peers,
  ];
}

typedef $$ProfilesTableCreateCompanionBuilder = ProfilesCompanion Function({
  required String id,
  required int updatedAt,
  required int seq,
  Value<bool> deleted,
  Value<int> hubRev,
  Value<bool> hubDirty,
  Value<String> hubNode,
  required String name,
  Value<String> short,
  required int color,
  Value<String> kind,
  Value<int?> birthYear,
  Value<String?> userId,
  Value<String> extra,
  Value<int> rowid,
});
typedef $$ProfilesTableUpdateCompanionBuilder = ProfilesCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int> seq,
  Value<bool> deleted,
  Value<int> hubRev,
  Value<bool> hubDirty,
  Value<String> hubNode,
  Value<String> name,
  Value<String> short,
  Value<int> color,
  Value<String> kind,
  Value<int?> birthYear,
  Value<String?> userId,
  Value<String> extra,
  Value<int> rowid,
});

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get short => $composableBuilder(
    column: $table.short,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extra => $composableBuilder(
    column: $table.extra,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get short => $composableBuilder(
    column: $table.short,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extra => $composableBuilder(
    column: $table.extra,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<bool> get hubDirty =>
      $composableBuilder(column: $table.hubDirty, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get short =>
      $composableBuilder(column: $table.short, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get birthYear =>
      $composableBuilder(column: $table.birthYear, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get extra =>
      $composableBuilder(column: $table.extra, builder: (column) => column);
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          Profile,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
          Profile,
          PrefetchHooks Function()
        > {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> short = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int?> birthYear = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String> extra = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                name: name,
                short: short,
                color: color,
                kind: kind,
                birthYear: birthYear,
                userId: userId,
                extra: extra,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String name,
                Value<String> short = const Value.absent(),
                required int color,
                Value<String> kind = const Value.absent(),
                Value<int?> birthYear = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String> extra = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                name: name,
                short: short,
                color: color,
                kind: kind,
                birthYear: birthYear,
                userId: userId,
                extra: extra,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilesTable, Profile>(table),
                  BaseReferences<_$AppDatabase, $ProfilesTable, Profile>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      Profile,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
      Profile,
      PrefetchHooks Function()
    >;
typedef $$MembersTableCreateCompanionBuilder = MembersCompanion Function({
  required String id,
  required int updatedAt,
  required int seq,
  Value<bool> deleted,
  Value<int> hubRev,
  Value<bool> hubDirty,
  Value<String> hubNode,
  Value<bool> paused,
  Value<int> sortOrder,
  Value<bool> active,
  Value<int> rowid,
});
typedef $$MembersTableUpdateCompanionBuilder = MembersCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int> seq,
  Value<bool> deleted,
  Value<int> hubRev,
  Value<bool> hubDirty,
  Value<String> hubNode,
  Value<bool> paused,
  Value<int> sortOrder,
  Value<bool> active,
  Value<int> rowid,
});

class $$MembersTableFilterComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get paused => $composableBuilder(
    column: $table.paused,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MembersTableOrderingComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get paused => $composableBuilder(
    column: $table.paused,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MembersTableAnnotationComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<bool> get hubDirty =>
      $composableBuilder(column: $table.hubDirty, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<bool> get paused =>
      $composableBuilder(column: $table.paused, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);
}

class $$MembersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MembersTable,
          MemberPref,
          $$MembersTableFilterComposer,
          $$MembersTableOrderingComposer,
          $$MembersTableAnnotationComposer,
          $$MembersTableCreateCompanionBuilder,
          $$MembersTableUpdateCompanionBuilder,
          (
            MemberPref,
            BaseReferences<_$AppDatabase, $MembersTable, MemberPref>,
          ),
          MemberPref,
          PrefetchHooks Function()
        > {
  $$MembersTableTableManager(_$AppDatabase db, $MembersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<bool> paused = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MembersCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                paused: paused,
                sortOrder: sortOrder,
                active: active,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<bool> paused = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MembersCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                paused: paused,
                sortOrder: sortOrder,
                active: active,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MembersTable, MemberPref>(table),
                  BaseReferences<_$AppDatabase, $MembersTable, MemberPref>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MembersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MembersTable,
      MemberPref,
      $$MembersTableFilterComposer,
      $$MembersTableOrderingComposer,
      $$MembersTableAnnotationComposer,
      $$MembersTableCreateCompanionBuilder,
      $$MembersTableUpdateCompanionBuilder,
      (MemberPref, BaseReferences<_$AppDatabase, $MembersTable, MemberPref>),
      MemberPref,
      PrefetchHooks Function()
    >;
typedef $$AreasTableCreateCompanionBuilder = AreasCompanion Function({
  required String id,
  required int updatedAt,
  required int seq,
  Value<bool> deleted,
  Value<int> hubRev,
  Value<bool> hubDirty,
  Value<String> hubNode,
  Value<String?> name,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$AreasTableUpdateCompanionBuilder = AreasCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int> seq,
  Value<bool> deleted,
  Value<int> hubRev,
  Value<bool> hubDirty,
  Value<String> hubNode,
  Value<String?> name,
  Value<int> sortOrder,
  Value<int> rowid,
});

class $$AreasTableFilterComposer extends Composer<_$AppDatabase, $AreasTable> {
  $$AreasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AreasTableOrderingComposer
    extends Composer<_$AppDatabase, $AreasTable> {
  $$AreasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AreasTableAnnotationComposer
    extends Composer<_$AppDatabase, $AreasTable> {
  $$AreasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<bool> get hubDirty =>
      $composableBuilder(column: $table.hubDirty, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$AreasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AreasTable,
          Area,
          $$AreasTableFilterComposer,
          $$AreasTableOrderingComposer,
          $$AreasTableAnnotationComposer,
          $$AreasTableCreateCompanionBuilder,
          $$AreasTableUpdateCompanionBuilder,
          (Area, BaseReferences<_$AppDatabase, $AreasTable, Area>),
          Area,
          PrefetchHooks Function()
        > {
  $$AreasTableTableManager(_$AppDatabase db, $AreasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AreasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AreasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AreasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AreasCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AreasCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AreasTable, Area>(table),
                  BaseReferences<_$AppDatabase, $AreasTable, Area>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AreasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AreasTable,
      Area,
      $$AreasTableFilterComposer,
      $$AreasTableOrderingComposer,
      $$AreasTableAnnotationComposer,
      $$AreasTableCreateCompanionBuilder,
      $$AreasTableUpdateCompanionBuilder,
      (Area, BaseReferences<_$AppDatabase, $AreasTable, Area>),
      Area,
      PrefetchHooks Function()
    >;
typedef $$ChoresTableCreateCompanionBuilder = ChoresCompanion Function({
  required String id,
  required int updatedAt,
  required int seq,
  Value<bool> deleted,
  Value<int> hubRev,
  Value<bool> hubDirty,
  Value<String> hubNode,
  required String name,
  required String areaId,
  Value<int> effortMinutes,
  Value<int> recurrence,
  Value<int> intervalDays,
  Value<int> weekdays,
  Value<int?> dueDate,
  Value<int> assignment,
  Value<String?> assigneeId,
  Value<int?> lastDoneAt,
  Value<String?> lastDoneBy,
  Value<int?> snoozedUntil,
  Value<bool> remind,
  required int createdAt,
  Value<int> rowid,
});
typedef $$ChoresTableUpdateCompanionBuilder = ChoresCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int> seq,
  Value<bool> deleted,
  Value<int> hubRev,
  Value<bool> hubDirty,
  Value<String> hubNode,
  Value<String> name,
  Value<String> areaId,
  Value<int> effortMinutes,
  Value<int> recurrence,
  Value<int> intervalDays,
  Value<int> weekdays,
  Value<int?> dueDate,
  Value<int> assignment,
  Value<String?> assigneeId,
  Value<int?> lastDoneAt,
  Value<String?> lastDoneBy,
  Value<int?> snoozedUntil,
  Value<bool> remind,
  Value<int> createdAt,
  Value<int> rowid,
});

class $$ChoresTableFilterComposer
    extends Composer<_$AppDatabase, $ChoresTable> {
  $$ChoresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effortMinutes => $composableBuilder(
    column: $table.effortMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get assignment => $composableBuilder(
    column: $table.assignment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assigneeId => $composableBuilder(
    column: $table.assigneeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastDoneAt => $composableBuilder(
    column: $table.lastDoneAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastDoneBy => $composableBuilder(
    column: $table.lastDoneBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remind => $composableBuilder(
    column: $table.remind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChoresTableOrderingComposer
    extends Composer<_$AppDatabase, $ChoresTable> {
  $$ChoresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effortMinutes => $composableBuilder(
    column: $table.effortMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get assignment => $composableBuilder(
    column: $table.assignment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assigneeId => $composableBuilder(
    column: $table.assigneeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastDoneAt => $composableBuilder(
    column: $table.lastDoneAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastDoneBy => $composableBuilder(
    column: $table.lastDoneBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remind => $composableBuilder(
    column: $table.remind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChoresTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChoresTable> {
  $$ChoresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<bool> get hubDirty =>
      $composableBuilder(column: $table.hubDirty, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get areaId =>
      $composableBuilder(column: $table.areaId, builder: (column) => column);

  GeneratedColumn<int> get effortMinutes => $composableBuilder(
    column: $table.effortMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weekdays =>
      $composableBuilder(column: $table.weekdays, builder: (column) => column);

  GeneratedColumn<int> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<int> get assignment => $composableBuilder(
    column: $table.assignment,
    builder: (column) => column,
  );

  GeneratedColumn<String> get assigneeId => $composableBuilder(
    column: $table.assigneeId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastDoneAt => $composableBuilder(
    column: $table.lastDoneAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastDoneBy => $composableBuilder(
    column: $table.lastDoneBy,
    builder: (column) => column,
  );

  GeneratedColumn<int> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remind =>
      $composableBuilder(column: $table.remind, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ChoresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChoresTable,
          Chore,
          $$ChoresTableFilterComposer,
          $$ChoresTableOrderingComposer,
          $$ChoresTableAnnotationComposer,
          $$ChoresTableCreateCompanionBuilder,
          $$ChoresTableUpdateCompanionBuilder,
          (Chore, BaseReferences<_$AppDatabase, $ChoresTable, Chore>),
          Chore,
          PrefetchHooks Function()
        > {
  $$ChoresTableTableManager(_$AppDatabase db, $ChoresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChoresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChoresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChoresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> areaId = const Value.absent(),
                Value<int> effortMinutes = const Value.absent(),
                Value<int> recurrence = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<int> weekdays = const Value.absent(),
                Value<int?> dueDate = const Value.absent(),
                Value<int> assignment = const Value.absent(),
                Value<String?> assigneeId = const Value.absent(),
                Value<int?> lastDoneAt = const Value.absent(),
                Value<String?> lastDoneBy = const Value.absent(),
                Value<int?> snoozedUntil = const Value.absent(),
                Value<bool> remind = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChoresCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                name: name,
                areaId: areaId,
                effortMinutes: effortMinutes,
                recurrence: recurrence,
                intervalDays: intervalDays,
                weekdays: weekdays,
                dueDate: dueDate,
                assignment: assignment,
                assigneeId: assigneeId,
                lastDoneAt: lastDoneAt,
                lastDoneBy: lastDoneBy,
                snoozedUntil: snoozedUntil,
                remind: remind,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String name,
                required String areaId,
                Value<int> effortMinutes = const Value.absent(),
                Value<int> recurrence = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<int> weekdays = const Value.absent(),
                Value<int?> dueDate = const Value.absent(),
                Value<int> assignment = const Value.absent(),
                Value<String?> assigneeId = const Value.absent(),
                Value<int?> lastDoneAt = const Value.absent(),
                Value<String?> lastDoneBy = const Value.absent(),
                Value<int?> snoozedUntil = const Value.absent(),
                Value<bool> remind = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ChoresCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                name: name,
                areaId: areaId,
                effortMinutes: effortMinutes,
                recurrence: recurrence,
                intervalDays: intervalDays,
                weekdays: weekdays,
                dueDate: dueDate,
                assignment: assignment,
                assigneeId: assigneeId,
                lastDoneAt: lastDoneAt,
                lastDoneBy: lastDoneBy,
                snoozedUntil: snoozedUntil,
                remind: remind,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChoresTable, Chore>(table),
                  BaseReferences<_$AppDatabase, $ChoresTable, Chore>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChoresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChoresTable,
      Chore,
      $$ChoresTableFilterComposer,
      $$ChoresTableOrderingComposer,
      $$ChoresTableAnnotationComposer,
      $$ChoresTableCreateCompanionBuilder,
      $$ChoresTableUpdateCompanionBuilder,
      (Chore, BaseReferences<_$AppDatabase, $ChoresTable, Chore>),
      Chore,
      PrefetchHooks Function()
    >;
typedef $$ChoreCompletionsTableCreateCompanionBuilder =
    ChoreCompletionsCompanion Function({
      required String id,
      required int updatedAt,
      required int seq,
      Value<bool> deleted,
      Value<int> hubRev,
      Value<bool> hubDirty,
      Value<String> hubNode,
      required String choreId,
      Value<String?> memberId,
      required int doneAt,
      Value<int> effortMinutes,
      Value<int> rowid,
    });
typedef $$ChoreCompletionsTableUpdateCompanionBuilder =
    ChoreCompletionsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int> seq,
      Value<bool> deleted,
      Value<int> hubRev,
      Value<bool> hubDirty,
      Value<String> hubNode,
      Value<String> choreId,
      Value<String?> memberId,
      Value<int> doneAt,
      Value<int> effortMinutes,
      Value<int> rowid,
    });

class $$ChoreCompletionsTableFilterComposer
    extends Composer<_$AppDatabase, $ChoreCompletionsTable> {
  $$ChoreCompletionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get choreId => $composableBuilder(
    column: $table.choreId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effortMinutes => $composableBuilder(
    column: $table.effortMinutes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChoreCompletionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChoreCompletionsTable> {
  $$ChoreCompletionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get choreId => $composableBuilder(
    column: $table.choreId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effortMinutes => $composableBuilder(
    column: $table.effortMinutes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChoreCompletionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChoreCompletionsTable> {
  $$ChoreCompletionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<bool> get hubDirty =>
      $composableBuilder(column: $table.hubDirty, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get choreId =>
      $composableBuilder(column: $table.choreId, builder: (column) => column);

  GeneratedColumn<String> get memberId =>
      $composableBuilder(column: $table.memberId, builder: (column) => column);

  GeneratedColumn<int> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);

  GeneratedColumn<int> get effortMinutes => $composableBuilder(
    column: $table.effortMinutes,
    builder: (column) => column,
  );
}

class $$ChoreCompletionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChoreCompletionsTable,
          ChoreCompletion,
          $$ChoreCompletionsTableFilterComposer,
          $$ChoreCompletionsTableOrderingComposer,
          $$ChoreCompletionsTableAnnotationComposer,
          $$ChoreCompletionsTableCreateCompanionBuilder,
          $$ChoreCompletionsTableUpdateCompanionBuilder,
          (
            ChoreCompletion,
            BaseReferences<
              _$AppDatabase,
              $ChoreCompletionsTable,
              ChoreCompletion
            >,
          ),
          ChoreCompletion,
          PrefetchHooks Function()
        > {
  $$ChoreCompletionsTableTableManager(
    _$AppDatabase db,
    $ChoreCompletionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChoreCompletionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChoreCompletionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChoreCompletionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> choreId = const Value.absent(),
                Value<String?> memberId = const Value.absent(),
                Value<int> doneAt = const Value.absent(),
                Value<int> effortMinutes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChoreCompletionsCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                choreId: choreId,
                memberId: memberId,
                doneAt: doneAt,
                effortMinutes: effortMinutes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String choreId,
                Value<String?> memberId = const Value.absent(),
                required int doneAt,
                Value<int> effortMinutes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChoreCompletionsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                choreId: choreId,
                memberId: memberId,
                doneAt: doneAt,
                effortMinutes: effortMinutes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChoreCompletionsTable, ChoreCompletion>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ChoreCompletionsTable,
                    ChoreCompletion
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChoreCompletionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChoreCompletionsTable,
      ChoreCompletion,
      $$ChoreCompletionsTableFilterComposer,
      $$ChoreCompletionsTableOrderingComposer,
      $$ChoreCompletionsTableAnnotationComposer,
      $$ChoreCompletionsTableCreateCompanionBuilder,
      $$ChoreCompletionsTableUpdateCompanionBuilder,
      (
        ChoreCompletion,
        BaseReferences<_$AppDatabase, $ChoreCompletionsTable, ChoreCompletion>,
      ),
      ChoreCompletion,
      PrefetchHooks Function()
    >;
typedef $$WastePickupsTableCreateCompanionBuilder =
    WastePickupsCompanion Function({
      required String id,
      required int updatedAt,
      required int seq,
      Value<bool> deleted,
      Value<int> hubRev,
      Value<bool> hubDirty,
      Value<String> hubNode,
      required int type,
      required String day,
      Value<String?> assigneeId,
      Value<int> rowid,
    });
typedef $$WastePickupsTableUpdateCompanionBuilder =
    WastePickupsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int> seq,
      Value<bool> deleted,
      Value<int> hubRev,
      Value<bool> hubDirty,
      Value<String> hubNode,
      Value<int> type,
      Value<String> day,
      Value<String?> assigneeId,
      Value<int> rowid,
    });

class $$WastePickupsTableFilterComposer
    extends Composer<_$AppDatabase, $WastePickupsTable> {
  $$WastePickupsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assigneeId => $composableBuilder(
    column: $table.assigneeId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WastePickupsTableOrderingComposer
    extends Composer<_$AppDatabase, $WastePickupsTable> {
  $$WastePickupsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assigneeId => $composableBuilder(
    column: $table.assigneeId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WastePickupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WastePickupsTable> {
  $$WastePickupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<bool> get hubDirty =>
      $composableBuilder(column: $table.hubDirty, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<String> get assigneeId => $composableBuilder(
    column: $table.assigneeId,
    builder: (column) => column,
  );
}

class $$WastePickupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WastePickupsTable,
          WastePickup,
          $$WastePickupsTableFilterComposer,
          $$WastePickupsTableOrderingComposer,
          $$WastePickupsTableAnnotationComposer,
          $$WastePickupsTableCreateCompanionBuilder,
          $$WastePickupsTableUpdateCompanionBuilder,
          (
            WastePickup,
            BaseReferences<_$AppDatabase, $WastePickupsTable, WastePickup>,
          ),
          WastePickup,
          PrefetchHooks Function()
        > {
  $$WastePickupsTableTableManager(_$AppDatabase db, $WastePickupsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WastePickupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WastePickupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WastePickupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> type = const Value.absent(),
                Value<String> day = const Value.absent(),
                Value<String?> assigneeId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WastePickupsCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                type: type,
                day: day,
                assigneeId: assigneeId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required int type,
                required String day,
                Value<String?> assigneeId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WastePickupsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                type: type,
                day: day,
                assigneeId: assigneeId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WastePickupsTable, WastePickup>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $WastePickupsTable,
                    WastePickup
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WastePickupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WastePickupsTable,
      WastePickup,
      $$WastePickupsTableFilterComposer,
      $$WastePickupsTableOrderingComposer,
      $$WastePickupsTableAnnotationComposer,
      $$WastePickupsTableCreateCompanionBuilder,
      $$WastePickupsTableUpdateCompanionBuilder,
      (
        WastePickup,
        BaseReferences<_$AppDatabase, $WastePickupsTable, WastePickup>,
      ),
      WastePickup,
      PrefetchHooks Function()
    >;
typedef $$LaundryLoadsTableCreateCompanionBuilder =
    LaundryLoadsCompanion Function({
      required String id,
      required int updatedAt,
      required int seq,
      Value<bool> deleted,
      Value<int> hubRev,
      Value<bool> hubDirty,
      Value<String> hubNode,
      required String label,
      Value<int> stage,
      required int startedAt,
      required int endsAt,
      Value<String?> startedBy,
      Value<String?> assigneeId,
      Value<int?> doneAt,
      Value<String?> doneBy,
      Value<int> rowid,
    });
typedef $$LaundryLoadsTableUpdateCompanionBuilder =
    LaundryLoadsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int> seq,
      Value<bool> deleted,
      Value<int> hubRev,
      Value<bool> hubDirty,
      Value<String> hubNode,
      Value<String> label,
      Value<int> stage,
      Value<int> startedAt,
      Value<int> endsAt,
      Value<String?> startedBy,
      Value<String?> assigneeId,
      Value<int?> doneAt,
      Value<String?> doneBy,
      Value<int> rowid,
    });

class $$LaundryLoadsTableFilterComposer
    extends Composer<_$AppDatabase, $LaundryLoadsTable> {
  $$LaundryLoadsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startedBy => $composableBuilder(
    column: $table.startedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assigneeId => $composableBuilder(
    column: $table.assigneeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get doneBy => $composableBuilder(
    column: $table.doneBy,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LaundryLoadsTableOrderingComposer
    extends Composer<_$AppDatabase, $LaundryLoadsTable> {
  $$LaundryLoadsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startedBy => $composableBuilder(
    column: $table.startedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assigneeId => $composableBuilder(
    column: $table.assigneeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get doneBy => $composableBuilder(
    column: $table.doneBy,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LaundryLoadsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LaundryLoadsTable> {
  $$LaundryLoadsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<bool> get hubDirty =>
      $composableBuilder(column: $table.hubDirty, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumn<int> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get endsAt =>
      $composableBuilder(column: $table.endsAt, builder: (column) => column);

  GeneratedColumn<String> get startedBy =>
      $composableBuilder(column: $table.startedBy, builder: (column) => column);

  GeneratedColumn<String> get assigneeId => $composableBuilder(
    column: $table.assigneeId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);

  GeneratedColumn<String> get doneBy =>
      $composableBuilder(column: $table.doneBy, builder: (column) => column);
}

class $$LaundryLoadsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LaundryLoadsTable,
          LaundryLoad,
          $$LaundryLoadsTableFilterComposer,
          $$LaundryLoadsTableOrderingComposer,
          $$LaundryLoadsTableAnnotationComposer,
          $$LaundryLoadsTableCreateCompanionBuilder,
          $$LaundryLoadsTableUpdateCompanionBuilder,
          (
            LaundryLoad,
            BaseReferences<_$AppDatabase, $LaundryLoadsTable, LaundryLoad>,
          ),
          LaundryLoad,
          PrefetchHooks Function()
        > {
  $$LaundryLoadsTableTableManager(_$AppDatabase db, $LaundryLoadsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LaundryLoadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LaundryLoadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LaundryLoadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<int> stage = const Value.absent(),
                Value<int> startedAt = const Value.absent(),
                Value<int> endsAt = const Value.absent(),
                Value<String?> startedBy = const Value.absent(),
                Value<String?> assigneeId = const Value.absent(),
                Value<int?> doneAt = const Value.absent(),
                Value<String?> doneBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LaundryLoadsCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                label: label,
                stage: stage,
                startedAt: startedAt,
                endsAt: endsAt,
                startedBy: startedBy,
                assigneeId: assigneeId,
                doneAt: doneAt,
                doneBy: doneBy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String label,
                Value<int> stage = const Value.absent(),
                required int startedAt,
                required int endsAt,
                Value<String?> startedBy = const Value.absent(),
                Value<String?> assigneeId = const Value.absent(),
                Value<int?> doneAt = const Value.absent(),
                Value<String?> doneBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LaundryLoadsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                label: label,
                stage: stage,
                startedAt: startedAt,
                endsAt: endsAt,
                startedBy: startedBy,
                assigneeId: assigneeId,
                doneAt: doneAt,
                doneBy: doneBy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LaundryLoadsTable, LaundryLoad>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LaundryLoadsTable,
                    LaundryLoad
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LaundryLoadsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LaundryLoadsTable,
      LaundryLoad,
      $$LaundryLoadsTableFilterComposer,
      $$LaundryLoadsTableOrderingComposer,
      $$LaundryLoadsTableAnnotationComposer,
      $$LaundryLoadsTableCreateCompanionBuilder,
      $$LaundryLoadsTableUpdateCompanionBuilder,
      (
        LaundryLoad,
        BaseReferences<_$AppDatabase, $LaundryLoadsTable, LaundryLoad>,
      ),
      LaundryLoad,
      PrefetchHooks Function()
    >;
typedef $$LaundryProgramsTableCreateCompanionBuilder =
    LaundryProgramsCompanion Function({
      required String id,
      required int updatedAt,
      required int seq,
      Value<bool> deleted,
      Value<int> hubRev,
      Value<bool> hubDirty,
      Value<String> hubNode,
      required String name,
      required int minutes,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$LaundryProgramsTableUpdateCompanionBuilder =
    LaundryProgramsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int> seq,
      Value<bool> deleted,
      Value<int> hubRev,
      Value<bool> hubDirty,
      Value<String> hubNode,
      Value<String> name,
      Value<int> minutes,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$LaundryProgramsTableFilterComposer
    extends Composer<_$AppDatabase, $LaundryProgramsTable> {
  $$LaundryProgramsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LaundryProgramsTableOrderingComposer
    extends Composer<_$AppDatabase, $LaundryProgramsTable> {
  $$LaundryProgramsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hubDirty => $composableBuilder(
    column: $table.hubDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LaundryProgramsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LaundryProgramsTable> {
  $$LaundryProgramsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<bool> get hubDirty =>
      $composableBuilder(column: $table.hubDirty, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get minutes =>
      $composableBuilder(column: $table.minutes, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$LaundryProgramsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LaundryProgramsTable,
          LaundryProgram,
          $$LaundryProgramsTableFilterComposer,
          $$LaundryProgramsTableOrderingComposer,
          $$LaundryProgramsTableAnnotationComposer,
          $$LaundryProgramsTableCreateCompanionBuilder,
          $$LaundryProgramsTableUpdateCompanionBuilder,
          (
            LaundryProgram,
            BaseReferences<
              _$AppDatabase,
              $LaundryProgramsTable,
              LaundryProgram
            >,
          ),
          LaundryProgram,
          PrefetchHooks Function()
        > {
  $$LaundryProgramsTableTableManager(
    _$AppDatabase db,
    $LaundryProgramsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LaundryProgramsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LaundryProgramsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LaundryProgramsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> minutes = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LaundryProgramsCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                name: name,
                minutes: minutes,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<bool> hubDirty = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String name,
                required int minutes,
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LaundryProgramsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubRev: hubRev,
                hubDirty: hubDirty,
                hubNode: hubNode,
                name: name,
                minutes: minutes,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LaundryProgramsTable, LaundryProgram>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LaundryProgramsTable,
                    LaundryProgram
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LaundryProgramsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LaundryProgramsTable,
      LaundryProgram,
      $$LaundryProgramsTableFilterComposer,
      $$LaundryProgramsTableOrderingComposer,
      $$LaundryProgramsTableAnnotationComposer,
      $$LaundryProgramsTableCreateCompanionBuilder,
      $$LaundryProgramsTableUpdateCompanionBuilder,
      (
        LaundryProgram,
        BaseReferences<_$AppDatabase, $LaundryProgramsTable, LaundryProgram>,
      ),
      LaundryProgram,
      PrefetchHooks Function()
    >;
typedef $$LocalSettingsTableCreateCompanionBuilder =
    LocalSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$LocalSettingsTableUpdateCompanionBuilder =
    LocalSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$LocalSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$LocalSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalSettingsTable,
          LocalSetting,
          $$LocalSettingsTableFilterComposer,
          $$LocalSettingsTableOrderingComposer,
          $$LocalSettingsTableAnnotationComposer,
          $$LocalSettingsTableCreateCompanionBuilder,
          $$LocalSettingsTableUpdateCompanionBuilder,
          (
            LocalSetting,
            BaseReferences<_$AppDatabase, $LocalSettingsTable, LocalSetting>,
          ),
          LocalSetting,
          PrefetchHooks Function()
        > {
  $$LocalSettingsTableTableManager(_$AppDatabase db, $LocalSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => LocalSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => LocalSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalSettingsTable, LocalSetting>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalSettingsTable,
                    LocalSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalSettingsTable,
      LocalSetting,
      $$LocalSettingsTableFilterComposer,
      $$LocalSettingsTableOrderingComposer,
      $$LocalSettingsTableAnnotationComposer,
      $$LocalSettingsTableCreateCompanionBuilder,
      $$LocalSettingsTableUpdateCompanionBuilder,
      (
        LocalSetting,
        BaseReferences<_$AppDatabase, $LocalSettingsTable, LocalSetting>,
      ),
      LocalSetting,
      PrefetchHooks Function()
    >;
typedef $$HubStateTableCreateCompanionBuilder = HubStateCompanion Function({
  required String spaceId,
  Value<int> cursor,
  Value<int> rowid,
});
typedef $$HubStateTableUpdateCompanionBuilder = HubStateCompanion Function({
  Value<String> spaceId,
  Value<int> cursor,
  Value<int> rowid,
});

class $$HubStateTableFilterComposer
    extends Composer<_$AppDatabase, $HubStateTable> {
  $$HubStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get spaceId => $composableBuilder(
    column: $table.spaceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cursor => $composableBuilder(
    column: $table.cursor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HubStateTableOrderingComposer
    extends Composer<_$AppDatabase, $HubStateTable> {
  $$HubStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get spaceId => $composableBuilder(
    column: $table.spaceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cursor => $composableBuilder(
    column: $table.cursor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HubStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $HubStateTable> {
  $$HubStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get spaceId =>
      $composableBuilder(column: $table.spaceId, builder: (column) => column);

  GeneratedColumn<int> get cursor =>
      $composableBuilder(column: $table.cursor, builder: (column) => column);
}

class $$HubStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HubStateTable,
          HubStateData,
          $$HubStateTableFilterComposer,
          $$HubStateTableOrderingComposer,
          $$HubStateTableAnnotationComposer,
          $$HubStateTableCreateCompanionBuilder,
          $$HubStateTableUpdateCompanionBuilder,
          (
            HubStateData,
            BaseReferences<_$AppDatabase, $HubStateTable, HubStateData>,
          ),
          HubStateData,
          PrefetchHooks Function()
        > {
  $$HubStateTableTableManager(_$AppDatabase db, $HubStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HubStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HubStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HubStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> spaceId = const Value.absent(),
                Value<int> cursor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HubStateCompanion(
                spaceId: spaceId,
                cursor: cursor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String spaceId,
                Value<int> cursor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HubStateCompanion.insert(
                spaceId: spaceId,
                cursor: cursor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HubStateTable, HubStateData>(table),
                  BaseReferences<_$AppDatabase, $HubStateTable, HubStateData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HubStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HubStateTable,
      HubStateData,
      $$HubStateTableFilterComposer,
      $$HubStateTableOrderingComposer,
      $$HubStateTableAnnotationComposer,
      $$HubStateTableCreateCompanionBuilder,
      $$HubStateTableUpdateCompanionBuilder,
      (
        HubStateData,
        BaseReferences<_$AppDatabase, $HubStateTable, HubStateData>,
      ),
      HubStateData,
      PrefetchHooks Function()
    >;
typedef $$PeersTableCreateCompanionBuilder = PeersCompanion Function({
  required String deviceId,
  required String name,
  Value<String?> lastAddress,
  Value<int?> lastSyncAt,
  Value<int> theirSeq,
  Value<int> ourSeqAcked,
  Value<int> rowid,
});
typedef $$PeersTableUpdateCompanionBuilder = PeersCompanion Function({
  Value<String> deviceId,
  Value<String> name,
  Value<String?> lastAddress,
  Value<int?> lastSyncAt,
  Value<int> theirSeq,
  Value<int> ourSeqAcked,
  Value<int> rowid,
});

class $$PeersTableFilterComposer extends Composer<_$AppDatabase, $PeersTable> {
  $$PeersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastAddress => $composableBuilder(
    column: $table.lastAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get theirSeq => $composableBuilder(
    column: $table.theirSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ourSeqAcked => $composableBuilder(
    column: $table.ourSeqAcked,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PeersTableOrderingComposer
    extends Composer<_$AppDatabase, $PeersTable> {
  $$PeersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastAddress => $composableBuilder(
    column: $table.lastAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get theirSeq => $composableBuilder(
    column: $table.theirSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ourSeqAcked => $composableBuilder(
    column: $table.ourSeqAcked,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PeersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PeersTable> {
  $$PeersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get lastAddress => $composableBuilder(
    column: $table.lastAddress,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get theirSeq =>
      $composableBuilder(column: $table.theirSeq, builder: (column) => column);

  GeneratedColumn<int> get ourSeqAcked => $composableBuilder(
    column: $table.ourSeqAcked,
    builder: (column) => column,
  );
}

class $$PeersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PeersTable,
          Peer,
          $$PeersTableFilterComposer,
          $$PeersTableOrderingComposer,
          $$PeersTableAnnotationComposer,
          $$PeersTableCreateCompanionBuilder,
          $$PeersTableUpdateCompanionBuilder,
          (Peer, BaseReferences<_$AppDatabase, $PeersTable, Peer>),
          Peer,
          PrefetchHooks Function()
        > {
  $$PeersTableTableManager(_$AppDatabase db, $PeersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> deviceId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> lastAddress = const Value.absent(),
                Value<int?> lastSyncAt = const Value.absent(),
                Value<int> theirSeq = const Value.absent(),
                Value<int> ourSeqAcked = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PeersCompanion(
                deviceId: deviceId,
                name: name,
                lastAddress: lastAddress,
                lastSyncAt: lastSyncAt,
                theirSeq: theirSeq,
                ourSeqAcked: ourSeqAcked,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String deviceId,
                required String name,
                Value<String?> lastAddress = const Value.absent(),
                Value<int?> lastSyncAt = const Value.absent(),
                Value<int> theirSeq = const Value.absent(),
                Value<int> ourSeqAcked = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PeersCompanion.insert(
                deviceId: deviceId,
                name: name,
                lastAddress: lastAddress,
                lastSyncAt: lastSyncAt,
                theirSeq: theirSeq,
                ourSeqAcked: ourSeqAcked,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PeersTable, Peer>(table),
                  BaseReferences<_$AppDatabase, $PeersTable, Peer>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PeersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PeersTable,
      Peer,
      $$PeersTableFilterComposer,
      $$PeersTableOrderingComposer,
      $$PeersTableAnnotationComposer,
      $$PeersTableCreateCompanionBuilder,
      $$PeersTableUpdateCompanionBuilder,
      (Peer, BaseReferences<_$AppDatabase, $PeersTable, Peer>),
      Peer,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$MembersTableTableManager get members =>
      $$MembersTableTableManager(_db, _db.members);
  $$AreasTableTableManager get areas =>
      $$AreasTableTableManager(_db, _db.areas);
  $$ChoresTableTableManager get chores =>
      $$ChoresTableTableManager(_db, _db.chores);
  $$ChoreCompletionsTableTableManager get choreCompletions =>
      $$ChoreCompletionsTableTableManager(_db, _db.choreCompletions);
  $$WastePickupsTableTableManager get wastePickups =>
      $$WastePickupsTableTableManager(_db, _db.wastePickups);
  $$LaundryLoadsTableTableManager get laundryLoads =>
      $$LaundryLoadsTableTableManager(_db, _db.laundryLoads);
  $$LaundryProgramsTableTableManager get laundryPrograms =>
      $$LaundryProgramsTableTableManager(_db, _db.laundryPrograms);
  $$LocalSettingsTableTableManager get localSettings =>
      $$LocalSettingsTableTableManager(_db, _db.localSettings);
  $$HubStateTableTableManager get hubState =>
      $$HubStateTableTableManager(_db, _db.hubState);
  $$PeersTableTableManager get peers =>
      $$PeersTableTableManager(_db, _db.peers);
}
