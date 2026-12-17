// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class UserProfiles extends Table with TableInfo<UserProfiles, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  UserProfiles(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY CHECK (id = 1)',
  );
  static const VerificationMeta _nicknameMeta = const VerificationMeta(
    'nickname',
  );
  late final GeneratedColumn<String> nickname = GeneratedColumn<String>(
    'nickname',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _adultConfirmedMeta = const VerificationMeta(
    'adultConfirmed',
  );
  late final GeneratedColumn<int> adultConfirmed = GeneratedColumn<int>(
    'adult_confirmed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (adult_confirmed IN (0, 1))',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _experienceMeta = const VerificationMeta(
    'experience',
  );
  late final GeneratedColumn<String> experience = GeneratedColumn<String>(
    'experience',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'CHECK (experience IN (\'beginner\', \'intermediate\', \'advanced\'))',
  );
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  late final GeneratedColumn<String> goal = GeneratedColumn<String>(
    'goal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nickname,
    adultConfirmed,
    experience,
    goal,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nickname')) {
      context.handle(
        _nicknameMeta,
        nickname.isAcceptableOrUnknown(data['nickname']!, _nicknameMeta),
      );
    }
    if (data.containsKey('adult_confirmed')) {
      context.handle(
        _adultConfirmedMeta,
        adultConfirmed.isAcceptableOrUnknown(
          data['adult_confirmed']!,
          _adultConfirmedMeta,
        ),
      );
    }
    if (data.containsKey('experience')) {
      context.handle(
        _experienceMeta,
        experience.isAcceptableOrUnknown(data['experience']!, _experienceMeta),
      );
    }
    if (data.containsKey('goal')) {
      context.handle(
        _goalMeta,
        goal.isAcceptableOrUnknown(data['goal']!, _goalMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nickname: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nickname'],
      ),
      adultConfirmed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}adult_confirmed'],
      )!,
      experience: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}experience'],
      ),
      goal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  UserProfiles createAlias(String alias) {
    return UserProfiles(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final int id;
  final String? nickname;
  final int adultConfirmed;
  final String? experience;
  final String? goal;
  final int createdAt;
  final int updatedAt;
  const UserProfile({
    required this.id,
    this.nickname,
    required this.adultConfirmed,
    this.experience,
    this.goal,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || nickname != null) {
      map['nickname'] = Variable<String>(nickname);
    }
    map['adult_confirmed'] = Variable<int>(adultConfirmed);
    if (!nullToAbsent || experience != null) {
      map['experience'] = Variable<String>(experience);
    }
    if (!nullToAbsent || goal != null) {
      map['goal'] = Variable<String>(goal);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      nickname: nickname == null && nullToAbsent
          ? const Value.absent()
          : Value(nickname),
      adultConfirmed: Value(adultConfirmed),
      experience: experience == null && nullToAbsent
          ? const Value.absent()
          : Value(experience),
      goal: goal == null && nullToAbsent ? const Value.absent() : Value(goal),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<int>(json['id']),
      nickname: serializer.fromJson<String?>(json['nickname']),
      adultConfirmed: serializer.fromJson<int>(json['adult_confirmed']),
      experience: serializer.fromJson<String?>(json['experience']),
      goal: serializer.fromJson<String?>(json['goal']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nickname': serializer.toJson<String?>(nickname),
      'adult_confirmed': serializer.toJson<int>(adultConfirmed),
      'experience': serializer.toJson<String?>(experience),
      'goal': serializer.toJson<String?>(goal),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  UserProfile copyWith({
    int? id,
    Value<String?> nickname = const Value.absent(),
    int? adultConfirmed,
    Value<String?> experience = const Value.absent(),
    Value<String?> goal = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => UserProfile(
    id: id ?? this.id,
    nickname: nickname.present ? nickname.value : this.nickname,
    adultConfirmed: adultConfirmed ?? this.adultConfirmed,
    experience: experience.present ? experience.value : this.experience,
    goal: goal.present ? goal.value : this.goal,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      nickname: data.nickname.present ? data.nickname.value : this.nickname,
      adultConfirmed: data.adultConfirmed.present
          ? data.adultConfirmed.value
          : this.adultConfirmed,
      experience: data.experience.present
          ? data.experience.value
          : this.experience,
      goal: data.goal.present ? data.goal.value : this.goal,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('nickname: $nickname, ')
          ..write('adultConfirmed: $adultConfirmed, ')
          ..write('experience: $experience, ')
          ..write('goal: $goal, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nickname,
    adultConfirmed,
    experience,
    goal,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.nickname == this.nickname &&
          other.adultConfirmed == this.adultConfirmed &&
          other.experience == this.experience &&
          other.goal == this.goal &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<int> id;
  final Value<String?> nickname;
  final Value<int> adultConfirmed;
  final Value<String?> experience;
  final Value<String?> goal;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.nickname = const Value.absent(),
    this.adultConfirmed = const Value.absent(),
    this.experience = const Value.absent(),
    this.goal = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.nickname = const Value.absent(),
    this.adultConfirmed = const Value.absent(),
    this.experience = const Value.absent(),
    this.goal = const Value.absent(),
    required int createdAt,
    required int updatedAt,
  }) : createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<UserProfile> custom({
    Expression<int>? id,
    Expression<String>? nickname,
    Expression<int>? adultConfirmed,
    Expression<String>? experience,
    Expression<String>? goal,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nickname != null) 'nickname': nickname,
      if (adultConfirmed != null) 'adult_confirmed': adultConfirmed,
      if (experience != null) 'experience': experience,
      if (goal != null) 'goal': goal,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserProfilesCompanion copyWith({
    Value<int>? id,
    Value<String?>? nickname,
    Value<int>? adultConfirmed,
    Value<String?>? experience,
    Value<String?>? goal,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      nickname: nickname ?? this.nickname,
      adultConfirmed: adultConfirmed ?? this.adultConfirmed,
      experience: experience ?? this.experience,
      goal: goal ?? this.goal,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nickname.present) {
      map['nickname'] = Variable<String>(nickname.value);
    }
    if (adultConfirmed.present) {
      map['adult_confirmed'] = Variable<int>(adultConfirmed.value);
    }
    if (experience.present) {
      map['experience'] = Variable<String>(experience.value);
    }
    if (goal.present) {
      map['goal'] = Variable<String>(goal.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('nickname: $nickname, ')
          ..write('adultConfirmed: $adultConfirmed, ')
          ..write('experience: $experience, ')
          ..write('goal: $goal, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MuscleGroups extends Table with TableInfo<MuscleGroups, MuscleGroup> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MuscleGroups(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'muscle_groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<MuscleGroup> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MuscleGroup map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MuscleGroup(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  MuscleGroups createAlias(String alias) {
    return MuscleGroups(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class MuscleGroup extends DataClass implements Insertable<MuscleGroup> {
  final String? id;
  final String name;
  const MuscleGroup({this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['name'] = Variable<String>(name);
    return map;
  }

  MuscleGroupsCompanion toCompanion(bool nullToAbsent) {
    return MuscleGroupsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      name: Value(name),
    );
  }

  factory MuscleGroup.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MuscleGroup(
      id: serializer.fromJson<String?>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  MuscleGroup copyWith({
    Value<String?> id = const Value.absent(),
    String? name,
  }) =>
      MuscleGroup(id: id.present ? id.value : this.id, name: name ?? this.name);
  MuscleGroup copyWithCompanion(MuscleGroupsCompanion data) {
    return MuscleGroup(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MuscleGroup(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MuscleGroup && other.id == this.id && other.name == this.name);
}

class MuscleGroupsCompanion extends UpdateCompanion<MuscleGroup> {
  final Value<String?> id;
  final Value<String> name;
  final Value<int> rowid;
  const MuscleGroupsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MuscleGroupsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<MuscleGroup> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MuscleGroupsCompanion copyWith({
    Value<String?>? id,
    Value<String>? name,
    Value<int>? rowid,
  }) {
    return MuscleGroupsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MuscleGroupsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Equipment extends Table with TableInfo<Equipment, EquipmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Equipment(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equipment';
  @override
  VerificationContext validateIntegrity(
    Insertable<EquipmentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EquipmentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquipmentData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  Equipment createAlias(String alias) {
    return Equipment(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class EquipmentData extends DataClass implements Insertable<EquipmentData> {
  final String? id;
  final String name;
  const EquipmentData({this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['name'] = Variable<String>(name);
    return map;
  }

  EquipmentCompanion toCompanion(bool nullToAbsent) {
    return EquipmentCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      name: Value(name),
    );
  }

  factory EquipmentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquipmentData(
      id: serializer.fromJson<String?>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  EquipmentData copyWith({
    Value<String?> id = const Value.absent(),
    String? name,
  }) => EquipmentData(
    id: id.present ? id.value : this.id,
    name: name ?? this.name,
  );
  EquipmentData copyWithCompanion(EquipmentCompanion data) {
    return EquipmentData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentData(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquipmentData &&
          other.id == this.id &&
          other.name == this.name);
}

class EquipmentCompanion extends UpdateCompanion<EquipmentData> {
  final Value<String?> id;
  final Value<String> name;
  final Value<int> rowid;
  const EquipmentCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EquipmentCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<EquipmentData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EquipmentCompanion copyWith({
    Value<String?>? id,
    Value<String>? name,
    Value<int>? rowid,
  }) {
    return EquipmentCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Exercises extends Table with TableInfo<Exercises, Exercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Exercises(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _searchTextMeta = const VerificationMeta(
    'searchText',
  );
  late final GeneratedColumn<String> searchText = GeneratedColumn<String>(
    'search_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _equipmentIdMeta = const VerificationMeta(
    'equipmentId',
  );
  late final GeneratedColumn<String> equipmentId = GeneratedColumn<String>(
    'equipment_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES equipment(id) ON DELETE RESTRICT',
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  late final GeneratedColumn<String> difficulty = GeneratedColumn<String>(
    'difficulty',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _loadModeMeta = const VerificationMeta(
    'loadMode',
  );
  late final GeneratedColumn<String> loadMode = GeneratedColumn<String>(
    'load_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (load_mode IN (\'external\', \'bodyweight\', \'assisted\', \'timed\', \'distance\'))',
  );
  static const VerificationMeta _instructionsMeta = const VerificationMeta(
    'instructions',
  );
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
    'instructions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _cautionsMeta = const VerificationMeta(
    'cautions',
  );
  late final GeneratedColumn<String> cautions = GeneratedColumn<String>(
    'cautions',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _assetPathMeta = const VerificationMeta(
    'assetPath',
  );
  late final GeneratedColumn<String> assetPath = GeneratedColumn<String>(
    'asset_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _assetAltMeta = const VerificationMeta(
    'assetAlt',
  );
  late final GeneratedColumn<String> assetAlt = GeneratedColumn<String>(
    'asset_alt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _sourceRefMeta = const VerificationMeta(
    'sourceRef',
  );
  late final GeneratedColumn<String> sourceRef = GeneratedColumn<String>(
    'source_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  late final GeneratedColumn<int> isCustom = GeneratedColumn<int>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (is_custom IN (0, 1))',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  late final GeneratedColumn<int> isArchived = GeneratedColumn<int>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (is_archived IN (0, 1))',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    searchText,
    equipmentId,
    category,
    difficulty,
    loadMode,
    instructions,
    cautions,
    assetPath,
    assetAlt,
    sourceRef,
    contentVersion,
    isCustom,
    isArchived,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<Exercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('search_text')) {
      context.handle(
        _searchTextMeta,
        searchText.isAcceptableOrUnknown(data['search_text']!, _searchTextMeta),
      );
    } else if (isInserting) {
      context.missing(_searchTextMeta);
    }
    if (data.containsKey('equipment_id')) {
      context.handle(
        _equipmentIdMeta,
        equipmentId.isAcceptableOrUnknown(
          data['equipment_id']!,
          _equipmentIdMeta,
        ),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    }
    if (data.containsKey('load_mode')) {
      context.handle(
        _loadModeMeta,
        loadMode.isAcceptableOrUnknown(data['load_mode']!, _loadModeMeta),
      );
    } else if (isInserting) {
      context.missing(_loadModeMeta);
    }
    if (data.containsKey('instructions')) {
      context.handle(
        _instructionsMeta,
        instructions.isAcceptableOrUnknown(
          data['instructions']!,
          _instructionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instructionsMeta);
    }
    if (data.containsKey('cautions')) {
      context.handle(
        _cautionsMeta,
        cautions.isAcceptableOrUnknown(data['cautions']!, _cautionsMeta),
      );
    }
    if (data.containsKey('asset_path')) {
      context.handle(
        _assetPathMeta,
        assetPath.isAcceptableOrUnknown(data['asset_path']!, _assetPathMeta),
      );
    }
    if (data.containsKey('asset_alt')) {
      context.handle(
        _assetAltMeta,
        assetAlt.isAcceptableOrUnknown(data['asset_alt']!, _assetAltMeta),
      );
    }
    if (data.containsKey('source_ref')) {
      context.handle(
        _sourceRefMeta,
        sourceRef.isAcceptableOrUnknown(data['source_ref']!, _sourceRefMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Exercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Exercise(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      searchText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text'],
      )!,
      equipmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equipment_id'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}difficulty'],
      ),
      loadMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}load_mode'],
      )!,
      instructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions'],
      )!,
      cautions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cautions'],
      ),
      assetPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset_path'],
      ),
      assetAlt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset_alt'],
      ),
      sourceRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_ref'],
      ),
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_custom'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_archived'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  Exercises createAlias(String alias) {
    return Exercises(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Exercise extends DataClass implements Insertable<Exercise> {
  final String? id;
  final String name;
  final String searchText;
  final String? equipmentId;
  final String category;
  final String? difficulty;
  final String loadMode;
  final String instructions;
  final String? cautions;
  final String? assetPath;
  final String? assetAlt;
  final String? sourceRef;
  final int contentVersion;
  final int isCustom;
  final int isArchived;
  final int updatedAt;
  const Exercise({
    this.id,
    required this.name,
    required this.searchText,
    this.equipmentId,
    required this.category,
    this.difficulty,
    required this.loadMode,
    required this.instructions,
    this.cautions,
    this.assetPath,
    this.assetAlt,
    this.sourceRef,
    required this.contentVersion,
    required this.isCustom,
    required this.isArchived,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['name'] = Variable<String>(name);
    map['search_text'] = Variable<String>(searchText);
    if (!nullToAbsent || equipmentId != null) {
      map['equipment_id'] = Variable<String>(equipmentId);
    }
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || difficulty != null) {
      map['difficulty'] = Variable<String>(difficulty);
    }
    map['load_mode'] = Variable<String>(loadMode);
    map['instructions'] = Variable<String>(instructions);
    if (!nullToAbsent || cautions != null) {
      map['cautions'] = Variable<String>(cautions);
    }
    if (!nullToAbsent || assetPath != null) {
      map['asset_path'] = Variable<String>(assetPath);
    }
    if (!nullToAbsent || assetAlt != null) {
      map['asset_alt'] = Variable<String>(assetAlt);
    }
    if (!nullToAbsent || sourceRef != null) {
      map['source_ref'] = Variable<String>(sourceRef);
    }
    map['content_version'] = Variable<int>(contentVersion);
    map['is_custom'] = Variable<int>(isCustom);
    map['is_archived'] = Variable<int>(isArchived);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ExercisesCompanion toCompanion(bool nullToAbsent) {
    return ExercisesCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      name: Value(name),
      searchText: Value(searchText),
      equipmentId: equipmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(equipmentId),
      category: Value(category),
      difficulty: difficulty == null && nullToAbsent
          ? const Value.absent()
          : Value(difficulty),
      loadMode: Value(loadMode),
      instructions: Value(instructions),
      cautions: cautions == null && nullToAbsent
          ? const Value.absent()
          : Value(cautions),
      assetPath: assetPath == null && nullToAbsent
          ? const Value.absent()
          : Value(assetPath),
      assetAlt: assetAlt == null && nullToAbsent
          ? const Value.absent()
          : Value(assetAlt),
      sourceRef: sourceRef == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceRef),
      contentVersion: Value(contentVersion),
      isCustom: Value(isCustom),
      isArchived: Value(isArchived),
      updatedAt: Value(updatedAt),
    );
  }

  factory Exercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Exercise(
      id: serializer.fromJson<String?>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      searchText: serializer.fromJson<String>(json['search_text']),
      equipmentId: serializer.fromJson<String?>(json['equipment_id']),
      category: serializer.fromJson<String>(json['category']),
      difficulty: serializer.fromJson<String?>(json['difficulty']),
      loadMode: serializer.fromJson<String>(json['load_mode']),
      instructions: serializer.fromJson<String>(json['instructions']),
      cautions: serializer.fromJson<String?>(json['cautions']),
      assetPath: serializer.fromJson<String?>(json['asset_path']),
      assetAlt: serializer.fromJson<String?>(json['asset_alt']),
      sourceRef: serializer.fromJson<String?>(json['source_ref']),
      contentVersion: serializer.fromJson<int>(json['content_version']),
      isCustom: serializer.fromJson<int>(json['is_custom']),
      isArchived: serializer.fromJson<int>(json['is_archived']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'name': serializer.toJson<String>(name),
      'search_text': serializer.toJson<String>(searchText),
      'equipment_id': serializer.toJson<String?>(equipmentId),
      'category': serializer.toJson<String>(category),
      'difficulty': serializer.toJson<String?>(difficulty),
      'load_mode': serializer.toJson<String>(loadMode),
      'instructions': serializer.toJson<String>(instructions),
      'cautions': serializer.toJson<String?>(cautions),
      'asset_path': serializer.toJson<String?>(assetPath),
      'asset_alt': serializer.toJson<String?>(assetAlt),
      'source_ref': serializer.toJson<String?>(sourceRef),
      'content_version': serializer.toJson<int>(contentVersion),
      'is_custom': serializer.toJson<int>(isCustom),
      'is_archived': serializer.toJson<int>(isArchived),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  Exercise copyWith({
    Value<String?> id = const Value.absent(),
    String? name,
    String? searchText,
    Value<String?> equipmentId = const Value.absent(),
    String? category,
    Value<String?> difficulty = const Value.absent(),
    String? loadMode,
    String? instructions,
    Value<String?> cautions = const Value.absent(),
    Value<String?> assetPath = const Value.absent(),
    Value<String?> assetAlt = const Value.absent(),
    Value<String?> sourceRef = const Value.absent(),
    int? contentVersion,
    int? isCustom,
    int? isArchived,
    int? updatedAt,
  }) => Exercise(
    id: id.present ? id.value : this.id,
    name: name ?? this.name,
    searchText: searchText ?? this.searchText,
    equipmentId: equipmentId.present ? equipmentId.value : this.equipmentId,
    category: category ?? this.category,
    difficulty: difficulty.present ? difficulty.value : this.difficulty,
    loadMode: loadMode ?? this.loadMode,
    instructions: instructions ?? this.instructions,
    cautions: cautions.present ? cautions.value : this.cautions,
    assetPath: assetPath.present ? assetPath.value : this.assetPath,
    assetAlt: assetAlt.present ? assetAlt.value : this.assetAlt,
    sourceRef: sourceRef.present ? sourceRef.value : this.sourceRef,
    contentVersion: contentVersion ?? this.contentVersion,
    isCustom: isCustom ?? this.isCustom,
    isArchived: isArchived ?? this.isArchived,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Exercise copyWithCompanion(ExercisesCompanion data) {
    return Exercise(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      searchText: data.searchText.present
          ? data.searchText.value
          : this.searchText,
      equipmentId: data.equipmentId.present
          ? data.equipmentId.value
          : this.equipmentId,
      category: data.category.present ? data.category.value : this.category,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      loadMode: data.loadMode.present ? data.loadMode.value : this.loadMode,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      cautions: data.cautions.present ? data.cautions.value : this.cautions,
      assetPath: data.assetPath.present ? data.assetPath.value : this.assetPath,
      assetAlt: data.assetAlt.present ? data.assetAlt.value : this.assetAlt,
      sourceRef: data.sourceRef.present ? data.sourceRef.value : this.sourceRef,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Exercise(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('searchText: $searchText, ')
          ..write('equipmentId: $equipmentId, ')
          ..write('category: $category, ')
          ..write('difficulty: $difficulty, ')
          ..write('loadMode: $loadMode, ')
          ..write('instructions: $instructions, ')
          ..write('cautions: $cautions, ')
          ..write('assetPath: $assetPath, ')
          ..write('assetAlt: $assetAlt, ')
          ..write('sourceRef: $sourceRef, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('isCustom: $isCustom, ')
          ..write('isArchived: $isArchived, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    searchText,
    equipmentId,
    category,
    difficulty,
    loadMode,
    instructions,
    cautions,
    assetPath,
    assetAlt,
    sourceRef,
    contentVersion,
    isCustom,
    isArchived,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Exercise &&
          other.id == this.id &&
          other.name == this.name &&
          other.searchText == this.searchText &&
          other.equipmentId == this.equipmentId &&
          other.category == this.category &&
          other.difficulty == this.difficulty &&
          other.loadMode == this.loadMode &&
          other.instructions == this.instructions &&
          other.cautions == this.cautions &&
          other.assetPath == this.assetPath &&
          other.assetAlt == this.assetAlt &&
          other.sourceRef == this.sourceRef &&
          other.contentVersion == this.contentVersion &&
          other.isCustom == this.isCustom &&
          other.isArchived == this.isArchived &&
          other.updatedAt == this.updatedAt);
}

class ExercisesCompanion extends UpdateCompanion<Exercise> {
  final Value<String?> id;
  final Value<String> name;
  final Value<String> searchText;
  final Value<String?> equipmentId;
  final Value<String> category;
  final Value<String?> difficulty;
  final Value<String> loadMode;
  final Value<String> instructions;
  final Value<String?> cautions;
  final Value<String?> assetPath;
  final Value<String?> assetAlt;
  final Value<String?> sourceRef;
  final Value<int> contentVersion;
  final Value<int> isCustom;
  final Value<int> isArchived;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ExercisesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.searchText = const Value.absent(),
    this.equipmentId = const Value.absent(),
    this.category = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.loadMode = const Value.absent(),
    this.instructions = const Value.absent(),
    this.cautions = const Value.absent(),
    this.assetPath = const Value.absent(),
    this.assetAlt = const Value.absent(),
    this.sourceRef = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExercisesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String searchText,
    this.equipmentId = const Value.absent(),
    required String category,
    this.difficulty = const Value.absent(),
    required String loadMode,
    required String instructions,
    this.cautions = const Value.absent(),
    this.assetPath = const Value.absent(),
    this.assetAlt = const Value.absent(),
    this.sourceRef = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.isArchived = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       searchText = Value(searchText),
       category = Value(category),
       loadMode = Value(loadMode),
       instructions = Value(instructions),
       updatedAt = Value(updatedAt);
  static Insertable<Exercise> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? searchText,
    Expression<String>? equipmentId,
    Expression<String>? category,
    Expression<String>? difficulty,
    Expression<String>? loadMode,
    Expression<String>? instructions,
    Expression<String>? cautions,
    Expression<String>? assetPath,
    Expression<String>? assetAlt,
    Expression<String>? sourceRef,
    Expression<int>? contentVersion,
    Expression<int>? isCustom,
    Expression<int>? isArchived,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (searchText != null) 'search_text': searchText,
      if (equipmentId != null) 'equipment_id': equipmentId,
      if (category != null) 'category': category,
      if (difficulty != null) 'difficulty': difficulty,
      if (loadMode != null) 'load_mode': loadMode,
      if (instructions != null) 'instructions': instructions,
      if (cautions != null) 'cautions': cautions,
      if (assetPath != null) 'asset_path': assetPath,
      if (assetAlt != null) 'asset_alt': assetAlt,
      if (sourceRef != null) 'source_ref': sourceRef,
      if (contentVersion != null) 'content_version': contentVersion,
      if (isCustom != null) 'is_custom': isCustom,
      if (isArchived != null) 'is_archived': isArchived,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExercisesCompanion copyWith({
    Value<String?>? id,
    Value<String>? name,
    Value<String>? searchText,
    Value<String?>? equipmentId,
    Value<String>? category,
    Value<String?>? difficulty,
    Value<String>? loadMode,
    Value<String>? instructions,
    Value<String?>? cautions,
    Value<String?>? assetPath,
    Value<String?>? assetAlt,
    Value<String?>? sourceRef,
    Value<int>? contentVersion,
    Value<int>? isCustom,
    Value<int>? isArchived,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ExercisesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      searchText: searchText ?? this.searchText,
      equipmentId: equipmentId ?? this.equipmentId,
      category: category ?? this.category,
      difficulty: difficulty ?? this.difficulty,
      loadMode: loadMode ?? this.loadMode,
      instructions: instructions ?? this.instructions,
      cautions: cautions ?? this.cautions,
      assetPath: assetPath ?? this.assetPath,
      assetAlt: assetAlt ?? this.assetAlt,
      sourceRef: sourceRef ?? this.sourceRef,
      contentVersion: contentVersion ?? this.contentVersion,
      isCustom: isCustom ?? this.isCustom,
      isArchived: isArchived ?? this.isArchived,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (searchText.present) {
      map['search_text'] = Variable<String>(searchText.value);
    }
    if (equipmentId.present) {
      map['equipment_id'] = Variable<String>(equipmentId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(difficulty.value);
    }
    if (loadMode.present) {
      map['load_mode'] = Variable<String>(loadMode.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (cautions.present) {
      map['cautions'] = Variable<String>(cautions.value);
    }
    if (assetPath.present) {
      map['asset_path'] = Variable<String>(assetPath.value);
    }
    if (assetAlt.present) {
      map['asset_alt'] = Variable<String>(assetAlt.value);
    }
    if (sourceRef.present) {
      map['source_ref'] = Variable<String>(sourceRef.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<int>(isCustom.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<int>(isArchived.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExercisesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('searchText: $searchText, ')
          ..write('equipmentId: $equipmentId, ')
          ..write('category: $category, ')
          ..write('difficulty: $difficulty, ')
          ..write('loadMode: $loadMode, ')
          ..write('instructions: $instructions, ')
          ..write('cautions: $cautions, ')
          ..write('assetPath: $assetPath, ')
          ..write('assetAlt: $assetAlt, ')
          ..write('sourceRef: $sourceRef, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('isCustom: $isCustom, ')
          ..write('isArchived: $isArchived, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ExerciseMuscles extends Table
    with TableInfo<ExerciseMuscles, ExerciseMuscle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ExerciseMuscles(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES exercises(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _muscleIdMeta = const VerificationMeta(
    'muscleId',
  );
  late final GeneratedColumn<String> muscleId = GeneratedColumn<String>(
    'muscle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES muscle_groups(id) ON DELETE RESTRICT',
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (role IN (\'primary\', \'secondary\'))',
  );
  @override
  List<GeneratedColumn> get $columns => [exerciseId, muscleId, role];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_muscles';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExerciseMuscle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('muscle_id')) {
      context.handle(
        _muscleIdMeta,
        muscleId.isAcceptableOrUnknown(data['muscle_id']!, _muscleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_muscleIdMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {exerciseId, muscleId};
  @override
  ExerciseMuscle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseMuscle(
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      muscleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}muscle_id'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
    );
  }

  @override
  ExerciseMuscles createAlias(String alias) {
    return ExerciseMuscles(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (exercise_id, muscle_id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ExerciseMuscle extends DataClass implements Insertable<ExerciseMuscle> {
  final String exerciseId;
  final String muscleId;
  final String role;
  const ExerciseMuscle({
    required this.exerciseId,
    required this.muscleId,
    required this.role,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['exercise_id'] = Variable<String>(exerciseId);
    map['muscle_id'] = Variable<String>(muscleId);
    map['role'] = Variable<String>(role);
    return map;
  }

  ExerciseMusclesCompanion toCompanion(bool nullToAbsent) {
    return ExerciseMusclesCompanion(
      exerciseId: Value(exerciseId),
      muscleId: Value(muscleId),
      role: Value(role),
    );
  }

  factory ExerciseMuscle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseMuscle(
      exerciseId: serializer.fromJson<String>(json['exercise_id']),
      muscleId: serializer.fromJson<String>(json['muscle_id']),
      role: serializer.fromJson<String>(json['role']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'exercise_id': serializer.toJson<String>(exerciseId),
      'muscle_id': serializer.toJson<String>(muscleId),
      'role': serializer.toJson<String>(role),
    };
  }

  ExerciseMuscle copyWith({
    String? exerciseId,
    String? muscleId,
    String? role,
  }) => ExerciseMuscle(
    exerciseId: exerciseId ?? this.exerciseId,
    muscleId: muscleId ?? this.muscleId,
    role: role ?? this.role,
  );
  ExerciseMuscle copyWithCompanion(ExerciseMusclesCompanion data) {
    return ExerciseMuscle(
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      muscleId: data.muscleId.present ? data.muscleId.value : this.muscleId,
      role: data.role.present ? data.role.value : this.role,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseMuscle(')
          ..write('exerciseId: $exerciseId, ')
          ..write('muscleId: $muscleId, ')
          ..write('role: $role')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(exerciseId, muscleId, role);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseMuscle &&
          other.exerciseId == this.exerciseId &&
          other.muscleId == this.muscleId &&
          other.role == this.role);
}

class ExerciseMusclesCompanion extends UpdateCompanion<ExerciseMuscle> {
  final Value<String> exerciseId;
  final Value<String> muscleId;
  final Value<String> role;
  final Value<int> rowid;
  const ExerciseMusclesCompanion({
    this.exerciseId = const Value.absent(),
    this.muscleId = const Value.absent(),
    this.role = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciseMusclesCompanion.insert({
    required String exerciseId,
    required String muscleId,
    required String role,
    this.rowid = const Value.absent(),
  }) : exerciseId = Value(exerciseId),
       muscleId = Value(muscleId),
       role = Value(role);
  static Insertable<ExerciseMuscle> custom({
    Expression<String>? exerciseId,
    Expression<String>? muscleId,
    Expression<String>? role,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (muscleId != null) 'muscle_id': muscleId,
      if (role != null) 'role': role,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciseMusclesCompanion copyWith({
    Value<String>? exerciseId,
    Value<String>? muscleId,
    Value<String>? role,
    Value<int>? rowid,
  }) {
    return ExerciseMusclesCompanion(
      exerciseId: exerciseId ?? this.exerciseId,
      muscleId: muscleId ?? this.muscleId,
      role: role ?? this.role,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (muscleId.present) {
      map['muscle_id'] = Variable<String>(muscleId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseMusclesCompanion(')
          ..write('exerciseId: $exerciseId, ')
          ..write('muscleId: $muscleId, ')
          ..write('role: $role, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ExerciseFavorites extends Table
    with TableInfo<ExerciseFavorites, ExerciseFavorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ExerciseFavorites(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'PRIMARY KEY REFERENCES exercises(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [exerciseId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExerciseFavorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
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
  Set<GeneratedColumn> get $primaryKey => {exerciseId};
  @override
  ExerciseFavorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseFavorite(
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  ExerciseFavorites createAlias(String alias) {
    return ExerciseFavorites(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ExerciseFavorite extends DataClass
    implements Insertable<ExerciseFavorite> {
  final String? exerciseId;
  final int createdAt;
  const ExerciseFavorite({this.exerciseId, required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || exerciseId != null) {
      map['exercise_id'] = Variable<String>(exerciseId);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  ExerciseFavoritesCompanion toCompanion(bool nullToAbsent) {
    return ExerciseFavoritesCompanion(
      exerciseId: exerciseId == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseId),
      createdAt: Value(createdAt),
    );
  }

  factory ExerciseFavorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseFavorite(
      exerciseId: serializer.fromJson<String?>(json['exercise_id']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'exercise_id': serializer.toJson<String?>(exerciseId),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  ExerciseFavorite copyWith({
    Value<String?> exerciseId = const Value.absent(),
    int? createdAt,
  }) => ExerciseFavorite(
    exerciseId: exerciseId.present ? exerciseId.value : this.exerciseId,
    createdAt: createdAt ?? this.createdAt,
  );
  ExerciseFavorite copyWithCompanion(ExerciseFavoritesCompanion data) {
    return ExerciseFavorite(
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseFavorite(')
          ..write('exerciseId: $exerciseId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(exerciseId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseFavorite &&
          other.exerciseId == this.exerciseId &&
          other.createdAt == this.createdAt);
}

class ExerciseFavoritesCompanion extends UpdateCompanion<ExerciseFavorite> {
  final Value<String?> exerciseId;
  final Value<int> createdAt;
  final Value<int> rowid;
  const ExerciseFavoritesCompanion({
    this.exerciseId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciseFavoritesCompanion.insert({
    this.exerciseId = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : createdAt = Value(createdAt);
  static Insertable<ExerciseFavorite> custom({
    Expression<String>? exerciseId,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciseFavoritesCompanion copyWith({
    Value<String?>? exerciseId,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return ExerciseFavoritesCompanion(
      exerciseId: exerciseId ?? this.exerciseId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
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
    return (StringBuffer('ExerciseFavoritesCompanion(')
          ..write('exerciseId: $exerciseId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class WorkoutPlans extends Table with TableInfo<WorkoutPlans, WorkoutPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  WorkoutPlans(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isTemplateMeta = const VerificationMeta(
    'isTemplate',
  );
  late final GeneratedColumn<int> isTemplate = GeneratedColumn<int>(
    'is_template',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (is_template IN (0, 1))',
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  late final GeneratedColumn<int> archived = GeneratedColumn<int>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (archived IN (0, 1))',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    isTemplate,
    archived,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_template')) {
      context.handle(
        _isTemplateMeta,
        isTemplate.isAcceptableOrUnknown(data['is_template']!, _isTemplateMeta),
      );
    } else if (isInserting) {
      context.missing(_isTemplateMeta);
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      isTemplate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_template'],
      )!,
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}archived'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  WorkoutPlans createAlias(String alias) {
    return WorkoutPlans(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class WorkoutPlan extends DataClass implements Insertable<WorkoutPlan> {
  final String? id;
  final String name;
  final String? description;
  final int isTemplate;
  final int archived;
  final int createdAt;
  final int updatedAt;
  const WorkoutPlan({
    this.id,
    required this.name,
    this.description,
    required this.isTemplate,
    required this.archived,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['is_template'] = Variable<int>(isTemplate);
    map['archived'] = Variable<int>(archived);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  WorkoutPlansCompanion toCompanion(bool nullToAbsent) {
    return WorkoutPlansCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isTemplate: Value(isTemplate),
      archived: Value(archived),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkoutPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutPlan(
      id: serializer.fromJson<String?>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      isTemplate: serializer.fromJson<int>(json['is_template']),
      archived: serializer.fromJson<int>(json['archived']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'is_template': serializer.toJson<int>(isTemplate),
      'archived': serializer.toJson<int>(archived),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  WorkoutPlan copyWith({
    Value<String?> id = const Value.absent(),
    String? name,
    Value<String?> description = const Value.absent(),
    int? isTemplate,
    int? archived,
    int? createdAt,
    int? updatedAt,
  }) => WorkoutPlan(
    id: id.present ? id.value : this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    isTemplate: isTemplate ?? this.isTemplate,
    archived: archived ?? this.archived,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WorkoutPlan copyWithCompanion(WorkoutPlansCompanion data) {
    return WorkoutPlan(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      isTemplate: data.isTemplate.present
          ? data.isTemplate.value
          : this.isTemplate,
      archived: data.archived.present ? data.archived.value : this.archived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutPlan(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('isTemplate: $isTemplate, ')
          ..write('archived: $archived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    isTemplate,
    archived,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutPlan &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.isTemplate == this.isTemplate &&
          other.archived == this.archived &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WorkoutPlansCompanion extends UpdateCompanion<WorkoutPlan> {
  final Value<String?> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<int> isTemplate;
  final Value<int> archived;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const WorkoutPlansCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.isTemplate = const Value.absent(),
    this.archived = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutPlansCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    required int isTemplate,
    this.archived = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       isTemplate = Value(isTemplate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<WorkoutPlan> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? isTemplate,
    Expression<int>? archived,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (isTemplate != null) 'is_template': isTemplate,
      if (archived != null) 'archived': archived,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutPlansCompanion copyWith({
    Value<String?>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<int>? isTemplate,
    Value<int>? archived,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return WorkoutPlansCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      isTemplate: isTemplate ?? this.isTemplate,
      archived: archived ?? this.archived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isTemplate.present) {
      map['is_template'] = Variable<int>(isTemplate.value);
    }
    if (archived.present) {
      map['archived'] = Variable<int>(archived.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutPlansCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('isTemplate: $isTemplate, ')
          ..write('archived: $archived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class WorkoutPlanDays extends Table
    with TableInfo<WorkoutPlanDays, WorkoutPlanDay> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  WorkoutPlanDays(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES workout_plans(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (position >= 0)',
  );
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (weekday BETWEEN 1 AND 7)',
  );
  @override
  List<GeneratedColumn> get $columns => [id, planId, title, position, weekday];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_plan_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutPlanDay> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {planId, position},
  ];
  @override
  WorkoutPlanDay map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutPlanDay(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      ),
    );
  }

  @override
  WorkoutPlanDays createAlias(String alias) {
    return WorkoutPlanDays(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE (plan_id, position)'];
  @override
  bool get dontWriteConstraints => true;
}

class WorkoutPlanDay extends DataClass implements Insertable<WorkoutPlanDay> {
  final String? id;
  final String planId;
  final String title;
  final int position;
  final int? weekday;
  const WorkoutPlanDay({
    this.id,
    required this.planId,
    required this.title,
    required this.position,
    this.weekday,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['plan_id'] = Variable<String>(planId);
    map['title'] = Variable<String>(title);
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || weekday != null) {
      map['weekday'] = Variable<int>(weekday);
    }
    return map;
  }

  WorkoutPlanDaysCompanion toCompanion(bool nullToAbsent) {
    return WorkoutPlanDaysCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      planId: Value(planId),
      title: Value(title),
      position: Value(position),
      weekday: weekday == null && nullToAbsent
          ? const Value.absent()
          : Value(weekday),
    );
  }

  factory WorkoutPlanDay.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutPlanDay(
      id: serializer.fromJson<String?>(json['id']),
      planId: serializer.fromJson<String>(json['plan_id']),
      title: serializer.fromJson<String>(json['title']),
      position: serializer.fromJson<int>(json['position']),
      weekday: serializer.fromJson<int?>(json['weekday']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'plan_id': serializer.toJson<String>(planId),
      'title': serializer.toJson<String>(title),
      'position': serializer.toJson<int>(position),
      'weekday': serializer.toJson<int?>(weekday),
    };
  }

  WorkoutPlanDay copyWith({
    Value<String?> id = const Value.absent(),
    String? planId,
    String? title,
    int? position,
    Value<int?> weekday = const Value.absent(),
  }) => WorkoutPlanDay(
    id: id.present ? id.value : this.id,
    planId: planId ?? this.planId,
    title: title ?? this.title,
    position: position ?? this.position,
    weekday: weekday.present ? weekday.value : this.weekday,
  );
  WorkoutPlanDay copyWithCompanion(WorkoutPlanDaysCompanion data) {
    return WorkoutPlanDay(
      id: data.id.present ? data.id.value : this.id,
      planId: data.planId.present ? data.planId.value : this.planId,
      title: data.title.present ? data.title.value : this.title,
      position: data.position.present ? data.position.value : this.position,
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutPlanDay(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('title: $title, ')
          ..write('position: $position, ')
          ..write('weekday: $weekday')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, planId, title, position, weekday);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutPlanDay &&
          other.id == this.id &&
          other.planId == this.planId &&
          other.title == this.title &&
          other.position == this.position &&
          other.weekday == this.weekday);
}

class WorkoutPlanDaysCompanion extends UpdateCompanion<WorkoutPlanDay> {
  final Value<String?> id;
  final Value<String> planId;
  final Value<String> title;
  final Value<int> position;
  final Value<int?> weekday;
  final Value<int> rowid;
  const WorkoutPlanDaysCompanion({
    this.id = const Value.absent(),
    this.planId = const Value.absent(),
    this.title = const Value.absent(),
    this.position = const Value.absent(),
    this.weekday = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutPlanDaysCompanion.insert({
    this.id = const Value.absent(),
    required String planId,
    required String title,
    required int position,
    this.weekday = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : planId = Value(planId),
       title = Value(title),
       position = Value(position);
  static Insertable<WorkoutPlanDay> custom({
    Expression<String>? id,
    Expression<String>? planId,
    Expression<String>? title,
    Expression<int>? position,
    Expression<int>? weekday,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planId != null) 'plan_id': planId,
      if (title != null) 'title': title,
      if (position != null) 'position': position,
      if (weekday != null) 'weekday': weekday,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutPlanDaysCompanion copyWith({
    Value<String?>? id,
    Value<String>? planId,
    Value<String>? title,
    Value<int>? position,
    Value<int?>? weekday,
    Value<int>? rowid,
  }) {
    return WorkoutPlanDaysCompanion(
      id: id ?? this.id,
      planId: planId ?? this.planId,
      title: title ?? this.title,
      position: position ?? this.position,
      weekday: weekday ?? this.weekday,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutPlanDaysCompanion(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('title: $title, ')
          ..write('position: $position, ')
          ..write('weekday: $weekday, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class WorkoutPlanExercises extends Table
    with TableInfo<WorkoutPlanExercises, WorkoutPlanExercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  WorkoutPlanExercises(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _dayIdMeta = const VerificationMeta('dayId');
  late final GeneratedColumn<String> dayId = GeneratedColumn<String>(
    'day_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES workout_plan_days(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES exercises(id) ON DELETE RESTRICT',
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (position >= 0)',
  );
  static const VerificationMeta _targetSetsMeta = const VerificationMeta(
    'targetSets',
  );
  late final GeneratedColumn<int> targetSets = GeneratedColumn<int>(
    'target_sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (target_sets > 0)',
  );
  static const VerificationMeta _repsMinMeta = const VerificationMeta(
    'repsMin',
  );
  late final GeneratedColumn<int> repsMin = GeneratedColumn<int>(
    'reps_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (reps_min > 0)',
  );
  static const VerificationMeta _repsMaxMeta = const VerificationMeta(
    'repsMax',
  );
  late final GeneratedColumn<int> repsMax = GeneratedColumn<int>(
    'reps_max',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (reps_max >= reps_min)',
  );
  static const VerificationMeta _targetWeightKgMeta = const VerificationMeta(
    'targetWeightKg',
  );
  late final GeneratedColumn<double> targetWeightKg = GeneratedColumn<double>(
    'target_weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (target_weight_kg >= 0)',
  );
  static const VerificationMeta _restSecondsMeta = const VerificationMeta(
    'restSeconds',
  );
  late final GeneratedColumn<int> restSeconds = GeneratedColumn<int>(
    'rest_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (rest_seconds >= 0)',
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dayId,
    exerciseId,
    position,
    targetSets,
    repsMin,
    repsMax,
    targetWeightKg,
    restSeconds,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_plan_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutPlanExercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('day_id')) {
      context.handle(
        _dayIdMeta,
        dayId.isAcceptableOrUnknown(data['day_id']!, _dayIdMeta),
      );
    } else if (isInserting) {
      context.missing(_dayIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('target_sets')) {
      context.handle(
        _targetSetsMeta,
        targetSets.isAcceptableOrUnknown(data['target_sets']!, _targetSetsMeta),
      );
    } else if (isInserting) {
      context.missing(_targetSetsMeta);
    }
    if (data.containsKey('reps_min')) {
      context.handle(
        _repsMinMeta,
        repsMin.isAcceptableOrUnknown(data['reps_min']!, _repsMinMeta),
      );
    }
    if (data.containsKey('reps_max')) {
      context.handle(
        _repsMaxMeta,
        repsMax.isAcceptableOrUnknown(data['reps_max']!, _repsMaxMeta),
      );
    }
    if (data.containsKey('target_weight_kg')) {
      context.handle(
        _targetWeightKgMeta,
        targetWeightKg.isAcceptableOrUnknown(
          data['target_weight_kg']!,
          _targetWeightKgMeta,
        ),
      );
    }
    if (data.containsKey('rest_seconds')) {
      context.handle(
        _restSecondsMeta,
        restSeconds.isAcceptableOrUnknown(
          data['rest_seconds']!,
          _restSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_restSecondsMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {dayId, position},
  ];
  @override
  WorkoutPlanExercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutPlanExercise(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      dayId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      targetSets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_sets'],
      )!,
      repsMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps_min'],
      ),
      repsMax: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps_max'],
      ),
      targetWeightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_weight_kg'],
      ),
      restSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_seconds'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  WorkoutPlanExercises createAlias(String alias) {
    return WorkoutPlanExercises(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE (day_id, position)'];
  @override
  bool get dontWriteConstraints => true;
}

class WorkoutPlanExercise extends DataClass
    implements Insertable<WorkoutPlanExercise> {
  final String? id;
  final String dayId;
  final String exerciseId;
  final int position;
  final int targetSets;
  final int? repsMin;
  final int? repsMax;
  final double? targetWeightKg;
  final int restSeconds;
  final String? note;
  const WorkoutPlanExercise({
    this.id,
    required this.dayId,
    required this.exerciseId,
    required this.position,
    required this.targetSets,
    this.repsMin,
    this.repsMax,
    this.targetWeightKg,
    required this.restSeconds,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['day_id'] = Variable<String>(dayId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['position'] = Variable<int>(position);
    map['target_sets'] = Variable<int>(targetSets);
    if (!nullToAbsent || repsMin != null) {
      map['reps_min'] = Variable<int>(repsMin);
    }
    if (!nullToAbsent || repsMax != null) {
      map['reps_max'] = Variable<int>(repsMax);
    }
    if (!nullToAbsent || targetWeightKg != null) {
      map['target_weight_kg'] = Variable<double>(targetWeightKg);
    }
    map['rest_seconds'] = Variable<int>(restSeconds);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  WorkoutPlanExercisesCompanion toCompanion(bool nullToAbsent) {
    return WorkoutPlanExercisesCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      dayId: Value(dayId),
      exerciseId: Value(exerciseId),
      position: Value(position),
      targetSets: Value(targetSets),
      repsMin: repsMin == null && nullToAbsent
          ? const Value.absent()
          : Value(repsMin),
      repsMax: repsMax == null && nullToAbsent
          ? const Value.absent()
          : Value(repsMax),
      targetWeightKg: targetWeightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(targetWeightKg),
      restSeconds: Value(restSeconds),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory WorkoutPlanExercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutPlanExercise(
      id: serializer.fromJson<String?>(json['id']),
      dayId: serializer.fromJson<String>(json['day_id']),
      exerciseId: serializer.fromJson<String>(json['exercise_id']),
      position: serializer.fromJson<int>(json['position']),
      targetSets: serializer.fromJson<int>(json['target_sets']),
      repsMin: serializer.fromJson<int?>(json['reps_min']),
      repsMax: serializer.fromJson<int?>(json['reps_max']),
      targetWeightKg: serializer.fromJson<double?>(json['target_weight_kg']),
      restSeconds: serializer.fromJson<int>(json['rest_seconds']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'day_id': serializer.toJson<String>(dayId),
      'exercise_id': serializer.toJson<String>(exerciseId),
      'position': serializer.toJson<int>(position),
      'target_sets': serializer.toJson<int>(targetSets),
      'reps_min': serializer.toJson<int?>(repsMin),
      'reps_max': serializer.toJson<int?>(repsMax),
      'target_weight_kg': serializer.toJson<double?>(targetWeightKg),
      'rest_seconds': serializer.toJson<int>(restSeconds),
      'note': serializer.toJson<String?>(note),
    };
  }

  WorkoutPlanExercise copyWith({
    Value<String?> id = const Value.absent(),
    String? dayId,
    String? exerciseId,
    int? position,
    int? targetSets,
    Value<int?> repsMin = const Value.absent(),
    Value<int?> repsMax = const Value.absent(),
    Value<double?> targetWeightKg = const Value.absent(),
    int? restSeconds,
    Value<String?> note = const Value.absent(),
  }) => WorkoutPlanExercise(
    id: id.present ? id.value : this.id,
    dayId: dayId ?? this.dayId,
    exerciseId: exerciseId ?? this.exerciseId,
    position: position ?? this.position,
    targetSets: targetSets ?? this.targetSets,
    repsMin: repsMin.present ? repsMin.value : this.repsMin,
    repsMax: repsMax.present ? repsMax.value : this.repsMax,
    targetWeightKg: targetWeightKg.present
        ? targetWeightKg.value
        : this.targetWeightKg,
    restSeconds: restSeconds ?? this.restSeconds,
    note: note.present ? note.value : this.note,
  );
  WorkoutPlanExercise copyWithCompanion(WorkoutPlanExercisesCompanion data) {
    return WorkoutPlanExercise(
      id: data.id.present ? data.id.value : this.id,
      dayId: data.dayId.present ? data.dayId.value : this.dayId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      position: data.position.present ? data.position.value : this.position,
      targetSets: data.targetSets.present
          ? data.targetSets.value
          : this.targetSets,
      repsMin: data.repsMin.present ? data.repsMin.value : this.repsMin,
      repsMax: data.repsMax.present ? data.repsMax.value : this.repsMax,
      targetWeightKg: data.targetWeightKg.present
          ? data.targetWeightKg.value
          : this.targetWeightKg,
      restSeconds: data.restSeconds.present
          ? data.restSeconds.value
          : this.restSeconds,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutPlanExercise(')
          ..write('id: $id, ')
          ..write('dayId: $dayId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('targetSets: $targetSets, ')
          ..write('repsMin: $repsMin, ')
          ..write('repsMax: $repsMax, ')
          ..write('targetWeightKg: $targetWeightKg, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dayId,
    exerciseId,
    position,
    targetSets,
    repsMin,
    repsMax,
    targetWeightKg,
    restSeconds,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutPlanExercise &&
          other.id == this.id &&
          other.dayId == this.dayId &&
          other.exerciseId == this.exerciseId &&
          other.position == this.position &&
          other.targetSets == this.targetSets &&
          other.repsMin == this.repsMin &&
          other.repsMax == this.repsMax &&
          other.targetWeightKg == this.targetWeightKg &&
          other.restSeconds == this.restSeconds &&
          other.note == this.note);
}

class WorkoutPlanExercisesCompanion
    extends UpdateCompanion<WorkoutPlanExercise> {
  final Value<String?> id;
  final Value<String> dayId;
  final Value<String> exerciseId;
  final Value<int> position;
  final Value<int> targetSets;
  final Value<int?> repsMin;
  final Value<int?> repsMax;
  final Value<double?> targetWeightKg;
  final Value<int> restSeconds;
  final Value<String?> note;
  final Value<int> rowid;
  const WorkoutPlanExercisesCompanion({
    this.id = const Value.absent(),
    this.dayId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.position = const Value.absent(),
    this.targetSets = const Value.absent(),
    this.repsMin = const Value.absent(),
    this.repsMax = const Value.absent(),
    this.targetWeightKg = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutPlanExercisesCompanion.insert({
    this.id = const Value.absent(),
    required String dayId,
    required String exerciseId,
    required int position,
    required int targetSets,
    this.repsMin = const Value.absent(),
    this.repsMax = const Value.absent(),
    this.targetWeightKg = const Value.absent(),
    required int restSeconds,
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : dayId = Value(dayId),
       exerciseId = Value(exerciseId),
       position = Value(position),
       targetSets = Value(targetSets),
       restSeconds = Value(restSeconds);
  static Insertable<WorkoutPlanExercise> custom({
    Expression<String>? id,
    Expression<String>? dayId,
    Expression<String>? exerciseId,
    Expression<int>? position,
    Expression<int>? targetSets,
    Expression<int>? repsMin,
    Expression<int>? repsMax,
    Expression<double>? targetWeightKg,
    Expression<int>? restSeconds,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dayId != null) 'day_id': dayId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (position != null) 'position': position,
      if (targetSets != null) 'target_sets': targetSets,
      if (repsMin != null) 'reps_min': repsMin,
      if (repsMax != null) 'reps_max': repsMax,
      if (targetWeightKg != null) 'target_weight_kg': targetWeightKg,
      if (restSeconds != null) 'rest_seconds': restSeconds,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutPlanExercisesCompanion copyWith({
    Value<String?>? id,
    Value<String>? dayId,
    Value<String>? exerciseId,
    Value<int>? position,
    Value<int>? targetSets,
    Value<int?>? repsMin,
    Value<int?>? repsMax,
    Value<double?>? targetWeightKg,
    Value<int>? restSeconds,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return WorkoutPlanExercisesCompanion(
      id: id ?? this.id,
      dayId: dayId ?? this.dayId,
      exerciseId: exerciseId ?? this.exerciseId,
      position: position ?? this.position,
      targetSets: targetSets ?? this.targetSets,
      repsMin: repsMin ?? this.repsMin,
      repsMax: repsMax ?? this.repsMax,
      targetWeightKg: targetWeightKg ?? this.targetWeightKg,
      restSeconds: restSeconds ?? this.restSeconds,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dayId.present) {
      map['day_id'] = Variable<String>(dayId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (targetSets.present) {
      map['target_sets'] = Variable<int>(targetSets.value);
    }
    if (repsMin.present) {
      map['reps_min'] = Variable<int>(repsMin.value);
    }
    if (repsMax.present) {
      map['reps_max'] = Variable<int>(repsMax.value);
    }
    if (targetWeightKg.present) {
      map['target_weight_kg'] = Variable<double>(targetWeightKg.value);
    }
    if (restSeconds.present) {
      map['rest_seconds'] = Variable<int>(restSeconds.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutPlanExercisesCompanion(')
          ..write('id: $id, ')
          ..write('dayId: $dayId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('targetSets: $targetSets, ')
          ..write('repsMin: $repsMin, ')
          ..write('repsMax: $repsMax, ')
          ..write('targetWeightKg: $targetWeightKg, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class WorkoutSessions extends Table
    with TableInfo<WorkoutSessions, WorkoutSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  WorkoutSessions(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _sourceDayIdMeta = const VerificationMeta(
    'sourceDayId',
  );
  late final GeneratedColumn<String> sourceDayId = GeneratedColumn<String>(
    'source_day_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES workout_plan_days(id) ON DELETE SET NULL',
  );
  static const VerificationMeta _titleSnapshotMeta = const VerificationMeta(
    'titleSnapshot',
  );
  late final GeneratedColumn<String> titleSnapshot = GeneratedColumn<String>(
    'title_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (status IN (\'active\', \'paused\', \'completed\', \'canceled\'))',
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  late final GeneratedColumn<int> endedAt = GeneratedColumn<int>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _elapsedSecondsMeta = const VerificationMeta(
    'elapsedSeconds',
  );
  late final GeneratedColumn<int> elapsedSeconds = GeneratedColumn<int>(
    'elapsed_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (elapsed_seconds >= 0)',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _checkpointAtMeta = const VerificationMeta(
    'checkpointAt',
  );
  late final GeneratedColumn<int> checkpointAt = GeneratedColumn<int>(
    'checkpoint_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _restDeadlineAtMeta = const VerificationMeta(
    'restDeadlineAt',
  );
  late final GeneratedColumn<int> restDeadlineAt = GeneratedColumn<int>(
    'rest_deadline_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sourceDayId,
    titleSnapshot,
    status,
    startedAt,
    endedAt,
    localDate,
    offsetMinutes,
    elapsedSeconds,
    checkpointAt,
    restDeadlineAt,
    notes,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('source_day_id')) {
      context.handle(
        _sourceDayIdMeta,
        sourceDayId.isAcceptableOrUnknown(
          data['source_day_id']!,
          _sourceDayIdMeta,
        ),
      );
    }
    if (data.containsKey('title_snapshot')) {
      context.handle(
        _titleSnapshotMeta,
        titleSnapshot.isAcceptableOrUnknown(
          data['title_snapshot']!,
          _titleSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_titleSnapshotMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('elapsed_seconds')) {
      context.handle(
        _elapsedSecondsMeta,
        elapsedSeconds.isAcceptableOrUnknown(
          data['elapsed_seconds']!,
          _elapsedSecondsMeta,
        ),
      );
    }
    if (data.containsKey('checkpoint_at')) {
      context.handle(
        _checkpointAtMeta,
        checkpointAt.isAcceptableOrUnknown(
          data['checkpoint_at']!,
          _checkpointAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_checkpointAtMeta);
    }
    if (data.containsKey('rest_deadline_at')) {
      context.handle(
        _restDeadlineAtMeta,
        restDeadlineAt.isAcceptableOrUnknown(
          data['rest_deadline_at']!,
          _restDeadlineAtMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      sourceDayId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_day_id'],
      ),
      titleSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_snapshot'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ended_at'],
      ),
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      elapsedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}elapsed_seconds'],
      )!,
      checkpointAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}checkpoint_at'],
      )!,
      restDeadlineAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_deadline_at'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  WorkoutSessions createAlias(String alias) {
    return WorkoutSessions(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK ((status IN (\'active\', \'paused\') AND ended_at IS NULL) OR (status IN (\'completed\', \'canceled\') AND ended_at IS NOT NULL))',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class WorkoutSession extends DataClass implements Insertable<WorkoutSession> {
  final String? id;
  final String? sourceDayId;
  final String titleSnapshot;
  final String status;
  final int startedAt;
  final int? endedAt;
  final String localDate;
  final int offsetMinutes;
  final int elapsedSeconds;
  final int checkpointAt;
  final int? restDeadlineAt;
  final String? notes;
  final int updatedAt;
  const WorkoutSession({
    this.id,
    this.sourceDayId,
    required this.titleSnapshot,
    required this.status,
    required this.startedAt,
    this.endedAt,
    required this.localDate,
    required this.offsetMinutes,
    required this.elapsedSeconds,
    required this.checkpointAt,
    this.restDeadlineAt,
    this.notes,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    if (!nullToAbsent || sourceDayId != null) {
      map['source_day_id'] = Variable<String>(sourceDayId);
    }
    map['title_snapshot'] = Variable<String>(titleSnapshot);
    map['status'] = Variable<String>(status);
    map['started_at'] = Variable<int>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<int>(endedAt);
    }
    map['local_date'] = Variable<String>(localDate);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['elapsed_seconds'] = Variable<int>(elapsedSeconds);
    map['checkpoint_at'] = Variable<int>(checkpointAt);
    if (!nullToAbsent || restDeadlineAt != null) {
      map['rest_deadline_at'] = Variable<int>(restDeadlineAt);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  WorkoutSessionsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSessionsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      sourceDayId: sourceDayId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceDayId),
      titleSnapshot: Value(titleSnapshot),
      status: Value(status),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      localDate: Value(localDate),
      offsetMinutes: Value(offsetMinutes),
      elapsedSeconds: Value(elapsedSeconds),
      checkpointAt: Value(checkpointAt),
      restDeadlineAt: restDeadlineAt == null && nullToAbsent
          ? const Value.absent()
          : Value(restDeadlineAt),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkoutSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSession(
      id: serializer.fromJson<String?>(json['id']),
      sourceDayId: serializer.fromJson<String?>(json['source_day_id']),
      titleSnapshot: serializer.fromJson<String>(json['title_snapshot']),
      status: serializer.fromJson<String>(json['status']),
      startedAt: serializer.fromJson<int>(json['started_at']),
      endedAt: serializer.fromJson<int?>(json['ended_at']),
      localDate: serializer.fromJson<String>(json['local_date']),
      offsetMinutes: serializer.fromJson<int>(json['offset_minutes']),
      elapsedSeconds: serializer.fromJson<int>(json['elapsed_seconds']),
      checkpointAt: serializer.fromJson<int>(json['checkpoint_at']),
      restDeadlineAt: serializer.fromJson<int?>(json['rest_deadline_at']),
      notes: serializer.fromJson<String?>(json['notes']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'source_day_id': serializer.toJson<String?>(sourceDayId),
      'title_snapshot': serializer.toJson<String>(titleSnapshot),
      'status': serializer.toJson<String>(status),
      'started_at': serializer.toJson<int>(startedAt),
      'ended_at': serializer.toJson<int?>(endedAt),
      'local_date': serializer.toJson<String>(localDate),
      'offset_minutes': serializer.toJson<int>(offsetMinutes),
      'elapsed_seconds': serializer.toJson<int>(elapsedSeconds),
      'checkpoint_at': serializer.toJson<int>(checkpointAt),
      'rest_deadline_at': serializer.toJson<int?>(restDeadlineAt),
      'notes': serializer.toJson<String?>(notes),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  WorkoutSession copyWith({
    Value<String?> id = const Value.absent(),
    Value<String?> sourceDayId = const Value.absent(),
    String? titleSnapshot,
    String? status,
    int? startedAt,
    Value<int?> endedAt = const Value.absent(),
    String? localDate,
    int? offsetMinutes,
    int? elapsedSeconds,
    int? checkpointAt,
    Value<int?> restDeadlineAt = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    int? updatedAt,
  }) => WorkoutSession(
    id: id.present ? id.value : this.id,
    sourceDayId: sourceDayId.present ? sourceDayId.value : this.sourceDayId,
    titleSnapshot: titleSnapshot ?? this.titleSnapshot,
    status: status ?? this.status,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    localDate: localDate ?? this.localDate,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
    checkpointAt: checkpointAt ?? this.checkpointAt,
    restDeadlineAt: restDeadlineAt.present
        ? restDeadlineAt.value
        : this.restDeadlineAt,
    notes: notes.present ? notes.value : this.notes,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WorkoutSession copyWithCompanion(WorkoutSessionsCompanion data) {
    return WorkoutSession(
      id: data.id.present ? data.id.value : this.id,
      sourceDayId: data.sourceDayId.present
          ? data.sourceDayId.value
          : this.sourceDayId,
      titleSnapshot: data.titleSnapshot.present
          ? data.titleSnapshot.value
          : this.titleSnapshot,
      status: data.status.present ? data.status.value : this.status,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      elapsedSeconds: data.elapsedSeconds.present
          ? data.elapsedSeconds.value
          : this.elapsedSeconds,
      checkpointAt: data.checkpointAt.present
          ? data.checkpointAt.value
          : this.checkpointAt,
      restDeadlineAt: data.restDeadlineAt.present
          ? data.restDeadlineAt.value
          : this.restDeadlineAt,
      notes: data.notes.present ? data.notes.value : this.notes,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSession(')
          ..write('id: $id, ')
          ..write('sourceDayId: $sourceDayId, ')
          ..write('titleSnapshot: $titleSnapshot, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('localDate: $localDate, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('elapsedSeconds: $elapsedSeconds, ')
          ..write('checkpointAt: $checkpointAt, ')
          ..write('restDeadlineAt: $restDeadlineAt, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sourceDayId,
    titleSnapshot,
    status,
    startedAt,
    endedAt,
    localDate,
    offsetMinutes,
    elapsedSeconds,
    checkpointAt,
    restDeadlineAt,
    notes,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSession &&
          other.id == this.id &&
          other.sourceDayId == this.sourceDayId &&
          other.titleSnapshot == this.titleSnapshot &&
          other.status == this.status &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.localDate == this.localDate &&
          other.offsetMinutes == this.offsetMinutes &&
          other.elapsedSeconds == this.elapsedSeconds &&
          other.checkpointAt == this.checkpointAt &&
          other.restDeadlineAt == this.restDeadlineAt &&
          other.notes == this.notes &&
          other.updatedAt == this.updatedAt);
}

class WorkoutSessionsCompanion extends UpdateCompanion<WorkoutSession> {
  final Value<String?> id;
  final Value<String?> sourceDayId;
  final Value<String> titleSnapshot;
  final Value<String> status;
  final Value<int> startedAt;
  final Value<int?> endedAt;
  final Value<String> localDate;
  final Value<int> offsetMinutes;
  final Value<int> elapsedSeconds;
  final Value<int> checkpointAt;
  final Value<int?> restDeadlineAt;
  final Value<String?> notes;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const WorkoutSessionsCompanion({
    this.id = const Value.absent(),
    this.sourceDayId = const Value.absent(),
    this.titleSnapshot = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.localDate = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.elapsedSeconds = const Value.absent(),
    this.checkpointAt = const Value.absent(),
    this.restDeadlineAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutSessionsCompanion.insert({
    this.id = const Value.absent(),
    this.sourceDayId = const Value.absent(),
    required String titleSnapshot,
    required String status,
    required int startedAt,
    this.endedAt = const Value.absent(),
    required String localDate,
    required int offsetMinutes,
    this.elapsedSeconds = const Value.absent(),
    required int checkpointAt,
    this.restDeadlineAt = const Value.absent(),
    this.notes = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : titleSnapshot = Value(titleSnapshot),
       status = Value(status),
       startedAt = Value(startedAt),
       localDate = Value(localDate),
       offsetMinutes = Value(offsetMinutes),
       checkpointAt = Value(checkpointAt),
       updatedAt = Value(updatedAt);
  static Insertable<WorkoutSession> custom({
    Expression<String>? id,
    Expression<String>? sourceDayId,
    Expression<String>? titleSnapshot,
    Expression<String>? status,
    Expression<int>? startedAt,
    Expression<int>? endedAt,
    Expression<String>? localDate,
    Expression<int>? offsetMinutes,
    Expression<int>? elapsedSeconds,
    Expression<int>? checkpointAt,
    Expression<int>? restDeadlineAt,
    Expression<String>? notes,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceDayId != null) 'source_day_id': sourceDayId,
      if (titleSnapshot != null) 'title_snapshot': titleSnapshot,
      if (status != null) 'status': status,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (localDate != null) 'local_date': localDate,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (elapsedSeconds != null) 'elapsed_seconds': elapsedSeconds,
      if (checkpointAt != null) 'checkpoint_at': checkpointAt,
      if (restDeadlineAt != null) 'rest_deadline_at': restDeadlineAt,
      if (notes != null) 'notes': notes,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutSessionsCompanion copyWith({
    Value<String?>? id,
    Value<String?>? sourceDayId,
    Value<String>? titleSnapshot,
    Value<String>? status,
    Value<int>? startedAt,
    Value<int?>? endedAt,
    Value<String>? localDate,
    Value<int>? offsetMinutes,
    Value<int>? elapsedSeconds,
    Value<int>? checkpointAt,
    Value<int?>? restDeadlineAt,
    Value<String?>? notes,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return WorkoutSessionsCompanion(
      id: id ?? this.id,
      sourceDayId: sourceDayId ?? this.sourceDayId,
      titleSnapshot: titleSnapshot ?? this.titleSnapshot,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      localDate: localDate ?? this.localDate,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      checkpointAt: checkpointAt ?? this.checkpointAt,
      restDeadlineAt: restDeadlineAt ?? this.restDeadlineAt,
      notes: notes ?? this.notes,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sourceDayId.present) {
      map['source_day_id'] = Variable<String>(sourceDayId.value);
    }
    if (titleSnapshot.present) {
      map['title_snapshot'] = Variable<String>(titleSnapshot.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<int>(endedAt.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (elapsedSeconds.present) {
      map['elapsed_seconds'] = Variable<int>(elapsedSeconds.value);
    }
    if (checkpointAt.present) {
      map['checkpoint_at'] = Variable<int>(checkpointAt.value);
    }
    if (restDeadlineAt.present) {
      map['rest_deadline_at'] = Variable<int>(restDeadlineAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionsCompanion(')
          ..write('id: $id, ')
          ..write('sourceDayId: $sourceDayId, ')
          ..write('titleSnapshot: $titleSnapshot, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('localDate: $localDate, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('elapsedSeconds: $elapsedSeconds, ')
          ..write('checkpointAt: $checkpointAt, ')
          ..write('restDeadlineAt: $restDeadlineAt, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class SessionExercises extends Table
    with TableInfo<SessionExercises, SessionExercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  SessionExercises(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES workout_sessions(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES exercises(id) ON DELETE RESTRICT',
  );
  static const VerificationMeta _nameSnapshotMeta = const VerificationMeta(
    'nameSnapshot',
  );
  late final GeneratedColumn<String> nameSnapshot = GeneratedColumn<String>(
    'name_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _loadModeSnapshotMeta = const VerificationMeta(
    'loadModeSnapshot',
  );
  late final GeneratedColumn<String> loadModeSnapshot = GeneratedColumn<String>(
    'load_mode_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (load_mode_snapshot IN (\'external\', \'bodyweight\', \'assisted\', \'timed\', \'distance\'))',
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (position >= 0)',
  );
  static const VerificationMeta _targetsJsonMeta = const VerificationMeta(
    'targetsJson',
  );
  late final GeneratedColumn<String> targetsJson = GeneratedColumn<String>(
    'targets_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    exerciseId,
    nameSnapshot,
    loadModeSnapshot,
    position,
    targetsJson,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionExercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('name_snapshot')) {
      context.handle(
        _nameSnapshotMeta,
        nameSnapshot.isAcceptableOrUnknown(
          data['name_snapshot']!,
          _nameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nameSnapshotMeta);
    }
    if (data.containsKey('load_mode_snapshot')) {
      context.handle(
        _loadModeSnapshotMeta,
        loadModeSnapshot.isAcceptableOrUnknown(
          data['load_mode_snapshot']!,
          _loadModeSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_loadModeSnapshotMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('targets_json')) {
      context.handle(
        _targetsJsonMeta,
        targetsJson.isAcceptableOrUnknown(
          data['targets_json']!,
          _targetsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetsJsonMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {sessionId, position},
  ];
  @override
  SessionExercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionExercise(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      nameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_snapshot'],
      )!,
      loadModeSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}load_mode_snapshot'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      targetsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}targets_json'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  SessionExercises createAlias(String alias) {
    return SessionExercises(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE (session_id, position)'];
  @override
  bool get dontWriteConstraints => true;
}

class SessionExercise extends DataClass implements Insertable<SessionExercise> {
  final String? id;
  final String sessionId;
  final String exerciseId;
  final String nameSnapshot;
  final String loadModeSnapshot;
  final int position;
  final String targetsJson;
  final String? notes;
  const SessionExercise({
    this.id,
    required this.sessionId,
    required this.exerciseId,
    required this.nameSnapshot,
    required this.loadModeSnapshot,
    required this.position,
    required this.targetsJson,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['session_id'] = Variable<String>(sessionId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['name_snapshot'] = Variable<String>(nameSnapshot);
    map['load_mode_snapshot'] = Variable<String>(loadModeSnapshot);
    map['position'] = Variable<int>(position);
    map['targets_json'] = Variable<String>(targetsJson);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  SessionExercisesCompanion toCompanion(bool nullToAbsent) {
    return SessionExercisesCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      sessionId: Value(sessionId),
      exerciseId: Value(exerciseId),
      nameSnapshot: Value(nameSnapshot),
      loadModeSnapshot: Value(loadModeSnapshot),
      position: Value(position),
      targetsJson: Value(targetsJson),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory SessionExercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionExercise(
      id: serializer.fromJson<String?>(json['id']),
      sessionId: serializer.fromJson<String>(json['session_id']),
      exerciseId: serializer.fromJson<String>(json['exercise_id']),
      nameSnapshot: serializer.fromJson<String>(json['name_snapshot']),
      loadModeSnapshot: serializer.fromJson<String>(json['load_mode_snapshot']),
      position: serializer.fromJson<int>(json['position']),
      targetsJson: serializer.fromJson<String>(json['targets_json']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'session_id': serializer.toJson<String>(sessionId),
      'exercise_id': serializer.toJson<String>(exerciseId),
      'name_snapshot': serializer.toJson<String>(nameSnapshot),
      'load_mode_snapshot': serializer.toJson<String>(loadModeSnapshot),
      'position': serializer.toJson<int>(position),
      'targets_json': serializer.toJson<String>(targetsJson),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  SessionExercise copyWith({
    Value<String?> id = const Value.absent(),
    String? sessionId,
    String? exerciseId,
    String? nameSnapshot,
    String? loadModeSnapshot,
    int? position,
    String? targetsJson,
    Value<String?> notes = const Value.absent(),
  }) => SessionExercise(
    id: id.present ? id.value : this.id,
    sessionId: sessionId ?? this.sessionId,
    exerciseId: exerciseId ?? this.exerciseId,
    nameSnapshot: nameSnapshot ?? this.nameSnapshot,
    loadModeSnapshot: loadModeSnapshot ?? this.loadModeSnapshot,
    position: position ?? this.position,
    targetsJson: targetsJson ?? this.targetsJson,
    notes: notes.present ? notes.value : this.notes,
  );
  SessionExercise copyWithCompanion(SessionExercisesCompanion data) {
    return SessionExercise(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      nameSnapshot: data.nameSnapshot.present
          ? data.nameSnapshot.value
          : this.nameSnapshot,
      loadModeSnapshot: data.loadModeSnapshot.present
          ? data.loadModeSnapshot.value
          : this.loadModeSnapshot,
      position: data.position.present ? data.position.value : this.position,
      targetsJson: data.targetsJson.present
          ? data.targetsJson.value
          : this.targetsJson,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionExercise(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('nameSnapshot: $nameSnapshot, ')
          ..write('loadModeSnapshot: $loadModeSnapshot, ')
          ..write('position: $position, ')
          ..write('targetsJson: $targetsJson, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    exerciseId,
    nameSnapshot,
    loadModeSnapshot,
    position,
    targetsJson,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionExercise &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.exerciseId == this.exerciseId &&
          other.nameSnapshot == this.nameSnapshot &&
          other.loadModeSnapshot == this.loadModeSnapshot &&
          other.position == this.position &&
          other.targetsJson == this.targetsJson &&
          other.notes == this.notes);
}

class SessionExercisesCompanion extends UpdateCompanion<SessionExercise> {
  final Value<String?> id;
  final Value<String> sessionId;
  final Value<String> exerciseId;
  final Value<String> nameSnapshot;
  final Value<String> loadModeSnapshot;
  final Value<int> position;
  final Value<String> targetsJson;
  final Value<String?> notes;
  final Value<int> rowid;
  const SessionExercisesCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.nameSnapshot = const Value.absent(),
    this.loadModeSnapshot = const Value.absent(),
    this.position = const Value.absent(),
    this.targetsJson = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionExercisesCompanion.insert({
    this.id = const Value.absent(),
    required String sessionId,
    required String exerciseId,
    required String nameSnapshot,
    required String loadModeSnapshot,
    required int position,
    required String targetsJson,
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : sessionId = Value(sessionId),
       exerciseId = Value(exerciseId),
       nameSnapshot = Value(nameSnapshot),
       loadModeSnapshot = Value(loadModeSnapshot),
       position = Value(position),
       targetsJson = Value(targetsJson);
  static Insertable<SessionExercise> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? exerciseId,
    Expression<String>? nameSnapshot,
    Expression<String>? loadModeSnapshot,
    Expression<int>? position,
    Expression<String>? targetsJson,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (nameSnapshot != null) 'name_snapshot': nameSnapshot,
      if (loadModeSnapshot != null) 'load_mode_snapshot': loadModeSnapshot,
      if (position != null) 'position': position,
      if (targetsJson != null) 'targets_json': targetsJson,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionExercisesCompanion copyWith({
    Value<String?>? id,
    Value<String>? sessionId,
    Value<String>? exerciseId,
    Value<String>? nameSnapshot,
    Value<String>? loadModeSnapshot,
    Value<int>? position,
    Value<String>? targetsJson,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return SessionExercisesCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      exerciseId: exerciseId ?? this.exerciseId,
      nameSnapshot: nameSnapshot ?? this.nameSnapshot,
      loadModeSnapshot: loadModeSnapshot ?? this.loadModeSnapshot,
      position: position ?? this.position,
      targetsJson: targetsJson ?? this.targetsJson,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (nameSnapshot.present) {
      map['name_snapshot'] = Variable<String>(nameSnapshot.value);
    }
    if (loadModeSnapshot.present) {
      map['load_mode_snapshot'] = Variable<String>(loadModeSnapshot.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (targetsJson.present) {
      map['targets_json'] = Variable<String>(targetsJson.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionExercisesCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('nameSnapshot: $nameSnapshot, ')
          ..write('loadModeSnapshot: $loadModeSnapshot, ')
          ..write('position: $position, ')
          ..write('targetsJson: $targetsJson, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class WorkoutSets extends Table with TableInfo<WorkoutSets, WorkoutSet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  WorkoutSets(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _sessionExerciseIdMeta = const VerificationMeta(
    'sessionExerciseId',
  );
  late final GeneratedColumn<String> sessionExerciseId =
      GeneratedColumn<String>(
        'session_exercise_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL REFERENCES session_exercises(id) ON DELETE CASCADE',
      );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (position >= 0)',
  );
  static const VerificationMeta _setTypeMeta = const VerificationMeta(
    'setType',
  );
  late final GeneratedColumn<String> setType = GeneratedColumn<String>(
    'set_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (set_type IN (\'warmup\', \'working\', \'drop\'))',
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (weight_kg >= 0)',
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (reps > 0)',
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (duration_seconds >= 0)',
  );
  static const VerificationMeta _distanceMMeta = const VerificationMeta(
    'distanceM',
  );
  late final GeneratedColumn<double> distanceM = GeneratedColumn<double>(
    'distance_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (distance_m >= 0)',
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  late final GeneratedColumn<int> completed = GeneratedColumn<int>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (completed IN (0, 1))',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _performedAtMeta = const VerificationMeta(
    'performedAt',
  );
  late final GeneratedColumn<int> performedAt = GeneratedColumn<int>(
    'performed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionExerciseId,
    position,
    setType,
    weightKg,
    reps,
    durationSeconds,
    distanceM,
    completed,
    performedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_exercise_id')) {
      context.handle(
        _sessionExerciseIdMeta,
        sessionExerciseId.isAcceptableOrUnknown(
          data['session_exercise_id']!,
          _sessionExerciseIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionExerciseIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('set_type')) {
      context.handle(
        _setTypeMeta,
        setType.isAcceptableOrUnknown(data['set_type']!, _setTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_setTypeMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('distance_m')) {
      context.handle(
        _distanceMMeta,
        distanceM.isAcceptableOrUnknown(data['distance_m']!, _distanceMMeta),
      );
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    }
    if (data.containsKey('performed_at')) {
      context.handle(
        _performedAtMeta,
        performedAt.isAcceptableOrUnknown(
          data['performed_at']!,
          _performedAtMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {sessionExerciseId, position},
  ];
  @override
  WorkoutSet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      sessionExerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_exercise_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      setType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_type'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      ),
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      ),
      distanceM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_m'],
      ),
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed'],
      )!,
      performedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}performed_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  WorkoutSets createAlias(String alias) {
    return WorkoutSets(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'UNIQUE (session_exercise_id, position)',
    'CHECK (completed = 0 OR performed_at IS NOT NULL)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class WorkoutSet extends DataClass implements Insertable<WorkoutSet> {
  final String? id;
  final String sessionExerciseId;
  final int position;
  final String setType;
  final double? weightKg;
  final int? reps;
  final int? durationSeconds;
  final double? distanceM;
  final int completed;
  final int? performedAt;
  final int updatedAt;
  const WorkoutSet({
    this.id,
    required this.sessionExerciseId,
    required this.position,
    required this.setType,
    this.weightKg,
    this.reps,
    this.durationSeconds,
    this.distanceM,
    required this.completed,
    this.performedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['session_exercise_id'] = Variable<String>(sessionExerciseId);
    map['position'] = Variable<int>(position);
    map['set_type'] = Variable<String>(setType);
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || reps != null) {
      map['reps'] = Variable<int>(reps);
    }
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    if (!nullToAbsent || distanceM != null) {
      map['distance_m'] = Variable<double>(distanceM);
    }
    map['completed'] = Variable<int>(completed);
    if (!nullToAbsent || performedAt != null) {
      map['performed_at'] = Variable<int>(performedAt);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  WorkoutSetsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSetsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      sessionExerciseId: Value(sessionExerciseId),
      position: Value(position),
      setType: Value(setType),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      reps: reps == null && nullToAbsent ? const Value.absent() : Value(reps),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      distanceM: distanceM == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceM),
      completed: Value(completed),
      performedAt: performedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(performedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkoutSet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSet(
      id: serializer.fromJson<String?>(json['id']),
      sessionExerciseId: serializer.fromJson<String>(
        json['session_exercise_id'],
      ),
      position: serializer.fromJson<int>(json['position']),
      setType: serializer.fromJson<String>(json['set_type']),
      weightKg: serializer.fromJson<double?>(json['weight_kg']),
      reps: serializer.fromJson<int?>(json['reps']),
      durationSeconds: serializer.fromJson<int?>(json['duration_seconds']),
      distanceM: serializer.fromJson<double?>(json['distance_m']),
      completed: serializer.fromJson<int>(json['completed']),
      performedAt: serializer.fromJson<int?>(json['performed_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'session_exercise_id': serializer.toJson<String>(sessionExerciseId),
      'position': serializer.toJson<int>(position),
      'set_type': serializer.toJson<String>(setType),
      'weight_kg': serializer.toJson<double?>(weightKg),
      'reps': serializer.toJson<int?>(reps),
      'duration_seconds': serializer.toJson<int?>(durationSeconds),
      'distance_m': serializer.toJson<double?>(distanceM),
      'completed': serializer.toJson<int>(completed),
      'performed_at': serializer.toJson<int?>(performedAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  WorkoutSet copyWith({
    Value<String?> id = const Value.absent(),
    String? sessionExerciseId,
    int? position,
    String? setType,
    Value<double?> weightKg = const Value.absent(),
    Value<int?> reps = const Value.absent(),
    Value<int?> durationSeconds = const Value.absent(),
    Value<double?> distanceM = const Value.absent(),
    int? completed,
    Value<int?> performedAt = const Value.absent(),
    int? updatedAt,
  }) => WorkoutSet(
    id: id.present ? id.value : this.id,
    sessionExerciseId: sessionExerciseId ?? this.sessionExerciseId,
    position: position ?? this.position,
    setType: setType ?? this.setType,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    reps: reps.present ? reps.value : this.reps,
    durationSeconds: durationSeconds.present
        ? durationSeconds.value
        : this.durationSeconds,
    distanceM: distanceM.present ? distanceM.value : this.distanceM,
    completed: completed ?? this.completed,
    performedAt: performedAt.present ? performedAt.value : this.performedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WorkoutSet copyWithCompanion(WorkoutSetsCompanion data) {
    return WorkoutSet(
      id: data.id.present ? data.id.value : this.id,
      sessionExerciseId: data.sessionExerciseId.present
          ? data.sessionExerciseId.value
          : this.sessionExerciseId,
      position: data.position.present ? data.position.value : this.position,
      setType: data.setType.present ? data.setType.value : this.setType,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      reps: data.reps.present ? data.reps.value : this.reps,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      distanceM: data.distanceM.present ? data.distanceM.value : this.distanceM,
      completed: data.completed.present ? data.completed.value : this.completed,
      performedAt: data.performedAt.present
          ? data.performedAt.value
          : this.performedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSet(')
          ..write('id: $id, ')
          ..write('sessionExerciseId: $sessionExerciseId, ')
          ..write('position: $position, ')
          ..write('setType: $setType, ')
          ..write('weightKg: $weightKg, ')
          ..write('reps: $reps, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('distanceM: $distanceM, ')
          ..write('completed: $completed, ')
          ..write('performedAt: $performedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionExerciseId,
    position,
    setType,
    weightKg,
    reps,
    durationSeconds,
    distanceM,
    completed,
    performedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSet &&
          other.id == this.id &&
          other.sessionExerciseId == this.sessionExerciseId &&
          other.position == this.position &&
          other.setType == this.setType &&
          other.weightKg == this.weightKg &&
          other.reps == this.reps &&
          other.durationSeconds == this.durationSeconds &&
          other.distanceM == this.distanceM &&
          other.completed == this.completed &&
          other.performedAt == this.performedAt &&
          other.updatedAt == this.updatedAt);
}

class WorkoutSetsCompanion extends UpdateCompanion<WorkoutSet> {
  final Value<String?> id;
  final Value<String> sessionExerciseId;
  final Value<int> position;
  final Value<String> setType;
  final Value<double?> weightKg;
  final Value<int?> reps;
  final Value<int?> durationSeconds;
  final Value<double?> distanceM;
  final Value<int> completed;
  final Value<int?> performedAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const WorkoutSetsCompanion({
    this.id = const Value.absent(),
    this.sessionExerciseId = const Value.absent(),
    this.position = const Value.absent(),
    this.setType = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.reps = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.completed = const Value.absent(),
    this.performedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutSetsCompanion.insert({
    this.id = const Value.absent(),
    required String sessionExerciseId,
    required int position,
    required String setType,
    this.weightKg = const Value.absent(),
    this.reps = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.completed = const Value.absent(),
    this.performedAt = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : sessionExerciseId = Value(sessionExerciseId),
       position = Value(position),
       setType = Value(setType),
       updatedAt = Value(updatedAt);
  static Insertable<WorkoutSet> custom({
    Expression<String>? id,
    Expression<String>? sessionExerciseId,
    Expression<int>? position,
    Expression<String>? setType,
    Expression<double>? weightKg,
    Expression<int>? reps,
    Expression<int>? durationSeconds,
    Expression<double>? distanceM,
    Expression<int>? completed,
    Expression<int>? performedAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionExerciseId != null) 'session_exercise_id': sessionExerciseId,
      if (position != null) 'position': position,
      if (setType != null) 'set_type': setType,
      if (weightKg != null) 'weight_kg': weightKg,
      if (reps != null) 'reps': reps,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (distanceM != null) 'distance_m': distanceM,
      if (completed != null) 'completed': completed,
      if (performedAt != null) 'performed_at': performedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutSetsCompanion copyWith({
    Value<String?>? id,
    Value<String>? sessionExerciseId,
    Value<int>? position,
    Value<String>? setType,
    Value<double?>? weightKg,
    Value<int?>? reps,
    Value<int?>? durationSeconds,
    Value<double?>? distanceM,
    Value<int>? completed,
    Value<int?>? performedAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return WorkoutSetsCompanion(
      id: id ?? this.id,
      sessionExerciseId: sessionExerciseId ?? this.sessionExerciseId,
      position: position ?? this.position,
      setType: setType ?? this.setType,
      weightKg: weightKg ?? this.weightKg,
      reps: reps ?? this.reps,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      distanceM: distanceM ?? this.distanceM,
      completed: completed ?? this.completed,
      performedAt: performedAt ?? this.performedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionExerciseId.present) {
      map['session_exercise_id'] = Variable<String>(sessionExerciseId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (setType.present) {
      map['set_type'] = Variable<String>(setType.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (distanceM.present) {
      map['distance_m'] = Variable<double>(distanceM.value);
    }
    if (completed.present) {
      map['completed'] = Variable<int>(completed.value);
    }
    if (performedAt.present) {
      map['performed_at'] = Variable<int>(performedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSetsCompanion(')
          ..write('id: $id, ')
          ..write('sessionExerciseId: $sessionExerciseId, ')
          ..write('position: $position, ')
          ..write('setType: $setType, ')
          ..write('weightKg: $weightKg, ')
          ..write('reps: $reps, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('distanceM: $distanceM, ')
          ..write('completed: $completed, ')
          ..write('performedAt: $performedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class PersonalRecords extends Table
    with TableInfo<PersonalRecords, PersonalRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  PersonalRecords(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES exercises(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _metricMeta = const VerificationMeta('metric');
  late final GeneratedColumn<String> metric = GeneratedColumn<String>(
    'metric',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (metric IN (\'load\', \'volume\', \'e1rm\'))',
  );
  static const VerificationMeta _setIdMeta = const VerificationMeta('setId');
  late final GeneratedColumn<String> setId = GeneratedColumn<String>(
    'set_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES workout_sets(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (value >= 0)',
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    exerciseId,
    metric,
    setId,
    value,
    recordedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'personal_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<PersonalRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('metric')) {
      context.handle(
        _metricMeta,
        metric.isAcceptableOrUnknown(data['metric']!, _metricMeta),
      );
    } else if (isInserting) {
      context.missing(_metricMeta);
    }
    if (data.containsKey('set_id')) {
      context.handle(
        _setIdMeta,
        setId.isAcceptableOrUnknown(data['set_id']!, _setIdMeta),
      );
    } else if (isInserting) {
      context.missing(_setIdMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {exerciseId, metric};
  @override
  PersonalRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonalRecord(
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      metric: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metric'],
      )!,
      setId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_id'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_at'],
      )!,
    );
  }

  @override
  PersonalRecords createAlias(String alias) {
    return PersonalRecords(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (exercise_id, metric)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class PersonalRecord extends DataClass implements Insertable<PersonalRecord> {
  final String exerciseId;
  final String metric;
  final String setId;
  final double value;
  final int recordedAt;
  const PersonalRecord({
    required this.exerciseId,
    required this.metric,
    required this.setId,
    required this.value,
    required this.recordedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['exercise_id'] = Variable<String>(exerciseId);
    map['metric'] = Variable<String>(metric);
    map['set_id'] = Variable<String>(setId);
    map['value'] = Variable<double>(value);
    map['recorded_at'] = Variable<int>(recordedAt);
    return map;
  }

  PersonalRecordsCompanion toCompanion(bool nullToAbsent) {
    return PersonalRecordsCompanion(
      exerciseId: Value(exerciseId),
      metric: Value(metric),
      setId: Value(setId),
      value: Value(value),
      recordedAt: Value(recordedAt),
    );
  }

  factory PersonalRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonalRecord(
      exerciseId: serializer.fromJson<String>(json['exercise_id']),
      metric: serializer.fromJson<String>(json['metric']),
      setId: serializer.fromJson<String>(json['set_id']),
      value: serializer.fromJson<double>(json['value']),
      recordedAt: serializer.fromJson<int>(json['recorded_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'exercise_id': serializer.toJson<String>(exerciseId),
      'metric': serializer.toJson<String>(metric),
      'set_id': serializer.toJson<String>(setId),
      'value': serializer.toJson<double>(value),
      'recorded_at': serializer.toJson<int>(recordedAt),
    };
  }

  PersonalRecord copyWith({
    String? exerciseId,
    String? metric,
    String? setId,
    double? value,
    int? recordedAt,
  }) => PersonalRecord(
    exerciseId: exerciseId ?? this.exerciseId,
    metric: metric ?? this.metric,
    setId: setId ?? this.setId,
    value: value ?? this.value,
    recordedAt: recordedAt ?? this.recordedAt,
  );
  PersonalRecord copyWithCompanion(PersonalRecordsCompanion data) {
    return PersonalRecord(
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      metric: data.metric.present ? data.metric.value : this.metric,
      setId: data.setId.present ? data.setId.value : this.setId,
      value: data.value.present ? data.value.value : this.value,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersonalRecord(')
          ..write('exerciseId: $exerciseId, ')
          ..write('metric: $metric, ')
          ..write('setId: $setId, ')
          ..write('value: $value, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(exerciseId, metric, setId, value, recordedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonalRecord &&
          other.exerciseId == this.exerciseId &&
          other.metric == this.metric &&
          other.setId == this.setId &&
          other.value == this.value &&
          other.recordedAt == this.recordedAt);
}

class PersonalRecordsCompanion extends UpdateCompanion<PersonalRecord> {
  final Value<String> exerciseId;
  final Value<String> metric;
  final Value<String> setId;
  final Value<double> value;
  final Value<int> recordedAt;
  final Value<int> rowid;
  const PersonalRecordsCompanion({
    this.exerciseId = const Value.absent(),
    this.metric = const Value.absent(),
    this.setId = const Value.absent(),
    this.value = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PersonalRecordsCompanion.insert({
    required String exerciseId,
    required String metric,
    required String setId,
    required double value,
    required int recordedAt,
    this.rowid = const Value.absent(),
  }) : exerciseId = Value(exerciseId),
       metric = Value(metric),
       setId = Value(setId),
       value = Value(value),
       recordedAt = Value(recordedAt);
  static Insertable<PersonalRecord> custom({
    Expression<String>? exerciseId,
    Expression<String>? metric,
    Expression<String>? setId,
    Expression<double>? value,
    Expression<int>? recordedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (metric != null) 'metric': metric,
      if (setId != null) 'set_id': setId,
      if (value != null) 'value': value,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PersonalRecordsCompanion copyWith({
    Value<String>? exerciseId,
    Value<String>? metric,
    Value<String>? setId,
    Value<double>? value,
    Value<int>? recordedAt,
    Value<int>? rowid,
  }) {
    return PersonalRecordsCompanion(
      exerciseId: exerciseId ?? this.exerciseId,
      metric: metric ?? this.metric,
      setId: setId ?? this.setId,
      value: value ?? this.value,
      recordedAt: recordedAt ?? this.recordedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (metric.present) {
      map['metric'] = Variable<String>(metric.value);
    }
    if (setId.present) {
      map['set_id'] = Variable<String>(setId.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonalRecordsCompanion(')
          ..write('exerciseId: $exerciseId, ')
          ..write('metric: $metric, ')
          ..write('setId: $setId, ')
          ..write('value: $value, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class BodyMeasurements extends Table
    with TableInfo<BodyMeasurements, BodyMeasurement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  BodyMeasurements(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _measuredAtMeta = const VerificationMeta(
    'measuredAt',
  );
  late final GeneratedColumn<int> measuredAt = GeneratedColumn<int>(
    'measured_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (weight_kg > 0)',
  );
  static const VerificationMeta _waistCmMeta = const VerificationMeta(
    'waistCm',
  );
  late final GeneratedColumn<double> waistCm = GeneratedColumn<double>(
    'waist_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (waist_cm > 0)',
  );
  static const VerificationMeta _chestCmMeta = const VerificationMeta(
    'chestCm',
  );
  late final GeneratedColumn<double> chestCm = GeneratedColumn<double>(
    'chest_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (chest_cm > 0)',
  );
  static const VerificationMeta _hipsCmMeta = const VerificationMeta('hipsCm');
  late final GeneratedColumn<double> hipsCm = GeneratedColumn<double>(
    'hips_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (hips_cm > 0)',
  );
  static const VerificationMeta _armCmMeta = const VerificationMeta('armCm');
  late final GeneratedColumn<double> armCm = GeneratedColumn<double>(
    'arm_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (arm_cm > 0)',
  );
  static const VerificationMeta _thighCmMeta = const VerificationMeta(
    'thighCm',
  );
  late final GeneratedColumn<double> thighCm = GeneratedColumn<double>(
    'thigh_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (thigh_cm > 0)',
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    measuredAt,
    localDate,
    offsetMinutes,
    weightKg,
    waistCm,
    chestCm,
    hipsCm,
    armCm,
    thighCm,
    note,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'body_measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<BodyMeasurement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('measured_at')) {
      context.handle(
        _measuredAtMeta,
        measuredAt.isAcceptableOrUnknown(data['measured_at']!, _measuredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_measuredAtMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('waist_cm')) {
      context.handle(
        _waistCmMeta,
        waistCm.isAcceptableOrUnknown(data['waist_cm']!, _waistCmMeta),
      );
    }
    if (data.containsKey('chest_cm')) {
      context.handle(
        _chestCmMeta,
        chestCm.isAcceptableOrUnknown(data['chest_cm']!, _chestCmMeta),
      );
    }
    if (data.containsKey('hips_cm')) {
      context.handle(
        _hipsCmMeta,
        hipsCm.isAcceptableOrUnknown(data['hips_cm']!, _hipsCmMeta),
      );
    }
    if (data.containsKey('arm_cm')) {
      context.handle(
        _armCmMeta,
        armCm.isAcceptableOrUnknown(data['arm_cm']!, _armCmMeta),
      );
    }
    if (data.containsKey('thigh_cm')) {
      context.handle(
        _thighCmMeta,
        thighCm.isAcceptableOrUnknown(data['thigh_cm']!, _thighCmMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BodyMeasurement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BodyMeasurement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      measuredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}measured_at'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      waistCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}waist_cm'],
      ),
      chestCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}chest_cm'],
      ),
      hipsCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hips_cm'],
      ),
      armCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}arm_cm'],
      ),
      thighCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}thigh_cm'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  BodyMeasurements createAlias(String alias) {
    return BodyMeasurements(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK (weight_kg IS NOT NULL OR waist_cm IS NOT NULL OR chest_cm IS NOT NULL OR hips_cm IS NOT NULL OR arm_cm IS NOT NULL OR thigh_cm IS NOT NULL)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class BodyMeasurement extends DataClass implements Insertable<BodyMeasurement> {
  final String? id;
  final int measuredAt;
  final String localDate;
  final int offsetMinutes;
  final double? weightKg;
  final double? waistCm;
  final double? chestCm;
  final double? hipsCm;
  final double? armCm;
  final double? thighCm;
  final String? note;
  final int updatedAt;
  const BodyMeasurement({
    this.id,
    required this.measuredAt,
    required this.localDate,
    required this.offsetMinutes,
    this.weightKg,
    this.waistCm,
    this.chestCm,
    this.hipsCm,
    this.armCm,
    this.thighCm,
    this.note,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['measured_at'] = Variable<int>(measuredAt);
    map['local_date'] = Variable<String>(localDate);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || waistCm != null) {
      map['waist_cm'] = Variable<double>(waistCm);
    }
    if (!nullToAbsent || chestCm != null) {
      map['chest_cm'] = Variable<double>(chestCm);
    }
    if (!nullToAbsent || hipsCm != null) {
      map['hips_cm'] = Variable<double>(hipsCm);
    }
    if (!nullToAbsent || armCm != null) {
      map['arm_cm'] = Variable<double>(armCm);
    }
    if (!nullToAbsent || thighCm != null) {
      map['thigh_cm'] = Variable<double>(thighCm);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  BodyMeasurementsCompanion toCompanion(bool nullToAbsent) {
    return BodyMeasurementsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      measuredAt: Value(measuredAt),
      localDate: Value(localDate),
      offsetMinutes: Value(offsetMinutes),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      waistCm: waistCm == null && nullToAbsent
          ? const Value.absent()
          : Value(waistCm),
      chestCm: chestCm == null && nullToAbsent
          ? const Value.absent()
          : Value(chestCm),
      hipsCm: hipsCm == null && nullToAbsent
          ? const Value.absent()
          : Value(hipsCm),
      armCm: armCm == null && nullToAbsent
          ? const Value.absent()
          : Value(armCm),
      thighCm: thighCm == null && nullToAbsent
          ? const Value.absent()
          : Value(thighCm),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      updatedAt: Value(updatedAt),
    );
  }

  factory BodyMeasurement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BodyMeasurement(
      id: serializer.fromJson<String?>(json['id']),
      measuredAt: serializer.fromJson<int>(json['measured_at']),
      localDate: serializer.fromJson<String>(json['local_date']),
      offsetMinutes: serializer.fromJson<int>(json['offset_minutes']),
      weightKg: serializer.fromJson<double?>(json['weight_kg']),
      waistCm: serializer.fromJson<double?>(json['waist_cm']),
      chestCm: serializer.fromJson<double?>(json['chest_cm']),
      hipsCm: serializer.fromJson<double?>(json['hips_cm']),
      armCm: serializer.fromJson<double?>(json['arm_cm']),
      thighCm: serializer.fromJson<double?>(json['thigh_cm']),
      note: serializer.fromJson<String?>(json['note']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'measured_at': serializer.toJson<int>(measuredAt),
      'local_date': serializer.toJson<String>(localDate),
      'offset_minutes': serializer.toJson<int>(offsetMinutes),
      'weight_kg': serializer.toJson<double?>(weightKg),
      'waist_cm': serializer.toJson<double?>(waistCm),
      'chest_cm': serializer.toJson<double?>(chestCm),
      'hips_cm': serializer.toJson<double?>(hipsCm),
      'arm_cm': serializer.toJson<double?>(armCm),
      'thigh_cm': serializer.toJson<double?>(thighCm),
      'note': serializer.toJson<String?>(note),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  BodyMeasurement copyWith({
    Value<String?> id = const Value.absent(),
    int? measuredAt,
    String? localDate,
    int? offsetMinutes,
    Value<double?> weightKg = const Value.absent(),
    Value<double?> waistCm = const Value.absent(),
    Value<double?> chestCm = const Value.absent(),
    Value<double?> hipsCm = const Value.absent(),
    Value<double?> armCm = const Value.absent(),
    Value<double?> thighCm = const Value.absent(),
    Value<String?> note = const Value.absent(),
    int? updatedAt,
  }) => BodyMeasurement(
    id: id.present ? id.value : this.id,
    measuredAt: measuredAt ?? this.measuredAt,
    localDate: localDate ?? this.localDate,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    waistCm: waistCm.present ? waistCm.value : this.waistCm,
    chestCm: chestCm.present ? chestCm.value : this.chestCm,
    hipsCm: hipsCm.present ? hipsCm.value : this.hipsCm,
    armCm: armCm.present ? armCm.value : this.armCm,
    thighCm: thighCm.present ? thighCm.value : this.thighCm,
    note: note.present ? note.value : this.note,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BodyMeasurement copyWithCompanion(BodyMeasurementsCompanion data) {
    return BodyMeasurement(
      id: data.id.present ? data.id.value : this.id,
      measuredAt: data.measuredAt.present
          ? data.measuredAt.value
          : this.measuredAt,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      waistCm: data.waistCm.present ? data.waistCm.value : this.waistCm,
      chestCm: data.chestCm.present ? data.chestCm.value : this.chestCm,
      hipsCm: data.hipsCm.present ? data.hipsCm.value : this.hipsCm,
      armCm: data.armCm.present ? data.armCm.value : this.armCm,
      thighCm: data.thighCm.present ? data.thighCm.value : this.thighCm,
      note: data.note.present ? data.note.value : this.note,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BodyMeasurement(')
          ..write('id: $id, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('localDate: $localDate, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('weightKg: $weightKg, ')
          ..write('waistCm: $waistCm, ')
          ..write('chestCm: $chestCm, ')
          ..write('hipsCm: $hipsCm, ')
          ..write('armCm: $armCm, ')
          ..write('thighCm: $thighCm, ')
          ..write('note: $note, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    measuredAt,
    localDate,
    offsetMinutes,
    weightKg,
    waistCm,
    chestCm,
    hipsCm,
    armCm,
    thighCm,
    note,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BodyMeasurement &&
          other.id == this.id &&
          other.measuredAt == this.measuredAt &&
          other.localDate == this.localDate &&
          other.offsetMinutes == this.offsetMinutes &&
          other.weightKg == this.weightKg &&
          other.waistCm == this.waistCm &&
          other.chestCm == this.chestCm &&
          other.hipsCm == this.hipsCm &&
          other.armCm == this.armCm &&
          other.thighCm == this.thighCm &&
          other.note == this.note &&
          other.updatedAt == this.updatedAt);
}

class BodyMeasurementsCompanion extends UpdateCompanion<BodyMeasurement> {
  final Value<String?> id;
  final Value<int> measuredAt;
  final Value<String> localDate;
  final Value<int> offsetMinutes;
  final Value<double?> weightKg;
  final Value<double?> waistCm;
  final Value<double?> chestCm;
  final Value<double?> hipsCm;
  final Value<double?> armCm;
  final Value<double?> thighCm;
  final Value<String?> note;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const BodyMeasurementsCompanion({
    this.id = const Value.absent(),
    this.measuredAt = const Value.absent(),
    this.localDate = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.waistCm = const Value.absent(),
    this.chestCm = const Value.absent(),
    this.hipsCm = const Value.absent(),
    this.armCm = const Value.absent(),
    this.thighCm = const Value.absent(),
    this.note = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BodyMeasurementsCompanion.insert({
    this.id = const Value.absent(),
    required int measuredAt,
    required String localDate,
    required int offsetMinutes,
    this.weightKg = const Value.absent(),
    this.waistCm = const Value.absent(),
    this.chestCm = const Value.absent(),
    this.hipsCm = const Value.absent(),
    this.armCm = const Value.absent(),
    this.thighCm = const Value.absent(),
    this.note = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : measuredAt = Value(measuredAt),
       localDate = Value(localDate),
       offsetMinutes = Value(offsetMinutes),
       updatedAt = Value(updatedAt);
  static Insertable<BodyMeasurement> custom({
    Expression<String>? id,
    Expression<int>? measuredAt,
    Expression<String>? localDate,
    Expression<int>? offsetMinutes,
    Expression<double>? weightKg,
    Expression<double>? waistCm,
    Expression<double>? chestCm,
    Expression<double>? hipsCm,
    Expression<double>? armCm,
    Expression<double>? thighCm,
    Expression<String>? note,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (measuredAt != null) 'measured_at': measuredAt,
      if (localDate != null) 'local_date': localDate,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (weightKg != null) 'weight_kg': weightKg,
      if (waistCm != null) 'waist_cm': waistCm,
      if (chestCm != null) 'chest_cm': chestCm,
      if (hipsCm != null) 'hips_cm': hipsCm,
      if (armCm != null) 'arm_cm': armCm,
      if (thighCm != null) 'thigh_cm': thighCm,
      if (note != null) 'note': note,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BodyMeasurementsCompanion copyWith({
    Value<String?>? id,
    Value<int>? measuredAt,
    Value<String>? localDate,
    Value<int>? offsetMinutes,
    Value<double?>? weightKg,
    Value<double?>? waistCm,
    Value<double?>? chestCm,
    Value<double?>? hipsCm,
    Value<double?>? armCm,
    Value<double?>? thighCm,
    Value<String?>? note,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return BodyMeasurementsCompanion(
      id: id ?? this.id,
      measuredAt: measuredAt ?? this.measuredAt,
      localDate: localDate ?? this.localDate,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      weightKg: weightKg ?? this.weightKg,
      waistCm: waistCm ?? this.waistCm,
      chestCm: chestCm ?? this.chestCm,
      hipsCm: hipsCm ?? this.hipsCm,
      armCm: armCm ?? this.armCm,
      thighCm: thighCm ?? this.thighCm,
      note: note ?? this.note,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (measuredAt.present) {
      map['measured_at'] = Variable<int>(measuredAt.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (waistCm.present) {
      map['waist_cm'] = Variable<double>(waistCm.value);
    }
    if (chestCm.present) {
      map['chest_cm'] = Variable<double>(chestCm.value);
    }
    if (hipsCm.present) {
      map['hips_cm'] = Variable<double>(hipsCm.value);
    }
    if (armCm.present) {
      map['arm_cm'] = Variable<double>(armCm.value);
    }
    if (thighCm.present) {
      map['thigh_cm'] = Variable<double>(thighCm.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BodyMeasurementsCompanion(')
          ..write('id: $id, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('localDate: $localDate, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('weightKg: $weightKg, ')
          ..write('waistCm: $waistCm, ')
          ..write('chestCm: $chestCm, ')
          ..write('hipsCm: $hipsCm, ')
          ..write('armCm: $armCm, ')
          ..write('thighCm: $thighCm, ')
          ..write('note: $note, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ProgressPhotos extends Table
    with TableInfo<ProgressPhotos, ProgressPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ProgressPhotos(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  late final GeneratedColumn<int> takenAt = GeneratedColumn<int>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _privateRelPathMeta = const VerificationMeta(
    'privateRelPath',
  );
  late final GeneratedColumn<String> privateRelPath = GeneratedColumn<String>(
    'private_rel_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  static const VerificationMeta _thumbnailRelPathMeta = const VerificationMeta(
    'thumbnailRelPath',
  );
  late final GeneratedColumn<String> thumbnailRelPath = GeneratedColumn<String>(
    'thumbnail_rel_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _byteSizeMeta = const VerificationMeta(
    'byteSize',
  );
  late final GeneratedColumn<int> byteSize = GeneratedColumn<int>(
    'byte_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (byte_size > 0)',
  );
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
    'sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    takenAt,
    localDate,
    offsetMinutes,
    privateRelPath,
    thumbnailRelPath,
    byteSize,
    sha256,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'progress_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgressPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('private_rel_path')) {
      context.handle(
        _privateRelPathMeta,
        privateRelPath.isAcceptableOrUnknown(
          data['private_rel_path']!,
          _privateRelPathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_privateRelPathMeta);
    }
    if (data.containsKey('thumbnail_rel_path')) {
      context.handle(
        _thumbnailRelPathMeta,
        thumbnailRelPath.isAcceptableOrUnknown(
          data['thumbnail_rel_path']!,
          _thumbnailRelPathMeta,
        ),
      );
    }
    if (data.containsKey('byte_size')) {
      context.handle(
        _byteSizeMeta,
        byteSize.isAcceptableOrUnknown(data['byte_size']!, _byteSizeMeta),
      );
    } else if (isInserting) {
      context.missing(_byteSizeMeta);
    }
    if (data.containsKey('sha256')) {
      context.handle(
        _sha256Meta,
        sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta),
      );
    } else if (isInserting) {
      context.missing(_sha256Meta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgressPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgressPhoto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}taken_at'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      privateRelPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}private_rel_path'],
      )!,
      thumbnailRelPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail_rel_path'],
      ),
      byteSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}byte_size'],
      )!,
      sha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  ProgressPhotos createAlias(String alias) {
    return ProgressPhotos(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ProgressPhoto extends DataClass implements Insertable<ProgressPhoto> {
  final String? id;
  final int takenAt;
  final String localDate;
  final int offsetMinutes;
  final String privateRelPath;
  final String? thumbnailRelPath;
  final int byteSize;
  final String sha256;
  final String? note;
  const ProgressPhoto({
    this.id,
    required this.takenAt,
    required this.localDate,
    required this.offsetMinutes,
    required this.privateRelPath,
    this.thumbnailRelPath,
    required this.byteSize,
    required this.sha256,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['taken_at'] = Variable<int>(takenAt);
    map['local_date'] = Variable<String>(localDate);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['private_rel_path'] = Variable<String>(privateRelPath);
    if (!nullToAbsent || thumbnailRelPath != null) {
      map['thumbnail_rel_path'] = Variable<String>(thumbnailRelPath);
    }
    map['byte_size'] = Variable<int>(byteSize);
    map['sha256'] = Variable<String>(sha256);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  ProgressPhotosCompanion toCompanion(bool nullToAbsent) {
    return ProgressPhotosCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      takenAt: Value(takenAt),
      localDate: Value(localDate),
      offsetMinutes: Value(offsetMinutes),
      privateRelPath: Value(privateRelPath),
      thumbnailRelPath: thumbnailRelPath == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnailRelPath),
      byteSize: Value(byteSize),
      sha256: Value(sha256),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory ProgressPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgressPhoto(
      id: serializer.fromJson<String?>(json['id']),
      takenAt: serializer.fromJson<int>(json['taken_at']),
      localDate: serializer.fromJson<String>(json['local_date']),
      offsetMinutes: serializer.fromJson<int>(json['offset_minutes']),
      privateRelPath: serializer.fromJson<String>(json['private_rel_path']),
      thumbnailRelPath: serializer.fromJson<String?>(
        json['thumbnail_rel_path'],
      ),
      byteSize: serializer.fromJson<int>(json['byte_size']),
      sha256: serializer.fromJson<String>(json['sha256']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'taken_at': serializer.toJson<int>(takenAt),
      'local_date': serializer.toJson<String>(localDate),
      'offset_minutes': serializer.toJson<int>(offsetMinutes),
      'private_rel_path': serializer.toJson<String>(privateRelPath),
      'thumbnail_rel_path': serializer.toJson<String?>(thumbnailRelPath),
      'byte_size': serializer.toJson<int>(byteSize),
      'sha256': serializer.toJson<String>(sha256),
      'note': serializer.toJson<String?>(note),
    };
  }

  ProgressPhoto copyWith({
    Value<String?> id = const Value.absent(),
    int? takenAt,
    String? localDate,
    int? offsetMinutes,
    String? privateRelPath,
    Value<String?> thumbnailRelPath = const Value.absent(),
    int? byteSize,
    String? sha256,
    Value<String?> note = const Value.absent(),
  }) => ProgressPhoto(
    id: id.present ? id.value : this.id,
    takenAt: takenAt ?? this.takenAt,
    localDate: localDate ?? this.localDate,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    privateRelPath: privateRelPath ?? this.privateRelPath,
    thumbnailRelPath: thumbnailRelPath.present
        ? thumbnailRelPath.value
        : this.thumbnailRelPath,
    byteSize: byteSize ?? this.byteSize,
    sha256: sha256 ?? this.sha256,
    note: note.present ? note.value : this.note,
  );
  ProgressPhoto copyWithCompanion(ProgressPhotosCompanion data) {
    return ProgressPhoto(
      id: data.id.present ? data.id.value : this.id,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      privateRelPath: data.privateRelPath.present
          ? data.privateRelPath.value
          : this.privateRelPath,
      thumbnailRelPath: data.thumbnailRelPath.present
          ? data.thumbnailRelPath.value
          : this.thumbnailRelPath,
      byteSize: data.byteSize.present ? data.byteSize.value : this.byteSize,
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgressPhoto(')
          ..write('id: $id, ')
          ..write('takenAt: $takenAt, ')
          ..write('localDate: $localDate, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('privateRelPath: $privateRelPath, ')
          ..write('thumbnailRelPath: $thumbnailRelPath, ')
          ..write('byteSize: $byteSize, ')
          ..write('sha256: $sha256, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    takenAt,
    localDate,
    offsetMinutes,
    privateRelPath,
    thumbnailRelPath,
    byteSize,
    sha256,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgressPhoto &&
          other.id == this.id &&
          other.takenAt == this.takenAt &&
          other.localDate == this.localDate &&
          other.offsetMinutes == this.offsetMinutes &&
          other.privateRelPath == this.privateRelPath &&
          other.thumbnailRelPath == this.thumbnailRelPath &&
          other.byteSize == this.byteSize &&
          other.sha256 == this.sha256 &&
          other.note == this.note);
}

class ProgressPhotosCompanion extends UpdateCompanion<ProgressPhoto> {
  final Value<String?> id;
  final Value<int> takenAt;
  final Value<String> localDate;
  final Value<int> offsetMinutes;
  final Value<String> privateRelPath;
  final Value<String?> thumbnailRelPath;
  final Value<int> byteSize;
  final Value<String> sha256;
  final Value<String?> note;
  final Value<int> rowid;
  const ProgressPhotosCompanion({
    this.id = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.localDate = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.privateRelPath = const Value.absent(),
    this.thumbnailRelPath = const Value.absent(),
    this.byteSize = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgressPhotosCompanion.insert({
    this.id = const Value.absent(),
    required int takenAt,
    required String localDate,
    required int offsetMinutes,
    required String privateRelPath,
    this.thumbnailRelPath = const Value.absent(),
    required int byteSize,
    required String sha256,
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : takenAt = Value(takenAt),
       localDate = Value(localDate),
       offsetMinutes = Value(offsetMinutes),
       privateRelPath = Value(privateRelPath),
       byteSize = Value(byteSize),
       sha256 = Value(sha256);
  static Insertable<ProgressPhoto> custom({
    Expression<String>? id,
    Expression<int>? takenAt,
    Expression<String>? localDate,
    Expression<int>? offsetMinutes,
    Expression<String>? privateRelPath,
    Expression<String>? thumbnailRelPath,
    Expression<int>? byteSize,
    Expression<String>? sha256,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (takenAt != null) 'taken_at': takenAt,
      if (localDate != null) 'local_date': localDate,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (privateRelPath != null) 'private_rel_path': privateRelPath,
      if (thumbnailRelPath != null) 'thumbnail_rel_path': thumbnailRelPath,
      if (byteSize != null) 'byte_size': byteSize,
      if (sha256 != null) 'sha256': sha256,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgressPhotosCompanion copyWith({
    Value<String?>? id,
    Value<int>? takenAt,
    Value<String>? localDate,
    Value<int>? offsetMinutes,
    Value<String>? privateRelPath,
    Value<String?>? thumbnailRelPath,
    Value<int>? byteSize,
    Value<String>? sha256,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return ProgressPhotosCompanion(
      id: id ?? this.id,
      takenAt: takenAt ?? this.takenAt,
      localDate: localDate ?? this.localDate,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      privateRelPath: privateRelPath ?? this.privateRelPath,
      thumbnailRelPath: thumbnailRelPath ?? this.thumbnailRelPath,
      byteSize: byteSize ?? this.byteSize,
      sha256: sha256 ?? this.sha256,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<int>(takenAt.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (privateRelPath.present) {
      map['private_rel_path'] = Variable<String>(privateRelPath.value);
    }
    if (thumbnailRelPath.present) {
      map['thumbnail_rel_path'] = Variable<String>(thumbnailRelPath.value);
    }
    if (byteSize.present) {
      map['byte_size'] = Variable<int>(byteSize.value);
    }
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgressPhotosCompanion(')
          ..write('id: $id, ')
          ..write('takenAt: $takenAt, ')
          ..write('localDate: $localDate, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('privateRelPath: $privateRelPath, ')
          ..write('thumbnailRelPath: $thumbnailRelPath, ')
          ..write('byteSize: $byteSize, ')
          ..write('sha256: $sha256, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class FoodMaster extends Table with TableInfo<FoodMaster, FoodMasterData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  FoodMaster(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _searchTextMeta = const VerificationMeta(
    'searchText',
  );
  late final GeneratedColumn<String> searchText = GeneratedColumn<String>(
    'search_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _servingGramsMeta = const VerificationMeta(
    'servingGrams',
  );
  late final GeneratedColumn<double> servingGrams = GeneratedColumn<double>(
    'serving_grams',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (serving_grams > 0)',
  );
  static const VerificationMeta _kcal100gMeta = const VerificationMeta(
    'kcal100g',
  );
  late final GeneratedColumn<double> kcal100g = GeneratedColumn<double>(
    'kcal_100g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (kcal_100g >= 0)',
  );
  static const VerificationMeta _protein100gMeta = const VerificationMeta(
    'protein100g',
  );
  late final GeneratedColumn<double> protein100g = GeneratedColumn<double>(
    'protein_100g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (protein_100g >= 0)',
  );
  static const VerificationMeta _carbs100gMeta = const VerificationMeta(
    'carbs100g',
  );
  late final GeneratedColumn<double> carbs100g = GeneratedColumn<double>(
    'carbs_100g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (carbs_100g >= 0)',
  );
  static const VerificationMeta _fat100gMeta = const VerificationMeta(
    'fat100g',
  );
  late final GeneratedColumn<double> fat100g = GeneratedColumn<double>(
    'fat_100g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (fat_100g >= 0)',
  );
  static const VerificationMeta _sourceRefMeta = const VerificationMeta(
    'sourceRef',
  );
  late final GeneratedColumn<String> sourceRef = GeneratedColumn<String>(
    'source_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  late final GeneratedColumn<int> isCustom = GeneratedColumn<int>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (is_custom IN (0, 1))',
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  late final GeneratedColumn<int> archived = GeneratedColumn<int>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (archived IN (0, 1))',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    searchText,
    servingGrams,
    kcal100g,
    protein100g,
    carbs100g,
    fat100g,
    sourceRef,
    isCustom,
    archived,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_master';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodMasterData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('search_text')) {
      context.handle(
        _searchTextMeta,
        searchText.isAcceptableOrUnknown(data['search_text']!, _searchTextMeta),
      );
    } else if (isInserting) {
      context.missing(_searchTextMeta);
    }
    if (data.containsKey('serving_grams')) {
      context.handle(
        _servingGramsMeta,
        servingGrams.isAcceptableOrUnknown(
          data['serving_grams']!,
          _servingGramsMeta,
        ),
      );
    }
    if (data.containsKey('kcal_100g')) {
      context.handle(
        _kcal100gMeta,
        kcal100g.isAcceptableOrUnknown(data['kcal_100g']!, _kcal100gMeta),
      );
    }
    if (data.containsKey('protein_100g')) {
      context.handle(
        _protein100gMeta,
        protein100g.isAcceptableOrUnknown(
          data['protein_100g']!,
          _protein100gMeta,
        ),
      );
    }
    if (data.containsKey('carbs_100g')) {
      context.handle(
        _carbs100gMeta,
        carbs100g.isAcceptableOrUnknown(data['carbs_100g']!, _carbs100gMeta),
      );
    }
    if (data.containsKey('fat_100g')) {
      context.handle(
        _fat100gMeta,
        fat100g.isAcceptableOrUnknown(data['fat_100g']!, _fat100gMeta),
      );
    }
    if (data.containsKey('source_ref')) {
      context.handle(
        _sourceRefMeta,
        sourceRef.isAcceptableOrUnknown(data['source_ref']!, _sourceRefMeta),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    } else if (isInserting) {
      context.missing(_isCustomMeta);
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodMasterData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodMasterData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      searchText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text'],
      )!,
      servingGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}serving_grams'],
      ),
      kcal100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal_100g'],
      ),
      protein100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_100g'],
      ),
      carbs100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_100g'],
      ),
      fat100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_100g'],
      ),
      sourceRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_ref'],
      ),
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_custom'],
      )!,
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}archived'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  FoodMaster createAlias(String alias) {
    return FoodMaster(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class FoodMasterData extends DataClass implements Insertable<FoodMasterData> {
  final String? id;
  final String name;
  final String searchText;
  final double? servingGrams;
  final double? kcal100g;
  final double? protein100g;
  final double? carbs100g;
  final double? fat100g;
  final String? sourceRef;
  final int isCustom;
  final int archived;
  final int updatedAt;
  const FoodMasterData({
    this.id,
    required this.name,
    required this.searchText,
    this.servingGrams,
    this.kcal100g,
    this.protein100g,
    this.carbs100g,
    this.fat100g,
    this.sourceRef,
    required this.isCustom,
    required this.archived,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['name'] = Variable<String>(name);
    map['search_text'] = Variable<String>(searchText);
    if (!nullToAbsent || servingGrams != null) {
      map['serving_grams'] = Variable<double>(servingGrams);
    }
    if (!nullToAbsent || kcal100g != null) {
      map['kcal_100g'] = Variable<double>(kcal100g);
    }
    if (!nullToAbsent || protein100g != null) {
      map['protein_100g'] = Variable<double>(protein100g);
    }
    if (!nullToAbsent || carbs100g != null) {
      map['carbs_100g'] = Variable<double>(carbs100g);
    }
    if (!nullToAbsent || fat100g != null) {
      map['fat_100g'] = Variable<double>(fat100g);
    }
    if (!nullToAbsent || sourceRef != null) {
      map['source_ref'] = Variable<String>(sourceRef);
    }
    map['is_custom'] = Variable<int>(isCustom);
    map['archived'] = Variable<int>(archived);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  FoodMasterCompanion toCompanion(bool nullToAbsent) {
    return FoodMasterCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      name: Value(name),
      searchText: Value(searchText),
      servingGrams: servingGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(servingGrams),
      kcal100g: kcal100g == null && nullToAbsent
          ? const Value.absent()
          : Value(kcal100g),
      protein100g: protein100g == null && nullToAbsent
          ? const Value.absent()
          : Value(protein100g),
      carbs100g: carbs100g == null && nullToAbsent
          ? const Value.absent()
          : Value(carbs100g),
      fat100g: fat100g == null && nullToAbsent
          ? const Value.absent()
          : Value(fat100g),
      sourceRef: sourceRef == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceRef),
      isCustom: Value(isCustom),
      archived: Value(archived),
      updatedAt: Value(updatedAt),
    );
  }

  factory FoodMasterData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodMasterData(
      id: serializer.fromJson<String?>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      searchText: serializer.fromJson<String>(json['search_text']),
      servingGrams: serializer.fromJson<double?>(json['serving_grams']),
      kcal100g: serializer.fromJson<double?>(json['kcal_100g']),
      protein100g: serializer.fromJson<double?>(json['protein_100g']),
      carbs100g: serializer.fromJson<double?>(json['carbs_100g']),
      fat100g: serializer.fromJson<double?>(json['fat_100g']),
      sourceRef: serializer.fromJson<String?>(json['source_ref']),
      isCustom: serializer.fromJson<int>(json['is_custom']),
      archived: serializer.fromJson<int>(json['archived']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'name': serializer.toJson<String>(name),
      'search_text': serializer.toJson<String>(searchText),
      'serving_grams': serializer.toJson<double?>(servingGrams),
      'kcal_100g': serializer.toJson<double?>(kcal100g),
      'protein_100g': serializer.toJson<double?>(protein100g),
      'carbs_100g': serializer.toJson<double?>(carbs100g),
      'fat_100g': serializer.toJson<double?>(fat100g),
      'source_ref': serializer.toJson<String?>(sourceRef),
      'is_custom': serializer.toJson<int>(isCustom),
      'archived': serializer.toJson<int>(archived),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  FoodMasterData copyWith({
    Value<String?> id = const Value.absent(),
    String? name,
    String? searchText,
    Value<double?> servingGrams = const Value.absent(),
    Value<double?> kcal100g = const Value.absent(),
    Value<double?> protein100g = const Value.absent(),
    Value<double?> carbs100g = const Value.absent(),
    Value<double?> fat100g = const Value.absent(),
    Value<String?> sourceRef = const Value.absent(),
    int? isCustom,
    int? archived,
    int? updatedAt,
  }) => FoodMasterData(
    id: id.present ? id.value : this.id,
    name: name ?? this.name,
    searchText: searchText ?? this.searchText,
    servingGrams: servingGrams.present ? servingGrams.value : this.servingGrams,
    kcal100g: kcal100g.present ? kcal100g.value : this.kcal100g,
    protein100g: protein100g.present ? protein100g.value : this.protein100g,
    carbs100g: carbs100g.present ? carbs100g.value : this.carbs100g,
    fat100g: fat100g.present ? fat100g.value : this.fat100g,
    sourceRef: sourceRef.present ? sourceRef.value : this.sourceRef,
    isCustom: isCustom ?? this.isCustom,
    archived: archived ?? this.archived,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FoodMasterData copyWithCompanion(FoodMasterCompanion data) {
    return FoodMasterData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      searchText: data.searchText.present
          ? data.searchText.value
          : this.searchText,
      servingGrams: data.servingGrams.present
          ? data.servingGrams.value
          : this.servingGrams,
      kcal100g: data.kcal100g.present ? data.kcal100g.value : this.kcal100g,
      protein100g: data.protein100g.present
          ? data.protein100g.value
          : this.protein100g,
      carbs100g: data.carbs100g.present ? data.carbs100g.value : this.carbs100g,
      fat100g: data.fat100g.present ? data.fat100g.value : this.fat100g,
      sourceRef: data.sourceRef.present ? data.sourceRef.value : this.sourceRef,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      archived: data.archived.present ? data.archived.value : this.archived,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodMasterData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('searchText: $searchText, ')
          ..write('servingGrams: $servingGrams, ')
          ..write('kcal100g: $kcal100g, ')
          ..write('protein100g: $protein100g, ')
          ..write('carbs100g: $carbs100g, ')
          ..write('fat100g: $fat100g, ')
          ..write('sourceRef: $sourceRef, ')
          ..write('isCustom: $isCustom, ')
          ..write('archived: $archived, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    searchText,
    servingGrams,
    kcal100g,
    protein100g,
    carbs100g,
    fat100g,
    sourceRef,
    isCustom,
    archived,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodMasterData &&
          other.id == this.id &&
          other.name == this.name &&
          other.searchText == this.searchText &&
          other.servingGrams == this.servingGrams &&
          other.kcal100g == this.kcal100g &&
          other.protein100g == this.protein100g &&
          other.carbs100g == this.carbs100g &&
          other.fat100g == this.fat100g &&
          other.sourceRef == this.sourceRef &&
          other.isCustom == this.isCustom &&
          other.archived == this.archived &&
          other.updatedAt == this.updatedAt);
}

class FoodMasterCompanion extends UpdateCompanion<FoodMasterData> {
  final Value<String?> id;
  final Value<String> name;
  final Value<String> searchText;
  final Value<double?> servingGrams;
  final Value<double?> kcal100g;
  final Value<double?> protein100g;
  final Value<double?> carbs100g;
  final Value<double?> fat100g;
  final Value<String?> sourceRef;
  final Value<int> isCustom;
  final Value<int> archived;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const FoodMasterCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.searchText = const Value.absent(),
    this.servingGrams = const Value.absent(),
    this.kcal100g = const Value.absent(),
    this.protein100g = const Value.absent(),
    this.carbs100g = const Value.absent(),
    this.fat100g = const Value.absent(),
    this.sourceRef = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.archived = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodMasterCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String searchText,
    this.servingGrams = const Value.absent(),
    this.kcal100g = const Value.absent(),
    this.protein100g = const Value.absent(),
    this.carbs100g = const Value.absent(),
    this.fat100g = const Value.absent(),
    this.sourceRef = const Value.absent(),
    required int isCustom,
    this.archived = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       searchText = Value(searchText),
       isCustom = Value(isCustom),
       updatedAt = Value(updatedAt);
  static Insertable<FoodMasterData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? searchText,
    Expression<double>? servingGrams,
    Expression<double>? kcal100g,
    Expression<double>? protein100g,
    Expression<double>? carbs100g,
    Expression<double>? fat100g,
    Expression<String>? sourceRef,
    Expression<int>? isCustom,
    Expression<int>? archived,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (searchText != null) 'search_text': searchText,
      if (servingGrams != null) 'serving_grams': servingGrams,
      if (kcal100g != null) 'kcal_100g': kcal100g,
      if (protein100g != null) 'protein_100g': protein100g,
      if (carbs100g != null) 'carbs_100g': carbs100g,
      if (fat100g != null) 'fat_100g': fat100g,
      if (sourceRef != null) 'source_ref': sourceRef,
      if (isCustom != null) 'is_custom': isCustom,
      if (archived != null) 'archived': archived,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodMasterCompanion copyWith({
    Value<String?>? id,
    Value<String>? name,
    Value<String>? searchText,
    Value<double?>? servingGrams,
    Value<double?>? kcal100g,
    Value<double?>? protein100g,
    Value<double?>? carbs100g,
    Value<double?>? fat100g,
    Value<String?>? sourceRef,
    Value<int>? isCustom,
    Value<int>? archived,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return FoodMasterCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      searchText: searchText ?? this.searchText,
      servingGrams: servingGrams ?? this.servingGrams,
      kcal100g: kcal100g ?? this.kcal100g,
      protein100g: protein100g ?? this.protein100g,
      carbs100g: carbs100g ?? this.carbs100g,
      fat100g: fat100g ?? this.fat100g,
      sourceRef: sourceRef ?? this.sourceRef,
      isCustom: isCustom ?? this.isCustom,
      archived: archived ?? this.archived,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (searchText.present) {
      map['search_text'] = Variable<String>(searchText.value);
    }
    if (servingGrams.present) {
      map['serving_grams'] = Variable<double>(servingGrams.value);
    }
    if (kcal100g.present) {
      map['kcal_100g'] = Variable<double>(kcal100g.value);
    }
    if (protein100g.present) {
      map['protein_100g'] = Variable<double>(protein100g.value);
    }
    if (carbs100g.present) {
      map['carbs_100g'] = Variable<double>(carbs100g.value);
    }
    if (fat100g.present) {
      map['fat_100g'] = Variable<double>(fat100g.value);
    }
    if (sourceRef.present) {
      map['source_ref'] = Variable<String>(sourceRef.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<int>(isCustom.value);
    }
    if (archived.present) {
      map['archived'] = Variable<int>(archived.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodMasterCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('searchText: $searchText, ')
          ..write('servingGrams: $servingGrams, ')
          ..write('kcal100g: $kcal100g, ')
          ..write('protein100g: $protein100g, ')
          ..write('carbs100g: $carbs100g, ')
          ..write('fat100g: $fat100g, ')
          ..write('sourceRef: $sourceRef, ')
          ..write('isCustom: $isCustom, ')
          ..write('archived: $archived, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class FoodLogs extends Table with TableInfo<FoodLogs, FoodLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  FoodLogs(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  late final GeneratedColumn<String> foodId = GeneratedColumn<String>(
    'food_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES food_master(id) ON DELETE SET NULL',
  );
  static const VerificationMeta _nameSnapshotMeta = const VerificationMeta(
    'nameSnapshot',
  );
  late final GeneratedColumn<String> nameSnapshot = GeneratedColumn<String>(
    'name_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  late final GeneratedColumn<int> loggedAt = GeneratedColumn<int>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _mealMeta = const VerificationMeta('meal');
  late final GeneratedColumn<String> meal = GeneratedColumn<String>(
    'meal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (meal IN (\'breakfast\', \'lunch\', \'dinner\', \'snack\', \'other\'))',
  );
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  late final GeneratedColumn<double> grams = GeneratedColumn<double>(
    'grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (grams > 0)',
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (kcal >= 0)',
  );
  static const VerificationMeta _proteinGMeta = const VerificationMeta(
    'proteinG',
  );
  late final GeneratedColumn<double> proteinG = GeneratedColumn<double>(
    'protein_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (protein_g >= 0)',
  );
  static const VerificationMeta _carbsGMeta = const VerificationMeta('carbsG');
  late final GeneratedColumn<double> carbsG = GeneratedColumn<double>(
    'carbs_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (carbs_g >= 0)',
  );
  static const VerificationMeta _fatGMeta = const VerificationMeta('fatG');
  late final GeneratedColumn<double> fatG = GeneratedColumn<double>(
    'fat_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (fat_g >= 0)',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    foodId,
    nameSnapshot,
    loggedAt,
    localDate,
    offsetMinutes,
    meal,
    grams,
    kcal,
    proteinG,
    carbsG,
    fatG,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    }
    if (data.containsKey('name_snapshot')) {
      context.handle(
        _nameSnapshotMeta,
        nameSnapshot.isAcceptableOrUnknown(
          data['name_snapshot']!,
          _nameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nameSnapshotMeta);
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('meal')) {
      context.handle(
        _mealMeta,
        meal.isAcceptableOrUnknown(data['meal']!, _mealMeta),
      );
    } else if (isInserting) {
      context.missing(_mealMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
        _gramsMeta,
        grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta),
      );
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    }
    if (data.containsKey('protein_g')) {
      context.handle(
        _proteinGMeta,
        proteinG.isAcceptableOrUnknown(data['protein_g']!, _proteinGMeta),
      );
    }
    if (data.containsKey('carbs_g')) {
      context.handle(
        _carbsGMeta,
        carbsG.isAcceptableOrUnknown(data['carbs_g']!, _carbsGMeta),
      );
    }
    if (data.containsKey('fat_g')) {
      context.handle(
        _fatGMeta,
        fatG.isAcceptableOrUnknown(data['fat_g']!, _fatGMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_id'],
      ),
      nameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_snapshot'],
      )!,
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}logged_at'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      meal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal'],
      )!,
      grams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      ),
      proteinG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_g'],
      ),
      carbsG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_g'],
      ),
      fatG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_g'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  FoodLogs createAlias(String alias) {
    return FoodLogs(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class FoodLog extends DataClass implements Insertable<FoodLog> {
  final String? id;
  final String? foodId;
  final String nameSnapshot;
  final int loggedAt;
  final String localDate;
  final int offsetMinutes;
  final String meal;
  final double grams;
  final double? kcal;
  final double? proteinG;
  final double? carbsG;
  final double? fatG;
  final int updatedAt;
  const FoodLog({
    this.id,
    this.foodId,
    required this.nameSnapshot,
    required this.loggedAt,
    required this.localDate,
    required this.offsetMinutes,
    required this.meal,
    required this.grams,
    this.kcal,
    this.proteinG,
    this.carbsG,
    this.fatG,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<String>(foodId);
    }
    map['name_snapshot'] = Variable<String>(nameSnapshot);
    map['logged_at'] = Variable<int>(loggedAt);
    map['local_date'] = Variable<String>(localDate);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['meal'] = Variable<String>(meal);
    map['grams'] = Variable<double>(grams);
    if (!nullToAbsent || kcal != null) {
      map['kcal'] = Variable<double>(kcal);
    }
    if (!nullToAbsent || proteinG != null) {
      map['protein_g'] = Variable<double>(proteinG);
    }
    if (!nullToAbsent || carbsG != null) {
      map['carbs_g'] = Variable<double>(carbsG);
    }
    if (!nullToAbsent || fatG != null) {
      map['fat_g'] = Variable<double>(fatG);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  FoodLogsCompanion toCompanion(bool nullToAbsent) {
    return FoodLogsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      foodId: foodId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodId),
      nameSnapshot: Value(nameSnapshot),
      loggedAt: Value(loggedAt),
      localDate: Value(localDate),
      offsetMinutes: Value(offsetMinutes),
      meal: Value(meal),
      grams: Value(grams),
      kcal: kcal == null && nullToAbsent ? const Value.absent() : Value(kcal),
      proteinG: proteinG == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinG),
      carbsG: carbsG == null && nullToAbsent
          ? const Value.absent()
          : Value(carbsG),
      fatG: fatG == null && nullToAbsent ? const Value.absent() : Value(fatG),
      updatedAt: Value(updatedAt),
    );
  }

  factory FoodLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodLog(
      id: serializer.fromJson<String?>(json['id']),
      foodId: serializer.fromJson<String?>(json['food_id']),
      nameSnapshot: serializer.fromJson<String>(json['name_snapshot']),
      loggedAt: serializer.fromJson<int>(json['logged_at']),
      localDate: serializer.fromJson<String>(json['local_date']),
      offsetMinutes: serializer.fromJson<int>(json['offset_minutes']),
      meal: serializer.fromJson<String>(json['meal']),
      grams: serializer.fromJson<double>(json['grams']),
      kcal: serializer.fromJson<double?>(json['kcal']),
      proteinG: serializer.fromJson<double?>(json['protein_g']),
      carbsG: serializer.fromJson<double?>(json['carbs_g']),
      fatG: serializer.fromJson<double?>(json['fat_g']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'food_id': serializer.toJson<String?>(foodId),
      'name_snapshot': serializer.toJson<String>(nameSnapshot),
      'logged_at': serializer.toJson<int>(loggedAt),
      'local_date': serializer.toJson<String>(localDate),
      'offset_minutes': serializer.toJson<int>(offsetMinutes),
      'meal': serializer.toJson<String>(meal),
      'grams': serializer.toJson<double>(grams),
      'kcal': serializer.toJson<double?>(kcal),
      'protein_g': serializer.toJson<double?>(proteinG),
      'carbs_g': serializer.toJson<double?>(carbsG),
      'fat_g': serializer.toJson<double?>(fatG),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  FoodLog copyWith({
    Value<String?> id = const Value.absent(),
    Value<String?> foodId = const Value.absent(),
    String? nameSnapshot,
    int? loggedAt,
    String? localDate,
    int? offsetMinutes,
    String? meal,
    double? grams,
    Value<double?> kcal = const Value.absent(),
    Value<double?> proteinG = const Value.absent(),
    Value<double?> carbsG = const Value.absent(),
    Value<double?> fatG = const Value.absent(),
    int? updatedAt,
  }) => FoodLog(
    id: id.present ? id.value : this.id,
    foodId: foodId.present ? foodId.value : this.foodId,
    nameSnapshot: nameSnapshot ?? this.nameSnapshot,
    loggedAt: loggedAt ?? this.loggedAt,
    localDate: localDate ?? this.localDate,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    meal: meal ?? this.meal,
    grams: grams ?? this.grams,
    kcal: kcal.present ? kcal.value : this.kcal,
    proteinG: proteinG.present ? proteinG.value : this.proteinG,
    carbsG: carbsG.present ? carbsG.value : this.carbsG,
    fatG: fatG.present ? fatG.value : this.fatG,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FoodLog copyWithCompanion(FoodLogsCompanion data) {
    return FoodLog(
      id: data.id.present ? data.id.value : this.id,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      nameSnapshot: data.nameSnapshot.present
          ? data.nameSnapshot.value
          : this.nameSnapshot,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      meal: data.meal.present ? data.meal.value : this.meal,
      grams: data.grams.present ? data.grams.value : this.grams,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      proteinG: data.proteinG.present ? data.proteinG.value : this.proteinG,
      carbsG: data.carbsG.present ? data.carbsG.value : this.carbsG,
      fatG: data.fatG.present ? data.fatG.value : this.fatG,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodLog(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('nameSnapshot: $nameSnapshot, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('localDate: $localDate, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('meal: $meal, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('proteinG: $proteinG, ')
          ..write('carbsG: $carbsG, ')
          ..write('fatG: $fatG, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    foodId,
    nameSnapshot,
    loggedAt,
    localDate,
    offsetMinutes,
    meal,
    grams,
    kcal,
    proteinG,
    carbsG,
    fatG,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodLog &&
          other.id == this.id &&
          other.foodId == this.foodId &&
          other.nameSnapshot == this.nameSnapshot &&
          other.loggedAt == this.loggedAt &&
          other.localDate == this.localDate &&
          other.offsetMinutes == this.offsetMinutes &&
          other.meal == this.meal &&
          other.grams == this.grams &&
          other.kcal == this.kcal &&
          other.proteinG == this.proteinG &&
          other.carbsG == this.carbsG &&
          other.fatG == this.fatG &&
          other.updatedAt == this.updatedAt);
}

class FoodLogsCompanion extends UpdateCompanion<FoodLog> {
  final Value<String?> id;
  final Value<String?> foodId;
  final Value<String> nameSnapshot;
  final Value<int> loggedAt;
  final Value<String> localDate;
  final Value<int> offsetMinutes;
  final Value<String> meal;
  final Value<double> grams;
  final Value<double?> kcal;
  final Value<double?> proteinG;
  final Value<double?> carbsG;
  final Value<double?> fatG;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const FoodLogsCompanion({
    this.id = const Value.absent(),
    this.foodId = const Value.absent(),
    this.nameSnapshot = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.localDate = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.meal = const Value.absent(),
    this.grams = const Value.absent(),
    this.kcal = const Value.absent(),
    this.proteinG = const Value.absent(),
    this.carbsG = const Value.absent(),
    this.fatG = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodLogsCompanion.insert({
    this.id = const Value.absent(),
    this.foodId = const Value.absent(),
    required String nameSnapshot,
    required int loggedAt,
    required String localDate,
    required int offsetMinutes,
    required String meal,
    required double grams,
    this.kcal = const Value.absent(),
    this.proteinG = const Value.absent(),
    this.carbsG = const Value.absent(),
    this.fatG = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : nameSnapshot = Value(nameSnapshot),
       loggedAt = Value(loggedAt),
       localDate = Value(localDate),
       offsetMinutes = Value(offsetMinutes),
       meal = Value(meal),
       grams = Value(grams),
       updatedAt = Value(updatedAt);
  static Insertable<FoodLog> custom({
    Expression<String>? id,
    Expression<String>? foodId,
    Expression<String>? nameSnapshot,
    Expression<int>? loggedAt,
    Expression<String>? localDate,
    Expression<int>? offsetMinutes,
    Expression<String>? meal,
    Expression<double>? grams,
    Expression<double>? kcal,
    Expression<double>? proteinG,
    Expression<double>? carbsG,
    Expression<double>? fatG,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (foodId != null) 'food_id': foodId,
      if (nameSnapshot != null) 'name_snapshot': nameSnapshot,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (localDate != null) 'local_date': localDate,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (meal != null) 'meal': meal,
      if (grams != null) 'grams': grams,
      if (kcal != null) 'kcal': kcal,
      if (proteinG != null) 'protein_g': proteinG,
      if (carbsG != null) 'carbs_g': carbsG,
      if (fatG != null) 'fat_g': fatG,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodLogsCompanion copyWith({
    Value<String?>? id,
    Value<String?>? foodId,
    Value<String>? nameSnapshot,
    Value<int>? loggedAt,
    Value<String>? localDate,
    Value<int>? offsetMinutes,
    Value<String>? meal,
    Value<double>? grams,
    Value<double?>? kcal,
    Value<double?>? proteinG,
    Value<double?>? carbsG,
    Value<double?>? fatG,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return FoodLogsCompanion(
      id: id ?? this.id,
      foodId: foodId ?? this.foodId,
      nameSnapshot: nameSnapshot ?? this.nameSnapshot,
      loggedAt: loggedAt ?? this.loggedAt,
      localDate: localDate ?? this.localDate,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      meal: meal ?? this.meal,
      grams: grams ?? this.grams,
      kcal: kcal ?? this.kcal,
      proteinG: proteinG ?? this.proteinG,
      carbsG: carbsG ?? this.carbsG,
      fatG: fatG ?? this.fatG,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<String>(foodId.value);
    }
    if (nameSnapshot.present) {
      map['name_snapshot'] = Variable<String>(nameSnapshot.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<int>(loggedAt.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (meal.present) {
      map['meal'] = Variable<String>(meal.value);
    }
    if (grams.present) {
      map['grams'] = Variable<double>(grams.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (proteinG.present) {
      map['protein_g'] = Variable<double>(proteinG.value);
    }
    if (carbsG.present) {
      map['carbs_g'] = Variable<double>(carbsG.value);
    }
    if (fatG.present) {
      map['fat_g'] = Variable<double>(fatG.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodLogsCompanion(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('nameSnapshot: $nameSnapshot, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('localDate: $localDate, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('meal: $meal, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('proteinG: $proteinG, ')
          ..write('carbsG: $carbsG, ')
          ..write('fatG: $fatG, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class WaterLogs extends Table with TableInfo<WaterLogs, WaterLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  WaterLogs(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  late final GeneratedColumn<int> loggedAt = GeneratedColumn<int>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _volumeMlMeta = const VerificationMeta(
    'volumeMl',
  );
  late final GeneratedColumn<int> volumeMl = GeneratedColumn<int>(
    'volume_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (volume_ml > 0)',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    loggedAt,
    localDate,
    offsetMinutes,
    volumeMl,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'water_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('volume_ml')) {
      context.handle(
        _volumeMlMeta,
        volumeMl.isAcceptableOrUnknown(data['volume_ml']!, _volumeMlMeta),
      );
    } else if (isInserting) {
      context.missing(_volumeMlMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WaterLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}logged_at'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      volumeMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}volume_ml'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  WaterLogs createAlias(String alias) {
    return WaterLogs(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class WaterLog extends DataClass implements Insertable<WaterLog> {
  final String? id;
  final int loggedAt;
  final String localDate;
  final int offsetMinutes;
  final int volumeMl;
  final int updatedAt;
  const WaterLog({
    this.id,
    required this.loggedAt,
    required this.localDate,
    required this.offsetMinutes,
    required this.volumeMl,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['logged_at'] = Variable<int>(loggedAt);
    map['local_date'] = Variable<String>(localDate);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['volume_ml'] = Variable<int>(volumeMl);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  WaterLogsCompanion toCompanion(bool nullToAbsent) {
    return WaterLogsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      loggedAt: Value(loggedAt),
      localDate: Value(localDate),
      offsetMinutes: Value(offsetMinutes),
      volumeMl: Value(volumeMl),
      updatedAt: Value(updatedAt),
    );
  }

  factory WaterLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaterLog(
      id: serializer.fromJson<String?>(json['id']),
      loggedAt: serializer.fromJson<int>(json['logged_at']),
      localDate: serializer.fromJson<String>(json['local_date']),
      offsetMinutes: serializer.fromJson<int>(json['offset_minutes']),
      volumeMl: serializer.fromJson<int>(json['volume_ml']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'logged_at': serializer.toJson<int>(loggedAt),
      'local_date': serializer.toJson<String>(localDate),
      'offset_minutes': serializer.toJson<int>(offsetMinutes),
      'volume_ml': serializer.toJson<int>(volumeMl),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  WaterLog copyWith({
    Value<String?> id = const Value.absent(),
    int? loggedAt,
    String? localDate,
    int? offsetMinutes,
    int? volumeMl,
    int? updatedAt,
  }) => WaterLog(
    id: id.present ? id.value : this.id,
    loggedAt: loggedAt ?? this.loggedAt,
    localDate: localDate ?? this.localDate,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    volumeMl: volumeMl ?? this.volumeMl,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WaterLog copyWithCompanion(WaterLogsCompanion data) {
    return WaterLog(
      id: data.id.present ? data.id.value : this.id,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      volumeMl: data.volumeMl.present ? data.volumeMl.value : this.volumeMl,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaterLog(')
          ..write('id: $id, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('localDate: $localDate, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('volumeMl: $volumeMl, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, loggedAt, localDate, offsetMinutes, volumeMl, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaterLog &&
          other.id == this.id &&
          other.loggedAt == this.loggedAt &&
          other.localDate == this.localDate &&
          other.offsetMinutes == this.offsetMinutes &&
          other.volumeMl == this.volumeMl &&
          other.updatedAt == this.updatedAt);
}

class WaterLogsCompanion extends UpdateCompanion<WaterLog> {
  final Value<String?> id;
  final Value<int> loggedAt;
  final Value<String> localDate;
  final Value<int> offsetMinutes;
  final Value<int> volumeMl;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const WaterLogsCompanion({
    this.id = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.localDate = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.volumeMl = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WaterLogsCompanion.insert({
    this.id = const Value.absent(),
    required int loggedAt,
    required String localDate,
    required int offsetMinutes,
    required int volumeMl,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : loggedAt = Value(loggedAt),
       localDate = Value(localDate),
       offsetMinutes = Value(offsetMinutes),
       volumeMl = Value(volumeMl),
       updatedAt = Value(updatedAt);
  static Insertable<WaterLog> custom({
    Expression<String>? id,
    Expression<int>? loggedAt,
    Expression<String>? localDate,
    Expression<int>? offsetMinutes,
    Expression<int>? volumeMl,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (localDate != null) 'local_date': localDate,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (volumeMl != null) 'volume_ml': volumeMl,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WaterLogsCompanion copyWith({
    Value<String?>? id,
    Value<int>? loggedAt,
    Value<String>? localDate,
    Value<int>? offsetMinutes,
    Value<int>? volumeMl,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return WaterLogsCompanion(
      id: id ?? this.id,
      loggedAt: loggedAt ?? this.loggedAt,
      localDate: localDate ?? this.localDate,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      volumeMl: volumeMl ?? this.volumeMl,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<int>(loggedAt.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (volumeMl.present) {
      map['volume_ml'] = Variable<int>(volumeMl.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WaterLogsCompanion(')
          ..write('id: $id, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('localDate: $localDate, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('volumeMl: $volumeMl, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class FitnessGoals extends Table with TableInfo<FitnessGoals, FitnessGoal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  FitnessGoals(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _metricMeta = const VerificationMeta('metric');
  late final GeneratedColumn<String> metric = GeneratedColumn<String>(
    'metric',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (value >= 0)',
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _userDefinedMeta = const VerificationMeta(
    'userDefined',
  );
  late final GeneratedColumn<int> userDefined = GeneratedColumn<int>(
    'user_defined',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (user_defined = 1)',
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  late final GeneratedColumn<int> active = GeneratedColumn<int>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (active IN (0, 1))',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    metric,
    value,
    unit,
    userDefined,
    active,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fitness_goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<FitnessGoal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('metric')) {
      context.handle(
        _metricMeta,
        metric.isAcceptableOrUnknown(data['metric']!, _metricMeta),
      );
    } else if (isInserting) {
      context.missing(_metricMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('user_defined')) {
      context.handle(
        _userDefinedMeta,
        userDefined.isAcceptableOrUnknown(
          data['user_defined']!,
          _userDefinedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_userDefinedMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    } else if (isInserting) {
      context.missing(_activeMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FitnessGoal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FitnessGoal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      metric: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metric'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      userDefined: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_defined'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  FitnessGoals createAlias(String alias) {
    return FitnessGoals(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class FitnessGoal extends DataClass implements Insertable<FitnessGoal> {
  final String? id;
  final String metric;
  final double value;
  final String unit;
  final int userDefined;
  final int active;
  final int updatedAt;
  const FitnessGoal({
    this.id,
    required this.metric,
    required this.value,
    required this.unit,
    required this.userDefined,
    required this.active,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['metric'] = Variable<String>(metric);
    map['value'] = Variable<double>(value);
    map['unit'] = Variable<String>(unit);
    map['user_defined'] = Variable<int>(userDefined);
    map['active'] = Variable<int>(active);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  FitnessGoalsCompanion toCompanion(bool nullToAbsent) {
    return FitnessGoalsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      metric: Value(metric),
      value: Value(value),
      unit: Value(unit),
      userDefined: Value(userDefined),
      active: Value(active),
      updatedAt: Value(updatedAt),
    );
  }

  factory FitnessGoal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FitnessGoal(
      id: serializer.fromJson<String?>(json['id']),
      metric: serializer.fromJson<String>(json['metric']),
      value: serializer.fromJson<double>(json['value']),
      unit: serializer.fromJson<String>(json['unit']),
      userDefined: serializer.fromJson<int>(json['user_defined']),
      active: serializer.fromJson<int>(json['active']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'metric': serializer.toJson<String>(metric),
      'value': serializer.toJson<double>(value),
      'unit': serializer.toJson<String>(unit),
      'user_defined': serializer.toJson<int>(userDefined),
      'active': serializer.toJson<int>(active),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  FitnessGoal copyWith({
    Value<String?> id = const Value.absent(),
    String? metric,
    double? value,
    String? unit,
    int? userDefined,
    int? active,
    int? updatedAt,
  }) => FitnessGoal(
    id: id.present ? id.value : this.id,
    metric: metric ?? this.metric,
    value: value ?? this.value,
    unit: unit ?? this.unit,
    userDefined: userDefined ?? this.userDefined,
    active: active ?? this.active,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FitnessGoal copyWithCompanion(FitnessGoalsCompanion data) {
    return FitnessGoal(
      id: data.id.present ? data.id.value : this.id,
      metric: data.metric.present ? data.metric.value : this.metric,
      value: data.value.present ? data.value.value : this.value,
      unit: data.unit.present ? data.unit.value : this.unit,
      userDefined: data.userDefined.present
          ? data.userDefined.value
          : this.userDefined,
      active: data.active.present ? data.active.value : this.active,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FitnessGoal(')
          ..write('id: $id, ')
          ..write('metric: $metric, ')
          ..write('value: $value, ')
          ..write('unit: $unit, ')
          ..write('userDefined: $userDefined, ')
          ..write('active: $active, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, metric, value, unit, userDefined, active, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FitnessGoal &&
          other.id == this.id &&
          other.metric == this.metric &&
          other.value == this.value &&
          other.unit == this.unit &&
          other.userDefined == this.userDefined &&
          other.active == this.active &&
          other.updatedAt == this.updatedAt);
}

class FitnessGoalsCompanion extends UpdateCompanion<FitnessGoal> {
  final Value<String?> id;
  final Value<String> metric;
  final Value<double> value;
  final Value<String> unit;
  final Value<int> userDefined;
  final Value<int> active;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const FitnessGoalsCompanion({
    this.id = const Value.absent(),
    this.metric = const Value.absent(),
    this.value = const Value.absent(),
    this.unit = const Value.absent(),
    this.userDefined = const Value.absent(),
    this.active = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FitnessGoalsCompanion.insert({
    this.id = const Value.absent(),
    required String metric,
    required double value,
    required String unit,
    required int userDefined,
    required int active,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : metric = Value(metric),
       value = Value(value),
       unit = Value(unit),
       userDefined = Value(userDefined),
       active = Value(active),
       updatedAt = Value(updatedAt);
  static Insertable<FitnessGoal> custom({
    Expression<String>? id,
    Expression<String>? metric,
    Expression<double>? value,
    Expression<String>? unit,
    Expression<int>? userDefined,
    Expression<int>? active,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (metric != null) 'metric': metric,
      if (value != null) 'value': value,
      if (unit != null) 'unit': unit,
      if (userDefined != null) 'user_defined': userDefined,
      if (active != null) 'active': active,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FitnessGoalsCompanion copyWith({
    Value<String?>? id,
    Value<String>? metric,
    Value<double>? value,
    Value<String>? unit,
    Value<int>? userDefined,
    Value<int>? active,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return FitnessGoalsCompanion(
      id: id ?? this.id,
      metric: metric ?? this.metric,
      value: value ?? this.value,
      unit: unit ?? this.unit,
      userDefined: userDefined ?? this.userDefined,
      active: active ?? this.active,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (metric.present) {
      map['metric'] = Variable<String>(metric.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (userDefined.present) {
      map['user_defined'] = Variable<int>(userDefined.value);
    }
    if (active.present) {
      map['active'] = Variable<int>(active.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FitnessGoalsCompanion(')
          ..write('id: $id, ')
          ..write('metric: $metric, ')
          ..write('value: $value, ')
          ..write('unit: $unit, ')
          ..write('userDefined: $userDefined, ')
          ..write('active: $active, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Reminders extends Table with TableInfo<Reminders, Reminder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Reminders(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (kind IN (\'workout\', \'hydration\'))',
  );
  static const VerificationMeta _hourMeta = const VerificationMeta('hour');
  late final GeneratedColumn<int> hour = GeneratedColumn<int>(
    'hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (hour BETWEEN 0 AND 23)',
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  late final GeneratedColumn<int> minute = GeneratedColumn<int>(
    'minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (minute BETWEEN 0 AND 59)',
  );
  static const VerificationMeta _weekdaysMaskMeta = const VerificationMeta(
    'weekdaysMask',
  );
  late final GeneratedColumn<int> weekdaysMask = GeneratedColumn<int>(
    'weekdays_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (weekdays_mask BETWEEN 1 AND 127)',
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  late final GeneratedColumn<int> enabled = GeneratedColumn<int>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (enabled IN (0, 1))',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    hour,
    minute,
    weekdaysMask,
    enabled,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Reminder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('hour')) {
      context.handle(
        _hourMeta,
        hour.isAcceptableOrUnknown(data['hour']!, _hourMeta),
      );
    } else if (isInserting) {
      context.missing(_hourMeta);
    }
    if (data.containsKey('minute')) {
      context.handle(
        _minuteMeta,
        minute.isAcceptableOrUnknown(data['minute']!, _minuteMeta),
      );
    } else if (isInserting) {
      context.missing(_minuteMeta);
    }
    if (data.containsKey('weekdays_mask')) {
      context.handle(
        _weekdaysMaskMeta,
        weekdaysMask.isAcceptableOrUnknown(
          data['weekdays_mask']!,
          _weekdaysMaskMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weekdaysMaskMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    } else if (isInserting) {
      context.missing(_enabledMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Reminder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reminder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      hour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hour'],
      )!,
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minute'],
      )!,
      weekdaysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekdays_mask'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}enabled'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  Reminders createAlias(String alias) {
    return Reminders(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Reminder extends DataClass implements Insertable<Reminder> {
  final String? id;
  final String kind;
  final int hour;
  final int minute;
  final int weekdaysMask;
  final int enabled;
  final int updatedAt;
  const Reminder({
    this.id,
    required this.kind,
    required this.hour,
    required this.minute,
    required this.weekdaysMask,
    required this.enabled,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['kind'] = Variable<String>(kind);
    map['hour'] = Variable<int>(hour);
    map['minute'] = Variable<int>(minute);
    map['weekdays_mask'] = Variable<int>(weekdaysMask);
    map['enabled'] = Variable<int>(enabled);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  RemindersCompanion toCompanion(bool nullToAbsent) {
    return RemindersCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      kind: Value(kind),
      hour: Value(hour),
      minute: Value(minute),
      weekdaysMask: Value(weekdaysMask),
      enabled: Value(enabled),
      updatedAt: Value(updatedAt),
    );
  }

  factory Reminder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Reminder(
      id: serializer.fromJson<String?>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      hour: serializer.fromJson<int>(json['hour']),
      minute: serializer.fromJson<int>(json['minute']),
      weekdaysMask: serializer.fromJson<int>(json['weekdays_mask']),
      enabled: serializer.fromJson<int>(json['enabled']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'kind': serializer.toJson<String>(kind),
      'hour': serializer.toJson<int>(hour),
      'minute': serializer.toJson<int>(minute),
      'weekdays_mask': serializer.toJson<int>(weekdaysMask),
      'enabled': serializer.toJson<int>(enabled),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  Reminder copyWith({
    Value<String?> id = const Value.absent(),
    String? kind,
    int? hour,
    int? minute,
    int? weekdaysMask,
    int? enabled,
    int? updatedAt,
  }) => Reminder(
    id: id.present ? id.value : this.id,
    kind: kind ?? this.kind,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
    weekdaysMask: weekdaysMask ?? this.weekdaysMask,
    enabled: enabled ?? this.enabled,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Reminder copyWithCompanion(RemindersCompanion data) {
    return Reminder(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      hour: data.hour.present ? data.hour.value : this.hour,
      minute: data.minute.present ? data.minute.value : this.minute,
      weekdaysMask: data.weekdaysMask.present
          ? data.weekdaysMask.value
          : this.weekdaysMask,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Reminder(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('weekdaysMask: $weekdaysMask, ')
          ..write('enabled: $enabled, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, kind, hour, minute, weekdaysMask, enabled, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Reminder &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.hour == this.hour &&
          other.minute == this.minute &&
          other.weekdaysMask == this.weekdaysMask &&
          other.enabled == this.enabled &&
          other.updatedAt == this.updatedAt);
}

class RemindersCompanion extends UpdateCompanion<Reminder> {
  final Value<String?> id;
  final Value<String> kind;
  final Value<int> hour;
  final Value<int> minute;
  final Value<int> weekdaysMask;
  final Value<int> enabled;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const RemindersCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.hour = const Value.absent(),
    this.minute = const Value.absent(),
    this.weekdaysMask = const Value.absent(),
    this.enabled = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RemindersCompanion.insert({
    this.id = const Value.absent(),
    required String kind,
    required int hour,
    required int minute,
    required int weekdaysMask,
    required int enabled,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : kind = Value(kind),
       hour = Value(hour),
       minute = Value(minute),
       weekdaysMask = Value(weekdaysMask),
       enabled = Value(enabled),
       updatedAt = Value(updatedAt);
  static Insertable<Reminder> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<int>? hour,
    Expression<int>? minute,
    Expression<int>? weekdaysMask,
    Expression<int>? enabled,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (hour != null) 'hour': hour,
      if (minute != null) 'minute': minute,
      if (weekdaysMask != null) 'weekdays_mask': weekdaysMask,
      if (enabled != null) 'enabled': enabled,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RemindersCompanion copyWith({
    Value<String?>? id,
    Value<String>? kind,
    Value<int>? hour,
    Value<int>? minute,
    Value<int>? weekdaysMask,
    Value<int>? enabled,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return RemindersCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      weekdaysMask: weekdaysMask ?? this.weekdaysMask,
      enabled: enabled ?? this.enabled,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (hour.present) {
      map['hour'] = Variable<int>(hour.value);
    }
    if (minute.present) {
      map['minute'] = Variable<int>(minute.value);
    }
    if (weekdaysMask.present) {
      map['weekdays_mask'] = Variable<int>(weekdaysMask.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<int>(enabled.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemindersCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('weekdaysMask: $weekdaysMask, ')
          ..write('enabled: $enabled, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class AppSettings extends Table with TableInfo<AppSettings, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  AppSettings(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _valueJsonMeta = const VerificationMeta(
    'valueJson',
  );
  late final GeneratedColumn<String> valueJson = GeneratedColumn<String>(
    'value_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [key, valueJson, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    }
    if (data.containsKey('value_json')) {
      context.handle(
        _valueJsonMeta,
        valueJson.isAcceptableOrUnknown(data['value_json']!, _valueJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_valueJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      ),
      valueJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  AppSettings createAlias(String alias) {
    return AppSettings(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String? key;
  final String valueJson;
  final int updatedAt;
  const AppSetting({
    this.key,
    required this.valueJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || key != null) {
      map['key'] = Variable<String>(key);
    }
    map['value_json'] = Variable<String>(valueJson);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      key: key == null && nullToAbsent ? const Value.absent() : Value(key),
      valueJson: Value(valueJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      key: serializer.fromJson<String?>(json['key']),
      valueJson: serializer.fromJson<String>(json['value_json']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String?>(key),
      'value_json': serializer.toJson<String>(valueJson),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  AppSetting copyWith({
    Value<String?> key = const Value.absent(),
    String? valueJson,
    int? updatedAt,
  }) => AppSetting(
    key: key.present ? key.value : this.key,
    valueJson: valueJson ?? this.valueJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      key: data.key.present ? data.key.value : this.key,
      valueJson: data.valueJson.present ? data.valueJson.value : this.valueJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('key: $key, ')
          ..write('valueJson: $valueJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, valueJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.key == this.key &&
          other.valueJson == this.valueJson &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String?> key;
  final Value<String> valueJson;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.valueJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.key = const Value.absent(),
    required String valueJson,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : valueJson = Value(valueJson),
       updatedAt = Value(updatedAt);
  static Insertable<AppSetting> custom({
    Expression<String>? key,
    Expression<String>? valueJson,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (valueJson != null) 'value_json': valueJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String?>? key,
    Value<String>? valueJson,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      valueJson: valueJson ?? this.valueJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (valueJson.present) {
      map['value_json'] = Variable<String>(valueJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('valueJson: $valueJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class PurchaseEntitlements extends Table
    with TableInfo<PurchaseEntitlements, PurchaseEntitlement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  PurchaseEntitlements(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _displayStateMeta = const VerificationMeta(
    'displayState',
  );
  late final GeneratedColumn<String> displayState = GeneratedColumn<String>(
    'display_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (display_state IN (\'unknown\', \'pending\', \'observed\', \'stale\', \'inactive\'))',
  );
  static const VerificationMeta _lastObservedAtMeta = const VerificationMeta(
    'lastObservedAt',
  );
  late final GeneratedColumn<int> lastObservedAt = GeneratedColumn<int>(
    'last_observed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    productId,
    displayState,
    lastObservedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchase_entitlements';
  @override
  VerificationContext validateIntegrity(
    Insertable<PurchaseEntitlement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    }
    if (data.containsKey('display_state')) {
      context.handle(
        _displayStateMeta,
        displayState.isAcceptableOrUnknown(
          data['display_state']!,
          _displayStateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayStateMeta);
    }
    if (data.containsKey('last_observed_at')) {
      context.handle(
        _lastObservedAtMeta,
        lastObservedAt.isAcceptableOrUnknown(
          data['last_observed_at']!,
          _lastObservedAtMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {productId};
  @override
  PurchaseEntitlement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PurchaseEntitlement(
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      ),
      displayState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_state'],
      )!,
      lastObservedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_observed_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  PurchaseEntitlements createAlias(String alias) {
    return PurchaseEntitlements(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class PurchaseEntitlement extends DataClass
    implements Insertable<PurchaseEntitlement> {
  final String? productId;
  final String displayState;
  final int? lastObservedAt;
  final int updatedAt;
  const PurchaseEntitlement({
    this.productId,
    required this.displayState,
    this.lastObservedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || productId != null) {
      map['product_id'] = Variable<String>(productId);
    }
    map['display_state'] = Variable<String>(displayState);
    if (!nullToAbsent || lastObservedAt != null) {
      map['last_observed_at'] = Variable<int>(lastObservedAt);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  PurchaseEntitlementsCompanion toCompanion(bool nullToAbsent) {
    return PurchaseEntitlementsCompanion(
      productId: productId == null && nullToAbsent
          ? const Value.absent()
          : Value(productId),
      displayState: Value(displayState),
      lastObservedAt: lastObservedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastObservedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PurchaseEntitlement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PurchaseEntitlement(
      productId: serializer.fromJson<String?>(json['product_id']),
      displayState: serializer.fromJson<String>(json['display_state']),
      lastObservedAt: serializer.fromJson<int?>(json['last_observed_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'product_id': serializer.toJson<String?>(productId),
      'display_state': serializer.toJson<String>(displayState),
      'last_observed_at': serializer.toJson<int?>(lastObservedAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  PurchaseEntitlement copyWith({
    Value<String?> productId = const Value.absent(),
    String? displayState,
    Value<int?> lastObservedAt = const Value.absent(),
    int? updatedAt,
  }) => PurchaseEntitlement(
    productId: productId.present ? productId.value : this.productId,
    displayState: displayState ?? this.displayState,
    lastObservedAt: lastObservedAt.present
        ? lastObservedAt.value
        : this.lastObservedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PurchaseEntitlement copyWithCompanion(PurchaseEntitlementsCompanion data) {
    return PurchaseEntitlement(
      productId: data.productId.present ? data.productId.value : this.productId,
      displayState: data.displayState.present
          ? data.displayState.value
          : this.displayState,
      lastObservedAt: data.lastObservedAt.present
          ? data.lastObservedAt.value
          : this.lastObservedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseEntitlement(')
          ..write('productId: $productId, ')
          ..write('displayState: $displayState, ')
          ..write('lastObservedAt: $lastObservedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(productId, displayState, lastObservedAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PurchaseEntitlement &&
          other.productId == this.productId &&
          other.displayState == this.displayState &&
          other.lastObservedAt == this.lastObservedAt &&
          other.updatedAt == this.updatedAt);
}

class PurchaseEntitlementsCompanion
    extends UpdateCompanion<PurchaseEntitlement> {
  final Value<String?> productId;
  final Value<String> displayState;
  final Value<int?> lastObservedAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const PurchaseEntitlementsCompanion({
    this.productId = const Value.absent(),
    this.displayState = const Value.absent(),
    this.lastObservedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PurchaseEntitlementsCompanion.insert({
    this.productId = const Value.absent(),
    required String displayState,
    this.lastObservedAt = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : displayState = Value(displayState),
       updatedAt = Value(updatedAt);
  static Insertable<PurchaseEntitlement> custom({
    Expression<String>? productId,
    Expression<String>? displayState,
    Expression<int>? lastObservedAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (productId != null) 'product_id': productId,
      if (displayState != null) 'display_state': displayState,
      if (lastObservedAt != null) 'last_observed_at': lastObservedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PurchaseEntitlementsCompanion copyWith({
    Value<String?>? productId,
    Value<String>? displayState,
    Value<int?>? lastObservedAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return PurchaseEntitlementsCompanion(
      productId: productId ?? this.productId,
      displayState: displayState ?? this.displayState,
      lastObservedAt: lastObservedAt ?? this.lastObservedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (displayState.present) {
      map['display_state'] = Variable<String>(displayState.value);
    }
    if (lastObservedAt.present) {
      map['last_observed_at'] = Variable<int>(lastObservedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseEntitlementsCompanion(')
          ..write('productId: $productId, ')
          ..write('displayState: $displayState, ')
          ..write('lastObservedAt: $lastObservedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class BackupHistory extends Table
    with TableInfo<BackupHistory, BackupHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  BackupHistory(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (operation IN (\'export\', \'restore\'))',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (status IN (\'success\', \'failed\'))',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _formatVersionMeta = const VerificationMeta(
    'formatVersion',
  );
  late final GeneratedColumn<int> formatVersion = GeneratedColumn<int>(
    'format_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    operation,
    status,
    createdAt,
    formatVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<BackupHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('format_version')) {
      context.handle(
        _formatVersionMeta,
        formatVersion.isAcceptableOrUnknown(
          data['format_version']!,
          _formatVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_formatVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BackupHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      formatVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}format_version'],
      )!,
    );
  }

  @override
  BackupHistory createAlias(String alias) {
    return BackupHistory(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class BackupHistoryData extends DataClass
    implements Insertable<BackupHistoryData> {
  final String? id;
  final String operation;
  final String status;
  final int createdAt;
  final int formatVersion;
  const BackupHistoryData({
    this.id,
    required this.operation,
    required this.status,
    required this.createdAt,
    required this.formatVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    map['operation'] = Variable<String>(operation);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<int>(createdAt);
    map['format_version'] = Variable<int>(formatVersion);
    return map;
  }

  BackupHistoryCompanion toCompanion(bool nullToAbsent) {
    return BackupHistoryCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      operation: Value(operation),
      status: Value(status),
      createdAt: Value(createdAt),
      formatVersion: Value(formatVersion),
    );
  }

  factory BackupHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupHistoryData(
      id: serializer.fromJson<String?>(json['id']),
      operation: serializer.fromJson<String>(json['operation']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      formatVersion: serializer.fromJson<int>(json['format_version']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'operation': serializer.toJson<String>(operation),
      'status': serializer.toJson<String>(status),
      'created_at': serializer.toJson<int>(createdAt),
      'format_version': serializer.toJson<int>(formatVersion),
    };
  }

  BackupHistoryData copyWith({
    Value<String?> id = const Value.absent(),
    String? operation,
    String? status,
    int? createdAt,
    int? formatVersion,
  }) => BackupHistoryData(
    id: id.present ? id.value : this.id,
    operation: operation ?? this.operation,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    formatVersion: formatVersion ?? this.formatVersion,
  );
  BackupHistoryData copyWithCompanion(BackupHistoryCompanion data) {
    return BackupHistoryData(
      id: data.id.present ? data.id.value : this.id,
      operation: data.operation.present ? data.operation.value : this.operation,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      formatVersion: data.formatVersion.present
          ? data.formatVersion.value
          : this.formatVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupHistoryData(')
          ..write('id: $id, ')
          ..write('operation: $operation, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('formatVersion: $formatVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, operation, status, createdAt, formatVersion);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupHistoryData &&
          other.id == this.id &&
          other.operation == this.operation &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.formatVersion == this.formatVersion);
}

class BackupHistoryCompanion extends UpdateCompanion<BackupHistoryData> {
  final Value<String?> id;
  final Value<String> operation;
  final Value<String> status;
  final Value<int> createdAt;
  final Value<int> formatVersion;
  final Value<int> rowid;
  const BackupHistoryCompanion({
    this.id = const Value.absent(),
    this.operation = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.formatVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BackupHistoryCompanion.insert({
    this.id = const Value.absent(),
    required String operation,
    required String status,
    required int createdAt,
    required int formatVersion,
    this.rowid = const Value.absent(),
  }) : operation = Value(operation),
       status = Value(status),
       createdAt = Value(createdAt),
       formatVersion = Value(formatVersion);
  static Insertable<BackupHistoryData> custom({
    Expression<String>? id,
    Expression<String>? operation,
    Expression<String>? status,
    Expression<int>? createdAt,
    Expression<int>? formatVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (formatVersion != null) 'format_version': formatVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BackupHistoryCompanion copyWith({
    Value<String?>? id,
    Value<String>? operation,
    Value<String>? status,
    Value<int>? createdAt,
    Value<int>? formatVersion,
    Value<int>? rowid,
  }) {
    return BackupHistoryCompanion(
      id: id ?? this.id,
      operation: operation ?? this.operation,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      formatVersion: formatVersion ?? this.formatVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (formatVersion.present) {
      map['format_version'] = Variable<int>(formatVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackupHistoryCompanion(')
          ..write('id: $id, ')
          ..write('operation: $operation, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('formatVersion: $formatVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class SeedMetadata extends Table
    with TableInfo<SeedMetadata, SeedMetadataData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  SeedMetadata(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _contentKeyMeta = const VerificationMeta(
    'contentKey',
  );
  late final GeneratedColumn<String> contentKey = GeneratedColumn<String>(
    'content_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _checksumMeta = const VerificationMeta(
    'checksum',
  );
  late final GeneratedColumn<String> checksum = GeneratedColumn<String>(
    'checksum',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _appliedAtMeta = const VerificationMeta(
    'appliedAt',
  );
  late final GeneratedColumn<int> appliedAt = GeneratedColumn<int>(
    'applied_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    contentKey,
    version,
    checksum,
    appliedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'seed_metadata';
  @override
  VerificationContext validateIntegrity(
    Insertable<SeedMetadataData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('content_key')) {
      context.handle(
        _contentKeyMeta,
        contentKey.isAcceptableOrUnknown(data['content_key']!, _contentKeyMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('checksum')) {
      context.handle(
        _checksumMeta,
        checksum.isAcceptableOrUnknown(data['checksum']!, _checksumMeta),
      );
    } else if (isInserting) {
      context.missing(_checksumMeta);
    }
    if (data.containsKey('applied_at')) {
      context.handle(
        _appliedAtMeta,
        appliedAt.isAcceptableOrUnknown(data['applied_at']!, _appliedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_appliedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {contentKey};
  @override
  SeedMetadataData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SeedMetadataData(
      contentKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_key'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      checksum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checksum'],
      )!,
      appliedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}applied_at'],
      )!,
    );
  }

  @override
  SeedMetadata createAlias(String alias) {
    return SeedMetadata(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class SeedMetadataData extends DataClass
    implements Insertable<SeedMetadataData> {
  final String? contentKey;
  final int version;
  final String checksum;
  final int appliedAt;
  const SeedMetadataData({
    this.contentKey,
    required this.version,
    required this.checksum,
    required this.appliedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || contentKey != null) {
      map['content_key'] = Variable<String>(contentKey);
    }
    map['version'] = Variable<int>(version);
    map['checksum'] = Variable<String>(checksum);
    map['applied_at'] = Variable<int>(appliedAt);
    return map;
  }

  SeedMetadataCompanion toCompanion(bool nullToAbsent) {
    return SeedMetadataCompanion(
      contentKey: contentKey == null && nullToAbsent
          ? const Value.absent()
          : Value(contentKey),
      version: Value(version),
      checksum: Value(checksum),
      appliedAt: Value(appliedAt),
    );
  }

  factory SeedMetadataData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SeedMetadataData(
      contentKey: serializer.fromJson<String?>(json['content_key']),
      version: serializer.fromJson<int>(json['version']),
      checksum: serializer.fromJson<String>(json['checksum']),
      appliedAt: serializer.fromJson<int>(json['applied_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'content_key': serializer.toJson<String?>(contentKey),
      'version': serializer.toJson<int>(version),
      'checksum': serializer.toJson<String>(checksum),
      'applied_at': serializer.toJson<int>(appliedAt),
    };
  }

  SeedMetadataData copyWith({
    Value<String?> contentKey = const Value.absent(),
    int? version,
    String? checksum,
    int? appliedAt,
  }) => SeedMetadataData(
    contentKey: contentKey.present ? contentKey.value : this.contentKey,
    version: version ?? this.version,
    checksum: checksum ?? this.checksum,
    appliedAt: appliedAt ?? this.appliedAt,
  );
  SeedMetadataData copyWithCompanion(SeedMetadataCompanion data) {
    return SeedMetadataData(
      contentKey: data.contentKey.present
          ? data.contentKey.value
          : this.contentKey,
      version: data.version.present ? data.version.value : this.version,
      checksum: data.checksum.present ? data.checksum.value : this.checksum,
      appliedAt: data.appliedAt.present ? data.appliedAt.value : this.appliedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SeedMetadataData(')
          ..write('contentKey: $contentKey, ')
          ..write('version: $version, ')
          ..write('checksum: $checksum, ')
          ..write('appliedAt: $appliedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(contentKey, version, checksum, appliedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SeedMetadataData &&
          other.contentKey == this.contentKey &&
          other.version == this.version &&
          other.checksum == this.checksum &&
          other.appliedAt == this.appliedAt);
}

class SeedMetadataCompanion extends UpdateCompanion<SeedMetadataData> {
  final Value<String?> contentKey;
  final Value<int> version;
  final Value<String> checksum;
  final Value<int> appliedAt;
  final Value<int> rowid;
  const SeedMetadataCompanion({
    this.contentKey = const Value.absent(),
    this.version = const Value.absent(),
    this.checksum = const Value.absent(),
    this.appliedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SeedMetadataCompanion.insert({
    this.contentKey = const Value.absent(),
    required int version,
    required String checksum,
    required int appliedAt,
    this.rowid = const Value.absent(),
  }) : version = Value(version),
       checksum = Value(checksum),
       appliedAt = Value(appliedAt);
  static Insertable<SeedMetadataData> custom({
    Expression<String>? contentKey,
    Expression<int>? version,
    Expression<String>? checksum,
    Expression<int>? appliedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (contentKey != null) 'content_key': contentKey,
      if (version != null) 'version': version,
      if (checksum != null) 'checksum': checksum,
      if (appliedAt != null) 'applied_at': appliedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SeedMetadataCompanion copyWith({
    Value<String?>? contentKey,
    Value<int>? version,
    Value<String>? checksum,
    Value<int>? appliedAt,
    Value<int>? rowid,
  }) {
    return SeedMetadataCompanion(
      contentKey: contentKey ?? this.contentKey,
      version: version ?? this.version,
      checksum: checksum ?? this.checksum,
      appliedAt: appliedAt ?? this.appliedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (contentKey.present) {
      map['content_key'] = Variable<String>(contentKey.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (checksum.present) {
      map['checksum'] = Variable<String>(checksum.value);
    }
    if (appliedAt.present) {
      map['applied_at'] = Variable<int>(appliedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SeedMetadataCompanion(')
          ..write('contentKey: $contentKey, ')
          ..write('version: $version, ')
          ..write('checksum: $checksum, ')
          ..write('appliedAt: $appliedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final UserProfiles userProfiles = UserProfiles(this);
  late final MuscleGroups muscleGroups = MuscleGroups(this);
  late final Equipment equipment = Equipment(this);
  late final Exercises exercises = Exercises(this);
  late final ExerciseMuscles exerciseMuscles = ExerciseMuscles(this);
  late final ExerciseFavorites exerciseFavorites = ExerciseFavorites(this);
  late final WorkoutPlans workoutPlans = WorkoutPlans(this);
  late final WorkoutPlanDays workoutPlanDays = WorkoutPlanDays(this);
  late final WorkoutPlanExercises workoutPlanExercises = WorkoutPlanExercises(
    this,
  );
  late final WorkoutSessions workoutSessions = WorkoutSessions(this);
  late final SessionExercises sessionExercises = SessionExercises(this);
  late final WorkoutSets workoutSets = WorkoutSets(this);
  late final PersonalRecords personalRecords = PersonalRecords(this);
  late final BodyMeasurements bodyMeasurements = BodyMeasurements(this);
  late final ProgressPhotos progressPhotos = ProgressPhotos(this);
  late final FoodMaster foodMaster = FoodMaster(this);
  late final FoodLogs foodLogs = FoodLogs(this);
  late final WaterLogs waterLogs = WaterLogs(this);
  late final FitnessGoals fitnessGoals = FitnessGoals(this);
  late final Reminders reminders = Reminders(this);
  late final AppSettings appSettings = AppSettings(this);
  late final PurchaseEntitlements purchaseEntitlements = PurchaseEntitlements(
    this,
  );
  late final BackupHistory backupHistory = BackupHistory(this);
  late final SeedMetadata seedMetadata = SeedMetadata(this);
  late final Index exerciseSearch = Index(
    'exercise_search',
    'CREATE INDEX exercise_search ON exercises (search_text)',
  );
  late final Index exerciseMuscleLookup = Index(
    'exercise_muscle_lookup',
    'CREATE INDEX exercise_muscle_lookup ON exercise_muscles (muscle_id, exercise_id)',
  );
  late final Index exerciseEquipmentLookup = Index(
    'exercise_equipment_lookup',
    'CREATE INDEX exercise_equipment_lookup ON exercises (equipment_id, is_archived)',
  );
  late final Index sessionDate = Index(
    'session_date',
    'CREATE INDEX session_date ON workout_sessions (status, local_date)',
  );
  late final Index sessionExerciseLookup = Index(
    'session_exercise_lookup',
    'CREATE INDEX session_exercise_lookup ON session_exercises (exercise_id, session_id)',
  );
  late final Index setPerformed = Index(
    'set_performed',
    'CREATE INDEX set_performed ON workout_sets (completed, performed_at)',
  );
  late final Index bodyDate = Index(
    'body_date',
    'CREATE INDEX body_date ON body_measurements (local_date)',
  );
  late final Index photoDate = Index(
    'photo_date',
    'CREATE INDEX photo_date ON progress_photos (local_date)',
  );
  late final Index foodSearch = Index(
    'food_search',
    'CREATE INDEX food_search ON food_master (search_text)',
  );
  late final Index foodLogDate = Index(
    'food_log_date',
    'CREATE INDEX food_log_date ON food_logs (local_date, meal)',
  );
  late final Index waterLogDate = Index(
    'water_log_date',
    'CREATE INDEX water_log_date ON water_logs (local_date)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfiles,
    muscleGroups,
    equipment,
    exercises,
    exerciseMuscles,
    exerciseFavorites,
    workoutPlans,
    workoutPlanDays,
    workoutPlanExercises,
    workoutSessions,
    sessionExercises,
    workoutSets,
    personalRecords,
    bodyMeasurements,
    progressPhotos,
    foodMaster,
    foodLogs,
    waterLogs,
    fitnessGoals,
    reminders,
    appSettings,
    purchaseEntitlements,
    backupHistory,
    seedMetadata,
    exerciseSearch,
    exerciseMuscleLookup,
    exerciseEquipmentLookup,
    sessionDate,
    sessionExerciseLookup,
    setPerformed,
    bodyDate,
    photoDate,
    foodSearch,
    foodLogDate,
    waterLogDate,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('exercise_muscles', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('exercise_favorites', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workout_plans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_plan_days', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workout_plan_days',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_plan_exercises', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workout_plan_days',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workout_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('session_exercises', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'session_exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_sets', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('personal_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workout_sets',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('personal_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'food_master',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('food_logs', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $UserProfilesCreateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String?> nickname,
      Value<int> adultConfirmed,
      Value<String?> experience,
      Value<String?> goal,
      required int createdAt,
      required int updatedAt,
    });
typedef $UserProfilesUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String?> nickname,
      Value<int> adultConfirmed,
      Value<String?> experience,
      Value<String?> goal,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $UserProfilesFilterComposer
    extends Composer<_$AppDatabase, UserProfiles> {
  $UserProfilesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get adultConfirmed => $composableBuilder(
    column: $table.adultConfirmed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get experience => $composableBuilder(
    column: $table.experience,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $UserProfilesOrderingComposer
    extends Composer<_$AppDatabase, UserProfiles> {
  $UserProfilesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get adultConfirmed => $composableBuilder(
    column: $table.adultConfirmed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get experience => $composableBuilder(
    column: $table.experience,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $UserProfilesAnnotationComposer
    extends Composer<_$AppDatabase, UserProfiles> {
  $UserProfilesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nickname =>
      $composableBuilder(column: $table.nickname, builder: (column) => column);

  GeneratedColumn<int> get adultConfirmed => $composableBuilder(
    column: $table.adultConfirmed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get experience => $composableBuilder(
    column: $table.experience,
    builder: (column) => column,
  );

  GeneratedColumn<String> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $UserProfilesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          UserProfiles,
          UserProfile,
          $UserProfilesFilterComposer,
          $UserProfilesOrderingComposer,
          $UserProfilesAnnotationComposer,
          $UserProfilesCreateCompanionBuilder,
          $UserProfilesUpdateCompanionBuilder,
          (
            UserProfile,
            BaseReferences<_$AppDatabase, UserProfiles, UserProfile>,
          ),
          UserProfile,
          PrefetchHooks Function()
        > {
  $UserProfilesTableManager(_$AppDatabase db, UserProfiles table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $UserProfilesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $UserProfilesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $UserProfilesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nickname = const Value.absent(),
                Value<int> adultConfirmed = const Value.absent(),
                Value<String?> experience = const Value.absent(),
                Value<String?> goal = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                nickname: nickname,
                adultConfirmed: adultConfirmed,
                experience: experience,
                goal: goal,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nickname = const Value.absent(),
                Value<int> adultConfirmed = const Value.absent(),
                Value<String?> experience = const Value.absent(),
                Value<String?> goal = const Value.absent(),
                required int createdAt,
                required int updatedAt,
              }) => UserProfilesCompanion.insert(
                id: id,
                nickname: nickname,
                adultConfirmed: adultConfirmed,
                experience: experience,
                goal: goal,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<UserProfiles, UserProfile>(table),
                  BaseReferences<_$AppDatabase, UserProfiles, UserProfile>(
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

typedef $UserProfilesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      UserProfiles,
      UserProfile,
      $UserProfilesFilterComposer,
      $UserProfilesOrderingComposer,
      $UserProfilesAnnotationComposer,
      $UserProfilesCreateCompanionBuilder,
      $UserProfilesUpdateCompanionBuilder,
      (UserProfile, BaseReferences<_$AppDatabase, UserProfiles, UserProfile>),
      UserProfile,
      PrefetchHooks Function()
    >;
typedef $MuscleGroupsCreateCompanionBuilder =
    MuscleGroupsCompanion Function({
      Value<String?> id,
      required String name,
      Value<int> rowid,
    });
typedef $MuscleGroupsUpdateCompanionBuilder =
    MuscleGroupsCompanion Function({
      Value<String?> id,
      Value<String> name,
      Value<int> rowid,
    });

final class $MuscleGroupsReferences
    extends BaseReferences<_$AppDatabase, MuscleGroups, MuscleGroup> {
  $MuscleGroupsReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<ExerciseMuscles, List<ExerciseMuscle>>
  _exerciseMusclesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.exerciseMuscles,
    aliasName: 'muscle_groups__id__exercise_muscles__muscle_id',
  );

  $ExerciseMusclesProcessedTableManager get exerciseMusclesRefs {
    final manager = $ExerciseMusclesTableManager(
      $_db,
      $_db.exerciseMuscles,
    ).filter((f) => f.muscleId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(
      _exerciseMusclesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $MuscleGroupsFilterComposer
    extends Composer<_$AppDatabase, MuscleGroups> {
  $MuscleGroupsFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> exerciseMusclesRefs(
    Expression<bool> Function($ExerciseMusclesFilterComposer f) f,
  ) {
    final $ExerciseMusclesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exerciseMuscles,
      getReferencedColumn: (t) => t.muscleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExerciseMusclesFilterComposer(
            $db: $db,
            $table: $db.exerciseMuscles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $MuscleGroupsOrderingComposer
    extends Composer<_$AppDatabase, MuscleGroups> {
  $MuscleGroupsOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $MuscleGroupsAnnotationComposer
    extends Composer<_$AppDatabase, MuscleGroups> {
  $MuscleGroupsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> exerciseMusclesRefs<T extends Object>(
    Expression<T> Function($ExerciseMusclesAnnotationComposer a) f,
  ) {
    final $ExerciseMusclesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exerciseMuscles,
      getReferencedColumn: (t) => t.muscleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExerciseMusclesAnnotationComposer(
            $db: $db,
            $table: $db.exerciseMuscles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $MuscleGroupsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          MuscleGroups,
          MuscleGroup,
          $MuscleGroupsFilterComposer,
          $MuscleGroupsOrderingComposer,
          $MuscleGroupsAnnotationComposer,
          $MuscleGroupsCreateCompanionBuilder,
          $MuscleGroupsUpdateCompanionBuilder,
          (MuscleGroup, $MuscleGroupsReferences),
          MuscleGroup,
          PrefetchHooks Function({bool exerciseMusclesRefs})
        > {
  $MuscleGroupsTableManager(_$AppDatabase db, MuscleGroups table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $MuscleGroupsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $MuscleGroupsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $MuscleGroupsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MuscleGroupsCompanion(id: id, name: name, rowid: rowid),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String name,
                Value<int> rowid = const Value.absent(),
              }) => MuscleGroupsCompanion.insert(
                id: id,
                name: name,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<MuscleGroups, MuscleGroup>(table),
                  $MuscleGroupsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({exerciseMusclesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (exerciseMusclesRefs) db.exerciseMuscles,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (exerciseMusclesRefs)
                    await $_getPrefetchedDataByColumns<
                      MuscleGroup,
                      MuscleGroups,
                      ExerciseMuscle,
                      ExerciseMuscles
                    >(
                      currentTable: table,
                      referencedTable: $MuscleGroupsReferences
                          ._exerciseMusclesRefsTable(db),
                      managerFromTypedResult: (p0) => $MuscleGroupsReferences(
                        db,
                        table,
                        p0,
                      ).exerciseMusclesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'muscle_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $MuscleGroupsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      MuscleGroups,
      MuscleGroup,
      $MuscleGroupsFilterComposer,
      $MuscleGroupsOrderingComposer,
      $MuscleGroupsAnnotationComposer,
      $MuscleGroupsCreateCompanionBuilder,
      $MuscleGroupsUpdateCompanionBuilder,
      (MuscleGroup, $MuscleGroupsReferences),
      MuscleGroup,
      PrefetchHooks Function({bool exerciseMusclesRefs})
    >;
typedef $EquipmentCreateCompanionBuilder =
    EquipmentCompanion Function({
      Value<String?> id,
      required String name,
      Value<int> rowid,
    });
typedef $EquipmentUpdateCompanionBuilder =
    EquipmentCompanion Function({
      Value<String?> id,
      Value<String> name,
      Value<int> rowid,
    });

final class $EquipmentReferences
    extends BaseReferences<_$AppDatabase, Equipment, EquipmentData> {
  $EquipmentReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<Exercises, List<Exercise>> _exercisesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.exercises,
    aliasName: 'equipment__id__exercises__equipment_id',
  );

  $ExercisesProcessedTableManager get exercisesRefs {
    final manager = $ExercisesTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.equipmentId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(_exercisesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $EquipmentFilterComposer extends Composer<_$AppDatabase, Equipment> {
  $EquipmentFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> exercisesRefs(
    Expression<bool> Function($ExercisesFilterComposer f) f,
  ) {
    final $ExercisesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.equipmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $EquipmentOrderingComposer extends Composer<_$AppDatabase, Equipment> {
  $EquipmentOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $EquipmentAnnotationComposer extends Composer<_$AppDatabase, Equipment> {
  $EquipmentAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> exercisesRefs<T extends Object>(
    Expression<T> Function($ExercisesAnnotationComposer a) f,
  ) {
    final $ExercisesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.equipmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $EquipmentTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Equipment,
          EquipmentData,
          $EquipmentFilterComposer,
          $EquipmentOrderingComposer,
          $EquipmentAnnotationComposer,
          $EquipmentCreateCompanionBuilder,
          $EquipmentUpdateCompanionBuilder,
          (EquipmentData, $EquipmentReferences),
          EquipmentData,
          PrefetchHooks Function({bool exercisesRefs})
        > {
  $EquipmentTableManager(_$AppDatabase db, Equipment table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $EquipmentFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $EquipmentOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $EquipmentAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EquipmentCompanion(id: id, name: name, rowid: rowid),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String name,
                Value<int> rowid = const Value.absent(),
              }) => EquipmentCompanion.insert(id: id, name: name, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Equipment, EquipmentData>(table),
                  $EquipmentReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({exercisesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (exercisesRefs) db.exercises],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (exercisesRefs)
                    await $_getPrefetchedDataByColumns<
                      EquipmentData,
                      Equipment,
                      Exercise,
                      Exercises
                    >(
                      currentTable: table,
                      referencedTable: $EquipmentReferences._exercisesRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $EquipmentReferences(db, table, p0).exercisesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'equipment_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $EquipmentProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Equipment,
      EquipmentData,
      $EquipmentFilterComposer,
      $EquipmentOrderingComposer,
      $EquipmentAnnotationComposer,
      $EquipmentCreateCompanionBuilder,
      $EquipmentUpdateCompanionBuilder,
      (EquipmentData, $EquipmentReferences),
      EquipmentData,
      PrefetchHooks Function({bool exercisesRefs})
    >;
typedef $ExercisesCreateCompanionBuilder =
    ExercisesCompanion Function({
      Value<String?> id,
      required String name,
      required String searchText,
      Value<String?> equipmentId,
      required String category,
      Value<String?> difficulty,
      required String loadMode,
      required String instructions,
      Value<String?> cautions,
      Value<String?> assetPath,
      Value<String?> assetAlt,
      Value<String?> sourceRef,
      Value<int> contentVersion,
      Value<int> isCustom,
      Value<int> isArchived,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $ExercisesUpdateCompanionBuilder =
    ExercisesCompanion Function({
      Value<String?> id,
      Value<String> name,
      Value<String> searchText,
      Value<String?> equipmentId,
      Value<String> category,
      Value<String?> difficulty,
      Value<String> loadMode,
      Value<String> instructions,
      Value<String?> cautions,
      Value<String?> assetPath,
      Value<String?> assetAlt,
      Value<String?> sourceRef,
      Value<int> contentVersion,
      Value<int> isCustom,
      Value<int> isArchived,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $ExercisesReferences
    extends BaseReferences<_$AppDatabase, Exercises, Exercise> {
  $ExercisesReferences(super.$_db, super.$_table, super.$_typedResult);

  static Equipment _equipmentIdTable(_$AppDatabase db) =>
      db.equipment.createAlias('exercises__equipment_id__equipment__id');

  $EquipmentProcessedTableManager? get equipmentId {
    final $_column = $_itemColumn<String>('equipment_id');
    if ($_column == null) return null;
    final manager = $EquipmentTableManager(
      $_db,
      $_db.equipment,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_equipmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<ExerciseMuscles, List<ExerciseMuscle>>
  _exerciseMusclesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.exerciseMuscles,
    aliasName: 'exercises__id__exercise_muscles__exercise_id',
  );

  $ExerciseMusclesProcessedTableManager get exerciseMusclesRefs {
    final manager = $ExerciseMusclesTableManager(
      $_db,
      $_db.exerciseMuscles,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(
      _exerciseMusclesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<ExerciseFavorites, List<ExerciseFavorite>>
  _exerciseFavoritesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.exerciseFavorites,
        aliasName: 'exercises__id__exercise_favorites__exercise_id',
      );

  $ExerciseFavoritesProcessedTableManager get exerciseFavoritesRefs {
    final manager = $ExerciseFavoritesTableManager(
      $_db,
      $_db.exerciseFavorites,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(
      _exerciseFavoritesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<WorkoutPlanExercises, List<WorkoutPlanExercise>>
  _workoutPlanExercisesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.workoutPlanExercises,
        aliasName: 'exercises__id__workout_plan_exercises__exercise_id',
      );

  $WorkoutPlanExercisesProcessedTableManager get workoutPlanExercisesRefs {
    final manager = $WorkoutPlanExercisesTableManager(
      $_db,
      $_db.workoutPlanExercises,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(
      _workoutPlanExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<SessionExercises, List<SessionExercise>>
  _sessionExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sessionExercises,
    aliasName: 'exercises__id__session_exercises__exercise_id',
  );

  $SessionExercisesProcessedTableManager get sessionExercisesRefs {
    final manager = $SessionExercisesTableManager(
      $_db,
      $_db.sessionExercises,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(
      _sessionExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<PersonalRecords, List<PersonalRecord>>
  _personalRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.personalRecords,
    aliasName: 'exercises__id__personal_records__exercise_id',
  );

  $PersonalRecordsProcessedTableManager get personalRecordsRefs {
    final manager = $PersonalRecordsTableManager(
      $_db,
      $_db.personalRecords,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(
      _personalRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $ExercisesFilterComposer extends Composer<_$AppDatabase, Exercises> {
  $ExercisesFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loadMode => $composableBuilder(
    column: $table.loadMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cautions => $composableBuilder(
    column: $table.cautions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assetPath => $composableBuilder(
    column: $table.assetPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assetAlt => $composableBuilder(
    column: $table.assetAlt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceRef => $composableBuilder(
    column: $table.sourceRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $EquipmentFilterComposer get equipmentId {
    final $EquipmentFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.equipmentId,
      referencedTable: $db.equipment,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EquipmentFilterComposer(
            $db: $db,
            $table: $db.equipment,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> exerciseMusclesRefs(
    Expression<bool> Function($ExerciseMusclesFilterComposer f) f,
  ) {
    final $ExerciseMusclesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exerciseMuscles,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExerciseMusclesFilterComposer(
            $db: $db,
            $table: $db.exerciseMuscles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> exerciseFavoritesRefs(
    Expression<bool> Function($ExerciseFavoritesFilterComposer f) f,
  ) {
    final $ExerciseFavoritesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exerciseFavorites,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExerciseFavoritesFilterComposer(
            $db: $db,
            $table: $db.exerciseFavorites,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> workoutPlanExercisesRefs(
    Expression<bool> Function($WorkoutPlanExercisesFilterComposer f) f,
  ) {
    final $WorkoutPlanExercisesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutPlanExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanExercisesFilterComposer(
            $db: $db,
            $table: $db.workoutPlanExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sessionExercisesRefs(
    Expression<bool> Function($SessionExercisesFilterComposer f) f,
  ) {
    final $SessionExercisesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SessionExercisesFilterComposer(
            $db: $db,
            $table: $db.sessionExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> personalRecordsRefs(
    Expression<bool> Function($PersonalRecordsFilterComposer f) f,
  ) {
    final $PersonalRecordsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.personalRecords,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $PersonalRecordsFilterComposer(
            $db: $db,
            $table: $db.personalRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $ExercisesOrderingComposer extends Composer<_$AppDatabase, Exercises> {
  $ExercisesOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loadMode => $composableBuilder(
    column: $table.loadMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cautions => $composableBuilder(
    column: $table.cautions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assetPath => $composableBuilder(
    column: $table.assetPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assetAlt => $composableBuilder(
    column: $table.assetAlt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceRef => $composableBuilder(
    column: $table.sourceRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $EquipmentOrderingComposer get equipmentId {
    final $EquipmentOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.equipmentId,
      referencedTable: $db.equipment,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EquipmentOrderingComposer(
            $db: $db,
            $table: $db.equipment,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ExercisesAnnotationComposer extends Composer<_$AppDatabase, Exercises> {
  $ExercisesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get loadMode =>
      $composableBuilder(column: $table.loadMode, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cautions =>
      $composableBuilder(column: $table.cautions, builder: (column) => column);

  GeneratedColumn<String> get assetPath =>
      $composableBuilder(column: $table.assetPath, builder: (column) => column);

  GeneratedColumn<String> get assetAlt =>
      $composableBuilder(column: $table.assetAlt, builder: (column) => column);

  GeneratedColumn<String> get sourceRef =>
      $composableBuilder(column: $table.sourceRef, builder: (column) => column);

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<int> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $EquipmentAnnotationComposer get equipmentId {
    final $EquipmentAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.equipmentId,
      referencedTable: $db.equipment,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EquipmentAnnotationComposer(
            $db: $db,
            $table: $db.equipment,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> exerciseMusclesRefs<T extends Object>(
    Expression<T> Function($ExerciseMusclesAnnotationComposer a) f,
  ) {
    final $ExerciseMusclesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exerciseMuscles,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExerciseMusclesAnnotationComposer(
            $db: $db,
            $table: $db.exerciseMuscles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> exerciseFavoritesRefs<T extends Object>(
    Expression<T> Function($ExerciseFavoritesAnnotationComposer a) f,
  ) {
    final $ExerciseFavoritesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exerciseFavorites,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExerciseFavoritesAnnotationComposer(
            $db: $db,
            $table: $db.exerciseFavorites,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> workoutPlanExercisesRefs<T extends Object>(
    Expression<T> Function($WorkoutPlanExercisesAnnotationComposer a) f,
  ) {
    final $WorkoutPlanExercisesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutPlanExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanExercisesAnnotationComposer(
            $db: $db,
            $table: $db.workoutPlanExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sessionExercisesRefs<T extends Object>(
    Expression<T> Function($SessionExercisesAnnotationComposer a) f,
  ) {
    final $SessionExercisesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SessionExercisesAnnotationComposer(
            $db: $db,
            $table: $db.sessionExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> personalRecordsRefs<T extends Object>(
    Expression<T> Function($PersonalRecordsAnnotationComposer a) f,
  ) {
    final $PersonalRecordsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.personalRecords,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $PersonalRecordsAnnotationComposer(
            $db: $db,
            $table: $db.personalRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $ExercisesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Exercises,
          Exercise,
          $ExercisesFilterComposer,
          $ExercisesOrderingComposer,
          $ExercisesAnnotationComposer,
          $ExercisesCreateCompanionBuilder,
          $ExercisesUpdateCompanionBuilder,
          (Exercise, $ExercisesReferences),
          Exercise,
          PrefetchHooks Function({
            bool equipmentId,
            bool exerciseMusclesRefs,
            bool exerciseFavoritesRefs,
            bool workoutPlanExercisesRefs,
            bool sessionExercisesRefs,
            bool personalRecordsRefs,
          })
        > {
  $ExercisesTableManager(_$AppDatabase db, Exercises table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ExercisesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ExercisesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ExercisesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> searchText = const Value.absent(),
                Value<String?> equipmentId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> difficulty = const Value.absent(),
                Value<String> loadMode = const Value.absent(),
                Value<String> instructions = const Value.absent(),
                Value<String?> cautions = const Value.absent(),
                Value<String?> assetPath = const Value.absent(),
                Value<String?> assetAlt = const Value.absent(),
                Value<String?> sourceRef = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> isCustom = const Value.absent(),
                Value<int> isArchived = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion(
                id: id,
                name: name,
                searchText: searchText,
                equipmentId: equipmentId,
                category: category,
                difficulty: difficulty,
                loadMode: loadMode,
                instructions: instructions,
                cautions: cautions,
                assetPath: assetPath,
                assetAlt: assetAlt,
                sourceRef: sourceRef,
                contentVersion: contentVersion,
                isCustom: isCustom,
                isArchived: isArchived,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String name,
                required String searchText,
                Value<String?> equipmentId = const Value.absent(),
                required String category,
                Value<String?> difficulty = const Value.absent(),
                required String loadMode,
                required String instructions,
                Value<String?> cautions = const Value.absent(),
                Value<String?> assetPath = const Value.absent(),
                Value<String?> assetAlt = const Value.absent(),
                Value<String?> sourceRef = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<int> isCustom = const Value.absent(),
                Value<int> isArchived = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion.insert(
                id: id,
                name: name,
                searchText: searchText,
                equipmentId: equipmentId,
                category: category,
                difficulty: difficulty,
                loadMode: loadMode,
                instructions: instructions,
                cautions: cautions,
                assetPath: assetPath,
                assetAlt: assetAlt,
                sourceRef: sourceRef,
                contentVersion: contentVersion,
                isCustom: isCustom,
                isArchived: isArchived,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Exercises, Exercise>(table),
                  $ExercisesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                equipmentId = false,
                exerciseMusclesRefs = false,
                exerciseFavoritesRefs = false,
                workoutPlanExercisesRefs = false,
                sessionExercisesRefs = false,
                personalRecordsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (exerciseMusclesRefs) db.exerciseMuscles,
                    if (exerciseFavoritesRefs) db.exerciseFavorites,
                    if (workoutPlanExercisesRefs) db.workoutPlanExercises,
                    if (sessionExercisesRefs) db.sessionExercises,
                    if (personalRecordsRefs) db.personalRecords,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (equipmentId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.equipmentId,
                                    referencedTable: $ExercisesReferences
                                        ._equipmentIdTable(db),
                                    referencedColumn: $ExercisesReferences
                                        ._equipmentIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (exerciseMusclesRefs)
                        await $_getPrefetchedDataByColumns<
                          Exercise,
                          Exercises,
                          ExerciseMuscle,
                          ExerciseMuscles
                        >(
                          currentTable: table,
                          referencedTable: $ExercisesReferences
                              ._exerciseMusclesRefsTable(db),
                          managerFromTypedResult: (p0) => $ExercisesReferences(
                            db,
                            table,
                            p0,
                          ).exerciseMusclesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercise_id',
                          typedResults: items,
                        ),
                      if (exerciseFavoritesRefs)
                        await $_getPrefetchedDataByColumns<
                          Exercise,
                          Exercises,
                          ExerciseFavorite,
                          ExerciseFavorites
                        >(
                          currentTable: table,
                          referencedTable: $ExercisesReferences
                              ._exerciseFavoritesRefsTable(db),
                          managerFromTypedResult: (p0) => $ExercisesReferences(
                            db,
                            table,
                            p0,
                          ).exerciseFavoritesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercise_id',
                          typedResults: items,
                        ),
                      if (workoutPlanExercisesRefs)
                        await $_getPrefetchedDataByColumns<
                          Exercise,
                          Exercises,
                          WorkoutPlanExercise,
                          WorkoutPlanExercises
                        >(
                          currentTable: table,
                          referencedTable: $ExercisesReferences
                              ._workoutPlanExercisesRefsTable(db),
                          managerFromTypedResult: (p0) => $ExercisesReferences(
                            db,
                            table,
                            p0,
                          ).workoutPlanExercisesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercise_id',
                          typedResults: items,
                        ),
                      if (sessionExercisesRefs)
                        await $_getPrefetchedDataByColumns<
                          Exercise,
                          Exercises,
                          SessionExercise,
                          SessionExercises
                        >(
                          currentTable: table,
                          referencedTable: $ExercisesReferences
                              ._sessionExercisesRefsTable(db),
                          managerFromTypedResult: (p0) => $ExercisesReferences(
                            db,
                            table,
                            p0,
                          ).sessionExercisesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercise_id',
                          typedResults: items,
                        ),
                      if (personalRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Exercise,
                          Exercises,
                          PersonalRecord,
                          PersonalRecords
                        >(
                          currentTable: table,
                          referencedTable: $ExercisesReferences
                              ._personalRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $ExercisesReferences(
                            db,
                            table,
                            p0,
                          ).personalRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercise_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $ExercisesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Exercises,
      Exercise,
      $ExercisesFilterComposer,
      $ExercisesOrderingComposer,
      $ExercisesAnnotationComposer,
      $ExercisesCreateCompanionBuilder,
      $ExercisesUpdateCompanionBuilder,
      (Exercise, $ExercisesReferences),
      Exercise,
      PrefetchHooks Function({
        bool equipmentId,
        bool exerciseMusclesRefs,
        bool exerciseFavoritesRefs,
        bool workoutPlanExercisesRefs,
        bool sessionExercisesRefs,
        bool personalRecordsRefs,
      })
    >;
typedef $ExerciseMusclesCreateCompanionBuilder =
    ExerciseMusclesCompanion Function({
      required String exerciseId,
      required String muscleId,
      required String role,
      Value<int> rowid,
    });
typedef $ExerciseMusclesUpdateCompanionBuilder =
    ExerciseMusclesCompanion Function({
      Value<String> exerciseId,
      Value<String> muscleId,
      Value<String> role,
      Value<int> rowid,
    });

final class $ExerciseMusclesReferences
    extends BaseReferences<_$AppDatabase, ExerciseMuscles, ExerciseMuscle> {
  $ExerciseMusclesReferences(super.$_db, super.$_table, super.$_typedResult);

  static Exercises _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias('exercise_muscles__exercise_id__exercises__id');

  $ExercisesProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $ExercisesTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MuscleGroups _muscleIdTable(_$AppDatabase db) => db.muscleGroups
      .createAlias('exercise_muscles__muscle_id__muscle_groups__id');

  $MuscleGroupsProcessedTableManager get muscleId {
    final $_column = $_itemColumn<String>('muscle_id')!;

    final manager = $MuscleGroupsTableManager(
      $_db,
      $_db.muscleGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_muscleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $ExerciseMusclesFilterComposer
    extends Composer<_$AppDatabase, ExerciseMuscles> {
  $ExerciseMusclesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  $ExercisesFilterComposer get exerciseId {
    final $ExercisesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $MuscleGroupsFilterComposer get muscleId {
    final $MuscleGroupsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.muscleId,
      referencedTable: $db.muscleGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $MuscleGroupsFilterComposer(
            $db: $db,
            $table: $db.muscleGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ExerciseMusclesOrderingComposer
    extends Composer<_$AppDatabase, ExerciseMuscles> {
  $ExerciseMusclesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  $ExercisesOrderingComposer get exerciseId {
    final $ExercisesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $MuscleGroupsOrderingComposer get muscleId {
    final $MuscleGroupsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.muscleId,
      referencedTable: $db.muscleGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $MuscleGroupsOrderingComposer(
            $db: $db,
            $table: $db.muscleGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ExerciseMusclesAnnotationComposer
    extends Composer<_$AppDatabase, ExerciseMuscles> {
  $ExerciseMusclesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  $ExercisesAnnotationComposer get exerciseId {
    final $ExercisesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $MuscleGroupsAnnotationComposer get muscleId {
    final $MuscleGroupsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.muscleId,
      referencedTable: $db.muscleGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $MuscleGroupsAnnotationComposer(
            $db: $db,
            $table: $db.muscleGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ExerciseMusclesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ExerciseMuscles,
          ExerciseMuscle,
          $ExerciseMusclesFilterComposer,
          $ExerciseMusclesOrderingComposer,
          $ExerciseMusclesAnnotationComposer,
          $ExerciseMusclesCreateCompanionBuilder,
          $ExerciseMusclesUpdateCompanionBuilder,
          (ExerciseMuscle, $ExerciseMusclesReferences),
          ExerciseMuscle,
          PrefetchHooks Function({bool exerciseId, bool muscleId})
        > {
  $ExerciseMusclesTableManager(_$AppDatabase db, ExerciseMuscles table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ExerciseMusclesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ExerciseMusclesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ExerciseMusclesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> exerciseId = const Value.absent(),
                Value<String> muscleId = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciseMusclesCompanion(
                exerciseId: exerciseId,
                muscleId: muscleId,
                role: role,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String exerciseId,
                required String muscleId,
                required String role,
                Value<int> rowid = const Value.absent(),
              }) => ExerciseMusclesCompanion.insert(
                exerciseId: exerciseId,
                muscleId: muscleId,
                role: role,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ExerciseMuscles, ExerciseMuscle>(table),
                  $ExerciseMusclesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({exerciseId = false, muscleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (exerciseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.exerciseId,
                                referencedTable: $ExerciseMusclesReferences
                                    ._exerciseIdTable(db),
                                referencedColumn: $ExerciseMusclesReferences
                                    ._exerciseIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (muscleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.muscleId,
                                referencedTable: $ExerciseMusclesReferences
                                    ._muscleIdTable(db),
                                referencedColumn: $ExerciseMusclesReferences
                                    ._muscleIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $ExerciseMusclesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ExerciseMuscles,
      ExerciseMuscle,
      $ExerciseMusclesFilterComposer,
      $ExerciseMusclesOrderingComposer,
      $ExerciseMusclesAnnotationComposer,
      $ExerciseMusclesCreateCompanionBuilder,
      $ExerciseMusclesUpdateCompanionBuilder,
      (ExerciseMuscle, $ExerciseMusclesReferences),
      ExerciseMuscle,
      PrefetchHooks Function({bool exerciseId, bool muscleId})
    >;
typedef $ExerciseFavoritesCreateCompanionBuilder =
    ExerciseFavoritesCompanion Function({
      Value<String?> exerciseId,
      required int createdAt,
      Value<int> rowid,
    });
typedef $ExerciseFavoritesUpdateCompanionBuilder =
    ExerciseFavoritesCompanion Function({
      Value<String?> exerciseId,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $ExerciseFavoritesReferences
    extends BaseReferences<_$AppDatabase, ExerciseFavorites, ExerciseFavorite> {
  $ExerciseFavoritesReferences(super.$_db, super.$_table, super.$_typedResult);

  static Exercises _exerciseIdTable(_$AppDatabase db) => db.exercises
      .createAlias('exercise_favorites__exercise_id__exercises__id');

  $ExercisesProcessedTableManager? get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id');
    if ($_column == null) return null;
    final manager = $ExercisesTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $ExerciseFavoritesFilterComposer
    extends Composer<_$AppDatabase, ExerciseFavorites> {
  $ExerciseFavoritesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $ExercisesFilterComposer get exerciseId {
    final $ExercisesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ExerciseFavoritesOrderingComposer
    extends Composer<_$AppDatabase, ExerciseFavorites> {
  $ExerciseFavoritesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $ExercisesOrderingComposer get exerciseId {
    final $ExercisesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ExerciseFavoritesAnnotationComposer
    extends Composer<_$AppDatabase, ExerciseFavorites> {
  $ExerciseFavoritesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $ExercisesAnnotationComposer get exerciseId {
    final $ExercisesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ExerciseFavoritesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ExerciseFavorites,
          ExerciseFavorite,
          $ExerciseFavoritesFilterComposer,
          $ExerciseFavoritesOrderingComposer,
          $ExerciseFavoritesAnnotationComposer,
          $ExerciseFavoritesCreateCompanionBuilder,
          $ExerciseFavoritesUpdateCompanionBuilder,
          (ExerciseFavorite, $ExerciseFavoritesReferences),
          ExerciseFavorite,
          PrefetchHooks Function({bool exerciseId})
        > {
  $ExerciseFavoritesTableManager(_$AppDatabase db, ExerciseFavorites table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ExerciseFavoritesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ExerciseFavoritesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ExerciseFavoritesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> exerciseId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciseFavoritesCompanion(
                exerciseId: exerciseId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> exerciseId = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ExerciseFavoritesCompanion.insert(
                exerciseId: exerciseId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ExerciseFavorites, ExerciseFavorite>(table),
                  $ExerciseFavoritesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({exerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (exerciseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.exerciseId,
                                referencedTable: $ExerciseFavoritesReferences
                                    ._exerciseIdTable(db),
                                referencedColumn: $ExerciseFavoritesReferences
                                    ._exerciseIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $ExerciseFavoritesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ExerciseFavorites,
      ExerciseFavorite,
      $ExerciseFavoritesFilterComposer,
      $ExerciseFavoritesOrderingComposer,
      $ExerciseFavoritesAnnotationComposer,
      $ExerciseFavoritesCreateCompanionBuilder,
      $ExerciseFavoritesUpdateCompanionBuilder,
      (ExerciseFavorite, $ExerciseFavoritesReferences),
      ExerciseFavorite,
      PrefetchHooks Function({bool exerciseId})
    >;
typedef $WorkoutPlansCreateCompanionBuilder =
    WorkoutPlansCompanion Function({
      Value<String?> id,
      required String name,
      Value<String?> description,
      required int isTemplate,
      Value<int> archived,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $WorkoutPlansUpdateCompanionBuilder =
    WorkoutPlansCompanion Function({
      Value<String?> id,
      Value<String> name,
      Value<String?> description,
      Value<int> isTemplate,
      Value<int> archived,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $WorkoutPlansReferences
    extends BaseReferences<_$AppDatabase, WorkoutPlans, WorkoutPlan> {
  $WorkoutPlansReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<WorkoutPlanDays, List<WorkoutPlanDay>>
  _workoutPlanDaysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workoutPlanDays,
    aliasName: 'workout_plans__id__workout_plan_days__plan_id',
  );

  $WorkoutPlanDaysProcessedTableManager get workoutPlanDaysRefs {
    final manager = $WorkoutPlanDaysTableManager(
      $_db,
      $_db.workoutPlanDays,
    ).filter((f) => f.planId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(
      _workoutPlanDaysRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $WorkoutPlansFilterComposer
    extends Composer<_$AppDatabase, WorkoutPlans> {
  $WorkoutPlansFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isTemplate => $composableBuilder(
    column: $table.isTemplate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> workoutPlanDaysRefs(
    Expression<bool> Function($WorkoutPlanDaysFilterComposer f) f,
  ) {
    final $WorkoutPlanDaysFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutPlanDays,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanDaysFilterComposer(
            $db: $db,
            $table: $db.workoutPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $WorkoutPlansOrderingComposer
    extends Composer<_$AppDatabase, WorkoutPlans> {
  $WorkoutPlansOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isTemplate => $composableBuilder(
    column: $table.isTemplate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $WorkoutPlansAnnotationComposer
    extends Composer<_$AppDatabase, WorkoutPlans> {
  $WorkoutPlansAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isTemplate => $composableBuilder(
    column: $table.isTemplate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> workoutPlanDaysRefs<T extends Object>(
    Expression<T> Function($WorkoutPlanDaysAnnotationComposer a) f,
  ) {
    final $WorkoutPlanDaysAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutPlanDays,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanDaysAnnotationComposer(
            $db: $db,
            $table: $db.workoutPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $WorkoutPlansTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          WorkoutPlans,
          WorkoutPlan,
          $WorkoutPlansFilterComposer,
          $WorkoutPlansOrderingComposer,
          $WorkoutPlansAnnotationComposer,
          $WorkoutPlansCreateCompanionBuilder,
          $WorkoutPlansUpdateCompanionBuilder,
          (WorkoutPlan, $WorkoutPlansReferences),
          WorkoutPlan,
          PrefetchHooks Function({bool workoutPlanDaysRefs})
        > {
  $WorkoutPlansTableManager(_$AppDatabase db, WorkoutPlans table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $WorkoutPlansFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $WorkoutPlansOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $WorkoutPlansAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> isTemplate = const Value.absent(),
                Value<int> archived = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutPlansCompanion(
                id: id,
                name: name,
                description: description,
                isTemplate: isTemplate,
                archived: archived,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                required int isTemplate,
                Value<int> archived = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => WorkoutPlansCompanion.insert(
                id: id,
                name: name,
                description: description,
                isTemplate: isTemplate,
                archived: archived,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<WorkoutPlans, WorkoutPlan>(table),
                  $WorkoutPlansReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workoutPlanDaysRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (workoutPlanDaysRefs) db.workoutPlanDays,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (workoutPlanDaysRefs)
                    await $_getPrefetchedDataByColumns<
                      WorkoutPlan,
                      WorkoutPlans,
                      WorkoutPlanDay,
                      WorkoutPlanDays
                    >(
                      currentTable: table,
                      referencedTable: $WorkoutPlansReferences
                          ._workoutPlanDaysRefsTable(db),
                      managerFromTypedResult: (p0) => $WorkoutPlansReferences(
                        db,
                        table,
                        p0,
                      ).workoutPlanDaysRefs,
                      currentColumn: 'id',
                      referencedColumn: 'plan_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $WorkoutPlansProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      WorkoutPlans,
      WorkoutPlan,
      $WorkoutPlansFilterComposer,
      $WorkoutPlansOrderingComposer,
      $WorkoutPlansAnnotationComposer,
      $WorkoutPlansCreateCompanionBuilder,
      $WorkoutPlansUpdateCompanionBuilder,
      (WorkoutPlan, $WorkoutPlansReferences),
      WorkoutPlan,
      PrefetchHooks Function({bool workoutPlanDaysRefs})
    >;
typedef $WorkoutPlanDaysCreateCompanionBuilder =
    WorkoutPlanDaysCompanion Function({
      Value<String?> id,
      required String planId,
      required String title,
      required int position,
      Value<int?> weekday,
      Value<int> rowid,
    });
typedef $WorkoutPlanDaysUpdateCompanionBuilder =
    WorkoutPlanDaysCompanion Function({
      Value<String?> id,
      Value<String> planId,
      Value<String> title,
      Value<int> position,
      Value<int?> weekday,
      Value<int> rowid,
    });

final class $WorkoutPlanDaysReferences
    extends BaseReferences<_$AppDatabase, WorkoutPlanDays, WorkoutPlanDay> {
  $WorkoutPlanDaysReferences(super.$_db, super.$_table, super.$_typedResult);

  static WorkoutPlans _planIdTable(_$AppDatabase db) => db.workoutPlans
      .createAlias('workout_plan_days__plan_id__workout_plans__id');

  $WorkoutPlansProcessedTableManager get planId {
    final $_column = $_itemColumn<String>('plan_id')!;

    final manager = $WorkoutPlansTableManager(
      $_db,
      $_db.workoutPlans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_planIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<WorkoutPlanExercises, List<WorkoutPlanExercise>>
  _workoutPlanExercisesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.workoutPlanExercises,
        aliasName: 'workout_plan_days__id__workout_plan_exercises__day_id',
      );

  $WorkoutPlanExercisesProcessedTableManager get workoutPlanExercisesRefs {
    final manager = $WorkoutPlanExercisesTableManager(
      $_db,
      $_db.workoutPlanExercises,
    ).filter((f) => f.dayId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(
      _workoutPlanExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<WorkoutSessions, List<WorkoutSession>>
  _workoutSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workoutSessions,
    aliasName: 'workout_plan_days__id__workout_sessions__source_day_id',
  );

  $WorkoutSessionsProcessedTableManager get workoutSessionsRefs {
    final manager = $WorkoutSessionsTableManager(
      $_db,
      $_db.workoutSessions,
    ).filter((f) => f.sourceDayId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(
      _workoutSessionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $WorkoutPlanDaysFilterComposer
    extends Composer<_$AppDatabase, WorkoutPlanDays> {
  $WorkoutPlanDaysFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  $WorkoutPlansFilterComposer get planId {
    final $WorkoutPlansFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.workoutPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlansFilterComposer(
            $db: $db,
            $table: $db.workoutPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> workoutPlanExercisesRefs(
    Expression<bool> Function($WorkoutPlanExercisesFilterComposer f) f,
  ) {
    final $WorkoutPlanExercisesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutPlanExercises,
      getReferencedColumn: (t) => t.dayId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanExercisesFilterComposer(
            $db: $db,
            $table: $db.workoutPlanExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> workoutSessionsRefs(
    Expression<bool> Function($WorkoutSessionsFilterComposer f) f,
  ) {
    final $WorkoutSessionsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.sourceDayId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutSessionsFilterComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $WorkoutPlanDaysOrderingComposer
    extends Composer<_$AppDatabase, WorkoutPlanDays> {
  $WorkoutPlanDaysOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  $WorkoutPlansOrderingComposer get planId {
    final $WorkoutPlansOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.workoutPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlansOrderingComposer(
            $db: $db,
            $table: $db.workoutPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WorkoutPlanDaysAnnotationComposer
    extends Composer<_$AppDatabase, WorkoutPlanDays> {
  $WorkoutPlanDaysAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  $WorkoutPlansAnnotationComposer get planId {
    final $WorkoutPlansAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.workoutPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlansAnnotationComposer(
            $db: $db,
            $table: $db.workoutPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> workoutPlanExercisesRefs<T extends Object>(
    Expression<T> Function($WorkoutPlanExercisesAnnotationComposer a) f,
  ) {
    final $WorkoutPlanExercisesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutPlanExercises,
      getReferencedColumn: (t) => t.dayId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanExercisesAnnotationComposer(
            $db: $db,
            $table: $db.workoutPlanExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> workoutSessionsRefs<T extends Object>(
    Expression<T> Function($WorkoutSessionsAnnotationComposer a) f,
  ) {
    final $WorkoutSessionsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.sourceDayId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutSessionsAnnotationComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $WorkoutPlanDaysTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          WorkoutPlanDays,
          WorkoutPlanDay,
          $WorkoutPlanDaysFilterComposer,
          $WorkoutPlanDaysOrderingComposer,
          $WorkoutPlanDaysAnnotationComposer,
          $WorkoutPlanDaysCreateCompanionBuilder,
          $WorkoutPlanDaysUpdateCompanionBuilder,
          (WorkoutPlanDay, $WorkoutPlanDaysReferences),
          WorkoutPlanDay,
          PrefetchHooks Function({
            bool planId,
            bool workoutPlanExercisesRefs,
            bool workoutSessionsRefs,
          })
        > {
  $WorkoutPlanDaysTableManager(_$AppDatabase db, WorkoutPlanDays table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $WorkoutPlanDaysFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $WorkoutPlanDaysOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $WorkoutPlanDaysAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> planId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int?> weekday = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutPlanDaysCompanion(
                id: id,
                planId: planId,
                title: title,
                position: position,
                weekday: weekday,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String planId,
                required String title,
                required int position,
                Value<int?> weekday = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutPlanDaysCompanion.insert(
                id: id,
                planId: planId,
                title: title,
                position: position,
                weekday: weekday,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<WorkoutPlanDays, WorkoutPlanDay>(table),
                  $WorkoutPlanDaysReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                planId = false,
                workoutPlanExercisesRefs = false,
                workoutSessionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (workoutPlanExercisesRefs) db.workoutPlanExercises,
                    if (workoutSessionsRefs) db.workoutSessions,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (planId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.planId,
                                    referencedTable: $WorkoutPlanDaysReferences
                                        ._planIdTable(db),
                                    referencedColumn: $WorkoutPlanDaysReferences
                                        ._planIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (workoutPlanExercisesRefs)
                        await $_getPrefetchedDataByColumns<
                          WorkoutPlanDay,
                          WorkoutPlanDays,
                          WorkoutPlanExercise,
                          WorkoutPlanExercises
                        >(
                          currentTable: table,
                          referencedTable: $WorkoutPlanDaysReferences
                              ._workoutPlanExercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $WorkoutPlanDaysReferences(
                                db,
                                table,
                                p0,
                              ).workoutPlanExercisesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'day_id',
                          typedResults: items,
                        ),
                      if (workoutSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          WorkoutPlanDay,
                          WorkoutPlanDays,
                          WorkoutSession,
                          WorkoutSessions
                        >(
                          currentTable: table,
                          referencedTable: $WorkoutPlanDaysReferences
                              ._workoutSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $WorkoutPlanDaysReferences(
                                db,
                                table,
                                p0,
                              ).workoutSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'source_day_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $WorkoutPlanDaysProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      WorkoutPlanDays,
      WorkoutPlanDay,
      $WorkoutPlanDaysFilterComposer,
      $WorkoutPlanDaysOrderingComposer,
      $WorkoutPlanDaysAnnotationComposer,
      $WorkoutPlanDaysCreateCompanionBuilder,
      $WorkoutPlanDaysUpdateCompanionBuilder,
      (WorkoutPlanDay, $WorkoutPlanDaysReferences),
      WorkoutPlanDay,
      PrefetchHooks Function({
        bool planId,
        bool workoutPlanExercisesRefs,
        bool workoutSessionsRefs,
      })
    >;
typedef $WorkoutPlanExercisesCreateCompanionBuilder =
    WorkoutPlanExercisesCompanion Function({
      Value<String?> id,
      required String dayId,
      required String exerciseId,
      required int position,
      required int targetSets,
      Value<int?> repsMin,
      Value<int?> repsMax,
      Value<double?> targetWeightKg,
      required int restSeconds,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $WorkoutPlanExercisesUpdateCompanionBuilder =
    WorkoutPlanExercisesCompanion Function({
      Value<String?> id,
      Value<String> dayId,
      Value<String> exerciseId,
      Value<int> position,
      Value<int> targetSets,
      Value<int?> repsMin,
      Value<int?> repsMax,
      Value<double?> targetWeightKg,
      Value<int> restSeconds,
      Value<String?> note,
      Value<int> rowid,
    });

final class $WorkoutPlanExercisesReferences
    extends
        BaseReferences<
          _$AppDatabase,
          WorkoutPlanExercises,
          WorkoutPlanExercise
        > {
  $WorkoutPlanExercisesReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static WorkoutPlanDays _dayIdTable(_$AppDatabase db) => db.workoutPlanDays
      .createAlias('workout_plan_exercises__day_id__workout_plan_days__id');

  $WorkoutPlanDaysProcessedTableManager get dayId {
    final $_column = $_itemColumn<String>('day_id')!;

    final manager = $WorkoutPlanDaysTableManager(
      $_db,
      $_db.workoutPlanDays,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_dayIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static Exercises _exerciseIdTable(_$AppDatabase db) => db.exercises
      .createAlias('workout_plan_exercises__exercise_id__exercises__id');

  $ExercisesProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $ExercisesTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $WorkoutPlanExercisesFilterComposer
    extends Composer<_$AppDatabase, WorkoutPlanExercises> {
  $WorkoutPlanExercisesFilterComposer({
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

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repsMin => $composableBuilder(
    column: $table.repsMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repsMax => $composableBuilder(
    column: $table.repsMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetWeightKg => $composableBuilder(
    column: $table.targetWeightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $WorkoutPlanDaysFilterComposer get dayId {
    final $WorkoutPlanDaysFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dayId,
      referencedTable: $db.workoutPlanDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanDaysFilterComposer(
            $db: $db,
            $table: $db.workoutPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExercisesFilterComposer get exerciseId {
    final $ExercisesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WorkoutPlanExercisesOrderingComposer
    extends Composer<_$AppDatabase, WorkoutPlanExercises> {
  $WorkoutPlanExercisesOrderingComposer({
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

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repsMin => $composableBuilder(
    column: $table.repsMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repsMax => $composableBuilder(
    column: $table.repsMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetWeightKg => $composableBuilder(
    column: $table.targetWeightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $WorkoutPlanDaysOrderingComposer get dayId {
    final $WorkoutPlanDaysOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dayId,
      referencedTable: $db.workoutPlanDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanDaysOrderingComposer(
            $db: $db,
            $table: $db.workoutPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExercisesOrderingComposer get exerciseId {
    final $ExercisesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WorkoutPlanExercisesAnnotationComposer
    extends Composer<_$AppDatabase, WorkoutPlanExercises> {
  $WorkoutPlanExercisesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repsMin =>
      $composableBuilder(column: $table.repsMin, builder: (column) => column);

  GeneratedColumn<int> get repsMax =>
      $composableBuilder(column: $table.repsMax, builder: (column) => column);

  GeneratedColumn<double> get targetWeightKg => $composableBuilder(
    column: $table.targetWeightKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $WorkoutPlanDaysAnnotationComposer get dayId {
    final $WorkoutPlanDaysAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dayId,
      referencedTable: $db.workoutPlanDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanDaysAnnotationComposer(
            $db: $db,
            $table: $db.workoutPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExercisesAnnotationComposer get exerciseId {
    final $ExercisesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WorkoutPlanExercisesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          WorkoutPlanExercises,
          WorkoutPlanExercise,
          $WorkoutPlanExercisesFilterComposer,
          $WorkoutPlanExercisesOrderingComposer,
          $WorkoutPlanExercisesAnnotationComposer,
          $WorkoutPlanExercisesCreateCompanionBuilder,
          $WorkoutPlanExercisesUpdateCompanionBuilder,
          (WorkoutPlanExercise, $WorkoutPlanExercisesReferences),
          WorkoutPlanExercise,
          PrefetchHooks Function({bool dayId, bool exerciseId})
        > {
  $WorkoutPlanExercisesTableManager(
    _$AppDatabase db,
    WorkoutPlanExercises table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $WorkoutPlanExercisesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $WorkoutPlanExercisesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $WorkoutPlanExercisesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> dayId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> targetSets = const Value.absent(),
                Value<int?> repsMin = const Value.absent(),
                Value<int?> repsMax = const Value.absent(),
                Value<double?> targetWeightKg = const Value.absent(),
                Value<int> restSeconds = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutPlanExercisesCompanion(
                id: id,
                dayId: dayId,
                exerciseId: exerciseId,
                position: position,
                targetSets: targetSets,
                repsMin: repsMin,
                repsMax: repsMax,
                targetWeightKg: targetWeightKg,
                restSeconds: restSeconds,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String dayId,
                required String exerciseId,
                required int position,
                required int targetSets,
                Value<int?> repsMin = const Value.absent(),
                Value<int?> repsMax = const Value.absent(),
                Value<double?> targetWeightKg = const Value.absent(),
                required int restSeconds,
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutPlanExercisesCompanion.insert(
                id: id,
                dayId: dayId,
                exerciseId: exerciseId,
                position: position,
                targetSets: targetSets,
                repsMin: repsMin,
                repsMax: repsMax,
                targetWeightKg: targetWeightKg,
                restSeconds: restSeconds,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<WorkoutPlanExercises, WorkoutPlanExercise>(table),
                  $WorkoutPlanExercisesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({dayId = false, exerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (dayId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.dayId,
                                referencedTable: $WorkoutPlanExercisesReferences
                                    ._dayIdTable(db),
                                referencedColumn:
                                    $WorkoutPlanExercisesReferences
                                        ._dayIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (exerciseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.exerciseId,
                                referencedTable: $WorkoutPlanExercisesReferences
                                    ._exerciseIdTable(db),
                                referencedColumn:
                                    $WorkoutPlanExercisesReferences
                                        ._exerciseIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $WorkoutPlanExercisesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      WorkoutPlanExercises,
      WorkoutPlanExercise,
      $WorkoutPlanExercisesFilterComposer,
      $WorkoutPlanExercisesOrderingComposer,
      $WorkoutPlanExercisesAnnotationComposer,
      $WorkoutPlanExercisesCreateCompanionBuilder,
      $WorkoutPlanExercisesUpdateCompanionBuilder,
      (WorkoutPlanExercise, $WorkoutPlanExercisesReferences),
      WorkoutPlanExercise,
      PrefetchHooks Function({bool dayId, bool exerciseId})
    >;
typedef $WorkoutSessionsCreateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      Value<String?> id,
      Value<String?> sourceDayId,
      required String titleSnapshot,
      required String status,
      required int startedAt,
      Value<int?> endedAt,
      required String localDate,
      required int offsetMinutes,
      Value<int> elapsedSeconds,
      required int checkpointAt,
      Value<int?> restDeadlineAt,
      Value<String?> notes,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $WorkoutSessionsUpdateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      Value<String?> id,
      Value<String?> sourceDayId,
      Value<String> titleSnapshot,
      Value<String> status,
      Value<int> startedAt,
      Value<int?> endedAt,
      Value<String> localDate,
      Value<int> offsetMinutes,
      Value<int> elapsedSeconds,
      Value<int> checkpointAt,
      Value<int?> restDeadlineAt,
      Value<String?> notes,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $WorkoutSessionsReferences
    extends BaseReferences<_$AppDatabase, WorkoutSessions, WorkoutSession> {
  $WorkoutSessionsReferences(super.$_db, super.$_table, super.$_typedResult);

  static WorkoutPlanDays _sourceDayIdTable(_$AppDatabase db) => db
      .workoutPlanDays
      .createAlias('workout_sessions__source_day_id__workout_plan_days__id');

  $WorkoutPlanDaysProcessedTableManager? get sourceDayId {
    final $_column = $_itemColumn<String>('source_day_id');
    if ($_column == null) return null;
    final manager = $WorkoutPlanDaysTableManager(
      $_db,
      $_db.workoutPlanDays,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceDayIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<SessionExercises, List<SessionExercise>>
  _sessionExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sessionExercises,
    aliasName: 'workout_sessions__id__session_exercises__session_id',
  );

  $SessionExercisesProcessedTableManager get sessionExercisesRefs {
    final manager = $SessionExercisesTableManager(
      $_db,
      $_db.sessionExercises,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(
      _sessionExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $WorkoutSessionsFilterComposer
    extends Composer<_$AppDatabase, WorkoutSessions> {
  $WorkoutSessionsFilterComposer({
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

  ColumnFilters<String> get titleSnapshot => $composableBuilder(
    column: $table.titleSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get elapsedSeconds => $composableBuilder(
    column: $table.elapsedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get checkpointAt => $composableBuilder(
    column: $table.checkpointAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restDeadlineAt => $composableBuilder(
    column: $table.restDeadlineAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $WorkoutPlanDaysFilterComposer get sourceDayId {
    final $WorkoutPlanDaysFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceDayId,
      referencedTable: $db.workoutPlanDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanDaysFilterComposer(
            $db: $db,
            $table: $db.workoutPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> sessionExercisesRefs(
    Expression<bool> Function($SessionExercisesFilterComposer f) f,
  ) {
    final $SessionExercisesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionExercises,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SessionExercisesFilterComposer(
            $db: $db,
            $table: $db.sessionExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $WorkoutSessionsOrderingComposer
    extends Composer<_$AppDatabase, WorkoutSessions> {
  $WorkoutSessionsOrderingComposer({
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

  ColumnOrderings<String> get titleSnapshot => $composableBuilder(
    column: $table.titleSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get elapsedSeconds => $composableBuilder(
    column: $table.elapsedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get checkpointAt => $composableBuilder(
    column: $table.checkpointAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restDeadlineAt => $composableBuilder(
    column: $table.restDeadlineAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $WorkoutPlanDaysOrderingComposer get sourceDayId {
    final $WorkoutPlanDaysOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceDayId,
      referencedTable: $db.workoutPlanDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanDaysOrderingComposer(
            $db: $db,
            $table: $db.workoutPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WorkoutSessionsAnnotationComposer
    extends Composer<_$AppDatabase, WorkoutSessions> {
  $WorkoutSessionsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titleSnapshot => $composableBuilder(
    column: $table.titleSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get elapsedSeconds => $composableBuilder(
    column: $table.elapsedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get checkpointAt => $composableBuilder(
    column: $table.checkpointAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get restDeadlineAt => $composableBuilder(
    column: $table.restDeadlineAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $WorkoutPlanDaysAnnotationComposer get sourceDayId {
    final $WorkoutPlanDaysAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceDayId,
      referencedTable: $db.workoutPlanDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutPlanDaysAnnotationComposer(
            $db: $db,
            $table: $db.workoutPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> sessionExercisesRefs<T extends Object>(
    Expression<T> Function($SessionExercisesAnnotationComposer a) f,
  ) {
    final $SessionExercisesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionExercises,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SessionExercisesAnnotationComposer(
            $db: $db,
            $table: $db.sessionExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $WorkoutSessionsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          WorkoutSessions,
          WorkoutSession,
          $WorkoutSessionsFilterComposer,
          $WorkoutSessionsOrderingComposer,
          $WorkoutSessionsAnnotationComposer,
          $WorkoutSessionsCreateCompanionBuilder,
          $WorkoutSessionsUpdateCompanionBuilder,
          (WorkoutSession, $WorkoutSessionsReferences),
          WorkoutSession,
          PrefetchHooks Function({bool sourceDayId, bool sessionExercisesRefs})
        > {
  $WorkoutSessionsTableManager(_$AppDatabase db, WorkoutSessions table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $WorkoutSessionsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $WorkoutSessionsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $WorkoutSessionsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String?> sourceDayId = const Value.absent(),
                Value<String> titleSnapshot = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> startedAt = const Value.absent(),
                Value<int?> endedAt = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<int> offsetMinutes = const Value.absent(),
                Value<int> elapsedSeconds = const Value.absent(),
                Value<int> checkpointAt = const Value.absent(),
                Value<int?> restDeadlineAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSessionsCompanion(
                id: id,
                sourceDayId: sourceDayId,
                titleSnapshot: titleSnapshot,
                status: status,
                startedAt: startedAt,
                endedAt: endedAt,
                localDate: localDate,
                offsetMinutes: offsetMinutes,
                elapsedSeconds: elapsedSeconds,
                checkpointAt: checkpointAt,
                restDeadlineAt: restDeadlineAt,
                notes: notes,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String?> sourceDayId = const Value.absent(),
                required String titleSnapshot,
                required String status,
                required int startedAt,
                Value<int?> endedAt = const Value.absent(),
                required String localDate,
                required int offsetMinutes,
                Value<int> elapsedSeconds = const Value.absent(),
                required int checkpointAt,
                Value<int?> restDeadlineAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSessionsCompanion.insert(
                id: id,
                sourceDayId: sourceDayId,
                titleSnapshot: titleSnapshot,
                status: status,
                startedAt: startedAt,
                endedAt: endedAt,
                localDate: localDate,
                offsetMinutes: offsetMinutes,
                elapsedSeconds: elapsedSeconds,
                checkpointAt: checkpointAt,
                restDeadlineAt: restDeadlineAt,
                notes: notes,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<WorkoutSessions, WorkoutSession>(table),
                  $WorkoutSessionsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({sourceDayId = false, sessionExercisesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sessionExercisesRefs) db.sessionExercises,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (sourceDayId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sourceDayId,
                                    referencedTable: $WorkoutSessionsReferences
                                        ._sourceDayIdTable(db),
                                    referencedColumn: $WorkoutSessionsReferences
                                        ._sourceDayIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sessionExercisesRefs)
                        await $_getPrefetchedDataByColumns<
                          WorkoutSession,
                          WorkoutSessions,
                          SessionExercise,
                          SessionExercises
                        >(
                          currentTable: table,
                          referencedTable: $WorkoutSessionsReferences
                              ._sessionExercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $WorkoutSessionsReferences(
                                db,
                                table,
                                p0,
                              ).sessionExercisesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $WorkoutSessionsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      WorkoutSessions,
      WorkoutSession,
      $WorkoutSessionsFilterComposer,
      $WorkoutSessionsOrderingComposer,
      $WorkoutSessionsAnnotationComposer,
      $WorkoutSessionsCreateCompanionBuilder,
      $WorkoutSessionsUpdateCompanionBuilder,
      (WorkoutSession, $WorkoutSessionsReferences),
      WorkoutSession,
      PrefetchHooks Function({bool sourceDayId, bool sessionExercisesRefs})
    >;
typedef $SessionExercisesCreateCompanionBuilder =
    SessionExercisesCompanion Function({
      Value<String?> id,
      required String sessionId,
      required String exerciseId,
      required String nameSnapshot,
      required String loadModeSnapshot,
      required int position,
      required String targetsJson,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $SessionExercisesUpdateCompanionBuilder =
    SessionExercisesCompanion Function({
      Value<String?> id,
      Value<String> sessionId,
      Value<String> exerciseId,
      Value<String> nameSnapshot,
      Value<String> loadModeSnapshot,
      Value<int> position,
      Value<String> targetsJson,
      Value<String?> notes,
      Value<int> rowid,
    });

final class $SessionExercisesReferences
    extends BaseReferences<_$AppDatabase, SessionExercises, SessionExercise> {
  $SessionExercisesReferences(super.$_db, super.$_table, super.$_typedResult);

  static WorkoutSessions _sessionIdTable(_$AppDatabase db) => db.workoutSessions
      .createAlias('session_exercises__session_id__workout_sessions__id');

  $WorkoutSessionsProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $WorkoutSessionsTableManager(
      $_db,
      $_db.workoutSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static Exercises _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias('session_exercises__exercise_id__exercises__id');

  $ExercisesProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $ExercisesTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<WorkoutSets, List<WorkoutSet>>
  _workoutSetsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workoutSets,
    aliasName: 'session_exercises__id__workout_sets__session_exercise_id',
  );

  $WorkoutSetsProcessedTableManager get workoutSetsRefs {
    final manager = $WorkoutSetsTableManager($_db, $_db.workoutSets).filter(
      (f) => f.sessionExerciseId.id.sqlEquals($_itemColumn<String>('id')),
    );

    final cache = $_typedResult.readTableOrNull(_workoutSetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $SessionExercisesFilterComposer
    extends Composer<_$AppDatabase, SessionExercises> {
  $SessionExercisesFilterComposer({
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

  ColumnFilters<String> get nameSnapshot => $composableBuilder(
    column: $table.nameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loadModeSnapshot => $composableBuilder(
    column: $table.loadModeSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetsJson => $composableBuilder(
    column: $table.targetsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $WorkoutSessionsFilterComposer get sessionId {
    final $WorkoutSessionsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutSessionsFilterComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExercisesFilterComposer get exerciseId {
    final $ExercisesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> workoutSetsRefs(
    Expression<bool> Function($WorkoutSetsFilterComposer f) f,
  ) {
    final $WorkoutSetsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutSets,
      getReferencedColumn: (t) => t.sessionExerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutSetsFilterComposer(
            $db: $db,
            $table: $db.workoutSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $SessionExercisesOrderingComposer
    extends Composer<_$AppDatabase, SessionExercises> {
  $SessionExercisesOrderingComposer({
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

  ColumnOrderings<String> get nameSnapshot => $composableBuilder(
    column: $table.nameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loadModeSnapshot => $composableBuilder(
    column: $table.loadModeSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetsJson => $composableBuilder(
    column: $table.targetsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $WorkoutSessionsOrderingComposer get sessionId {
    final $WorkoutSessionsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutSessionsOrderingComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExercisesOrderingComposer get exerciseId {
    final $ExercisesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $SessionExercisesAnnotationComposer
    extends Composer<_$AppDatabase, SessionExercises> {
  $SessionExercisesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameSnapshot => $composableBuilder(
    column: $table.nameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get loadModeSnapshot => $composableBuilder(
    column: $table.loadModeSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get targetsJson => $composableBuilder(
    column: $table.targetsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $WorkoutSessionsAnnotationComposer get sessionId {
    final $WorkoutSessionsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutSessionsAnnotationComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExercisesAnnotationComposer get exerciseId {
    final $ExercisesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> workoutSetsRefs<T extends Object>(
    Expression<T> Function($WorkoutSetsAnnotationComposer a) f,
  ) {
    final $WorkoutSetsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutSets,
      getReferencedColumn: (t) => t.sessionExerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutSetsAnnotationComposer(
            $db: $db,
            $table: $db.workoutSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $SessionExercisesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          SessionExercises,
          SessionExercise,
          $SessionExercisesFilterComposer,
          $SessionExercisesOrderingComposer,
          $SessionExercisesAnnotationComposer,
          $SessionExercisesCreateCompanionBuilder,
          $SessionExercisesUpdateCompanionBuilder,
          (SessionExercise, $SessionExercisesReferences),
          SessionExercise,
          PrefetchHooks Function({
            bool sessionId,
            bool exerciseId,
            bool workoutSetsRefs,
          })
        > {
  $SessionExercisesTableManager(_$AppDatabase db, SessionExercises table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $SessionExercisesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $SessionExercisesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $SessionExercisesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<String> nameSnapshot = const Value.absent(),
                Value<String> loadModeSnapshot = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> targetsJson = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionExercisesCompanion(
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                nameSnapshot: nameSnapshot,
                loadModeSnapshot: loadModeSnapshot,
                position: position,
                targetsJson: targetsJson,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String sessionId,
                required String exerciseId,
                required String nameSnapshot,
                required String loadModeSnapshot,
                required int position,
                required String targetsJson,
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionExercisesCompanion.insert(
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                nameSnapshot: nameSnapshot,
                loadModeSnapshot: loadModeSnapshot,
                position: position,
                targetsJson: targetsJson,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<SessionExercises, SessionExercise>(table),
                  $SessionExercisesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sessionId = false,
                exerciseId = false,
                workoutSetsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (workoutSetsRefs) db.workoutSets,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (sessionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sessionId,
                                    referencedTable: $SessionExercisesReferences
                                        ._sessionIdTable(db),
                                    referencedColumn:
                                        $SessionExercisesReferences
                                            ._sessionIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (exerciseId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.exerciseId,
                                    referencedTable: $SessionExercisesReferences
                                        ._exerciseIdTable(db),
                                    referencedColumn:
                                        $SessionExercisesReferences
                                            ._exerciseIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (workoutSetsRefs)
                        await $_getPrefetchedDataByColumns<
                          SessionExercise,
                          SessionExercises,
                          WorkoutSet,
                          WorkoutSets
                        >(
                          currentTable: table,
                          referencedTable: $SessionExercisesReferences
                              ._workoutSetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $SessionExercisesReferences(
                                db,
                                table,
                                p0,
                              ).workoutSetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_exercise_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $SessionExercisesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      SessionExercises,
      SessionExercise,
      $SessionExercisesFilterComposer,
      $SessionExercisesOrderingComposer,
      $SessionExercisesAnnotationComposer,
      $SessionExercisesCreateCompanionBuilder,
      $SessionExercisesUpdateCompanionBuilder,
      (SessionExercise, $SessionExercisesReferences),
      SessionExercise,
      PrefetchHooks Function({
        bool sessionId,
        bool exerciseId,
        bool workoutSetsRefs,
      })
    >;
typedef $WorkoutSetsCreateCompanionBuilder =
    WorkoutSetsCompanion Function({
      Value<String?> id,
      required String sessionExerciseId,
      required int position,
      required String setType,
      Value<double?> weightKg,
      Value<int?> reps,
      Value<int?> durationSeconds,
      Value<double?> distanceM,
      Value<int> completed,
      Value<int?> performedAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $WorkoutSetsUpdateCompanionBuilder =
    WorkoutSetsCompanion Function({
      Value<String?> id,
      Value<String> sessionExerciseId,
      Value<int> position,
      Value<String> setType,
      Value<double?> weightKg,
      Value<int?> reps,
      Value<int?> durationSeconds,
      Value<double?> distanceM,
      Value<int> completed,
      Value<int?> performedAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $WorkoutSetsReferences
    extends BaseReferences<_$AppDatabase, WorkoutSets, WorkoutSet> {
  $WorkoutSetsReferences(super.$_db, super.$_table, super.$_typedResult);

  static SessionExercises _sessionExerciseIdTable(_$AppDatabase db) => db
      .sessionExercises
      .createAlias('workout_sets__session_exercise_id__session_exercises__id');

  $SessionExercisesProcessedTableManager get sessionExerciseId {
    final $_column = $_itemColumn<String>('session_exercise_id')!;

    final manager = $SessionExercisesTableManager(
      $_db,
      $_db.sessionExercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionExerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<PersonalRecords, List<PersonalRecord>>
  _personalRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.personalRecords,
    aliasName: 'workout_sets__id__personal_records__set_id',
  );

  $PersonalRecordsProcessedTableManager get personalRecordsRefs {
    final manager = $PersonalRecordsTableManager(
      $_db,
      $_db.personalRecords,
    ).filter((f) => f.setId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(
      _personalRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $WorkoutSetsFilterComposer extends Composer<_$AppDatabase, WorkoutSets> {
  $WorkoutSetsFilterComposer({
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

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setType => $composableBuilder(
    column: $table.setType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $SessionExercisesFilterComposer get sessionExerciseId {
    final $SessionExercisesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionExerciseId,
      referencedTable: $db.sessionExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SessionExercisesFilterComposer(
            $db: $db,
            $table: $db.sessionExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> personalRecordsRefs(
    Expression<bool> Function($PersonalRecordsFilterComposer f) f,
  ) {
    final $PersonalRecordsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.personalRecords,
      getReferencedColumn: (t) => t.setId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $PersonalRecordsFilterComposer(
            $db: $db,
            $table: $db.personalRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $WorkoutSetsOrderingComposer
    extends Composer<_$AppDatabase, WorkoutSets> {
  $WorkoutSetsOrderingComposer({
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

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setType => $composableBuilder(
    column: $table.setType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $SessionExercisesOrderingComposer get sessionExerciseId {
    final $SessionExercisesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionExerciseId,
      referencedTable: $db.sessionExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SessionExercisesOrderingComposer(
            $db: $db,
            $table: $db.sessionExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WorkoutSetsAnnotationComposer
    extends Composer<_$AppDatabase, WorkoutSets> {
  $WorkoutSetsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get setType =>
      $composableBuilder(column: $table.setType, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceM =>
      $composableBuilder(column: $table.distanceM, builder: (column) => column);

  GeneratedColumn<int> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  GeneratedColumn<int> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $SessionExercisesAnnotationComposer get sessionExerciseId {
    final $SessionExercisesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionExerciseId,
      referencedTable: $db.sessionExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SessionExercisesAnnotationComposer(
            $db: $db,
            $table: $db.sessionExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> personalRecordsRefs<T extends Object>(
    Expression<T> Function($PersonalRecordsAnnotationComposer a) f,
  ) {
    final $PersonalRecordsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.personalRecords,
      getReferencedColumn: (t) => t.setId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $PersonalRecordsAnnotationComposer(
            $db: $db,
            $table: $db.personalRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $WorkoutSetsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          WorkoutSets,
          WorkoutSet,
          $WorkoutSetsFilterComposer,
          $WorkoutSetsOrderingComposer,
          $WorkoutSetsAnnotationComposer,
          $WorkoutSetsCreateCompanionBuilder,
          $WorkoutSetsUpdateCompanionBuilder,
          (WorkoutSet, $WorkoutSetsReferences),
          WorkoutSet,
          PrefetchHooks Function({
            bool sessionExerciseId,
            bool personalRecordsRefs,
          })
        > {
  $WorkoutSetsTableManager(_$AppDatabase db, WorkoutSets table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $WorkoutSetsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $WorkoutSetsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $WorkoutSetsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> sessionExerciseId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> setType = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<int?> reps = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<double?> distanceM = const Value.absent(),
                Value<int> completed = const Value.absent(),
                Value<int?> performedAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSetsCompanion(
                id: id,
                sessionExerciseId: sessionExerciseId,
                position: position,
                setType: setType,
                weightKg: weightKg,
                reps: reps,
                durationSeconds: durationSeconds,
                distanceM: distanceM,
                completed: completed,
                performedAt: performedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String sessionExerciseId,
                required int position,
                required String setType,
                Value<double?> weightKg = const Value.absent(),
                Value<int?> reps = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<double?> distanceM = const Value.absent(),
                Value<int> completed = const Value.absent(),
                Value<int?> performedAt = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSetsCompanion.insert(
                id: id,
                sessionExerciseId: sessionExerciseId,
                position: position,
                setType: setType,
                weightKg: weightKg,
                reps: reps,
                durationSeconds: durationSeconds,
                distanceM: distanceM,
                completed: completed,
                performedAt: performedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<WorkoutSets, WorkoutSet>(table),
                  $WorkoutSetsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({sessionExerciseId = false, personalRecordsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (personalRecordsRefs) db.personalRecords,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (sessionExerciseId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sessionExerciseId,
                                    referencedTable: $WorkoutSetsReferences
                                        ._sessionExerciseIdTable(db),
                                    referencedColumn: $WorkoutSetsReferences
                                        ._sessionExerciseIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (personalRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          WorkoutSet,
                          WorkoutSets,
                          PersonalRecord,
                          PersonalRecords
                        >(
                          currentTable: table,
                          referencedTable: $WorkoutSetsReferences
                              ._personalRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $WorkoutSetsReferences(
                                db,
                                table,
                                p0,
                              ).personalRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'set_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $WorkoutSetsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      WorkoutSets,
      WorkoutSet,
      $WorkoutSetsFilterComposer,
      $WorkoutSetsOrderingComposer,
      $WorkoutSetsAnnotationComposer,
      $WorkoutSetsCreateCompanionBuilder,
      $WorkoutSetsUpdateCompanionBuilder,
      (WorkoutSet, $WorkoutSetsReferences),
      WorkoutSet,
      PrefetchHooks Function({bool sessionExerciseId, bool personalRecordsRefs})
    >;
typedef $PersonalRecordsCreateCompanionBuilder =
    PersonalRecordsCompanion Function({
      required String exerciseId,
      required String metric,
      required String setId,
      required double value,
      required int recordedAt,
      Value<int> rowid,
    });
typedef $PersonalRecordsUpdateCompanionBuilder =
    PersonalRecordsCompanion Function({
      Value<String> exerciseId,
      Value<String> metric,
      Value<String> setId,
      Value<double> value,
      Value<int> recordedAt,
      Value<int> rowid,
    });

final class $PersonalRecordsReferences
    extends BaseReferences<_$AppDatabase, PersonalRecords, PersonalRecord> {
  $PersonalRecordsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Exercises _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias('personal_records__exercise_id__exercises__id');

  $ExercisesProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $ExercisesTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static WorkoutSets _setIdTable(_$AppDatabase db) =>
      db.workoutSets.createAlias('personal_records__set_id__workout_sets__id');

  $WorkoutSetsProcessedTableManager get setId {
    final $_column = $_itemColumn<String>('set_id')!;

    final manager = $WorkoutSetsTableManager(
      $_db,
      $_db.workoutSets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_setIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $PersonalRecordsFilterComposer
    extends Composer<_$AppDatabase, PersonalRecords> {
  $PersonalRecordsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get metric => $composableBuilder(
    column: $table.metric,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  $ExercisesFilterComposer get exerciseId {
    final $ExercisesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $WorkoutSetsFilterComposer get setId {
    final $WorkoutSetsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setId,
      referencedTable: $db.workoutSets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutSetsFilterComposer(
            $db: $db,
            $table: $db.workoutSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $PersonalRecordsOrderingComposer
    extends Composer<_$AppDatabase, PersonalRecords> {
  $PersonalRecordsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get metric => $composableBuilder(
    column: $table.metric,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $ExercisesOrderingComposer get exerciseId {
    final $ExercisesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $WorkoutSetsOrderingComposer get setId {
    final $WorkoutSetsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setId,
      referencedTable: $db.workoutSets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutSetsOrderingComposer(
            $db: $db,
            $table: $db.workoutSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $PersonalRecordsAnnotationComposer
    extends Composer<_$AppDatabase, PersonalRecords> {
  $PersonalRecordsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get metric =>
      $composableBuilder(column: $table.metric, builder: (column) => column);

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  $ExercisesAnnotationComposer get exerciseId {
    final $ExercisesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExercisesAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $WorkoutSetsAnnotationComposer get setId {
    final $WorkoutSetsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setId,
      referencedTable: $db.workoutSets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WorkoutSetsAnnotationComposer(
            $db: $db,
            $table: $db.workoutSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $PersonalRecordsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          PersonalRecords,
          PersonalRecord,
          $PersonalRecordsFilterComposer,
          $PersonalRecordsOrderingComposer,
          $PersonalRecordsAnnotationComposer,
          $PersonalRecordsCreateCompanionBuilder,
          $PersonalRecordsUpdateCompanionBuilder,
          (PersonalRecord, $PersonalRecordsReferences),
          PersonalRecord,
          PrefetchHooks Function({bool exerciseId, bool setId})
        > {
  $PersonalRecordsTableManager(_$AppDatabase db, PersonalRecords table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PersonalRecordsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PersonalRecordsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PersonalRecordsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> exerciseId = const Value.absent(),
                Value<String> metric = const Value.absent(),
                Value<String> setId = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<int> recordedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonalRecordsCompanion(
                exerciseId: exerciseId,
                metric: metric,
                setId: setId,
                value: value,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String exerciseId,
                required String metric,
                required String setId,
                required double value,
                required int recordedAt,
                Value<int> rowid = const Value.absent(),
              }) => PersonalRecordsCompanion.insert(
                exerciseId: exerciseId,
                metric: metric,
                setId: setId,
                value: value,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<PersonalRecords, PersonalRecord>(table),
                  $PersonalRecordsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({exerciseId = false, setId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (exerciseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.exerciseId,
                                referencedTable: $PersonalRecordsReferences
                                    ._exerciseIdTable(db),
                                referencedColumn: $PersonalRecordsReferences
                                    ._exerciseIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (setId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.setId,
                                referencedTable: $PersonalRecordsReferences
                                    ._setIdTable(db),
                                referencedColumn: $PersonalRecordsReferences
                                    ._setIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $PersonalRecordsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      PersonalRecords,
      PersonalRecord,
      $PersonalRecordsFilterComposer,
      $PersonalRecordsOrderingComposer,
      $PersonalRecordsAnnotationComposer,
      $PersonalRecordsCreateCompanionBuilder,
      $PersonalRecordsUpdateCompanionBuilder,
      (PersonalRecord, $PersonalRecordsReferences),
      PersonalRecord,
      PrefetchHooks Function({bool exerciseId, bool setId})
    >;
typedef $BodyMeasurementsCreateCompanionBuilder =
    BodyMeasurementsCompanion Function({
      Value<String?> id,
      required int measuredAt,
      required String localDate,
      required int offsetMinutes,
      Value<double?> weightKg,
      Value<double?> waistCm,
      Value<double?> chestCm,
      Value<double?> hipsCm,
      Value<double?> armCm,
      Value<double?> thighCm,
      Value<String?> note,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $BodyMeasurementsUpdateCompanionBuilder =
    BodyMeasurementsCompanion Function({
      Value<String?> id,
      Value<int> measuredAt,
      Value<String> localDate,
      Value<int> offsetMinutes,
      Value<double?> weightKg,
      Value<double?> waistCm,
      Value<double?> chestCm,
      Value<double?> hipsCm,
      Value<double?> armCm,
      Value<double?> thighCm,
      Value<String?> note,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $BodyMeasurementsFilterComposer
    extends Composer<_$AppDatabase, BodyMeasurements> {
  $BodyMeasurementsFilterComposer({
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

  ColumnFilters<int> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get waistCm => $composableBuilder(
    column: $table.waistCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get chestCm => $composableBuilder(
    column: $table.chestCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hipsCm => $composableBuilder(
    column: $table.hipsCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get armCm => $composableBuilder(
    column: $table.armCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get thighCm => $composableBuilder(
    column: $table.thighCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $BodyMeasurementsOrderingComposer
    extends Composer<_$AppDatabase, BodyMeasurements> {
  $BodyMeasurementsOrderingComposer({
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

  ColumnOrderings<int> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waistCm => $composableBuilder(
    column: $table.waistCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get chestCm => $composableBuilder(
    column: $table.chestCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hipsCm => $composableBuilder(
    column: $table.hipsCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get armCm => $composableBuilder(
    column: $table.armCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get thighCm => $composableBuilder(
    column: $table.thighCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $BodyMeasurementsAnnotationComposer
    extends Composer<_$AppDatabase, BodyMeasurements> {
  $BodyMeasurementsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get waistCm =>
      $composableBuilder(column: $table.waistCm, builder: (column) => column);

  GeneratedColumn<double> get chestCm =>
      $composableBuilder(column: $table.chestCm, builder: (column) => column);

  GeneratedColumn<double> get hipsCm =>
      $composableBuilder(column: $table.hipsCm, builder: (column) => column);

  GeneratedColumn<double> get armCm =>
      $composableBuilder(column: $table.armCm, builder: (column) => column);

  GeneratedColumn<double> get thighCm =>
      $composableBuilder(column: $table.thighCm, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $BodyMeasurementsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          BodyMeasurements,
          BodyMeasurement,
          $BodyMeasurementsFilterComposer,
          $BodyMeasurementsOrderingComposer,
          $BodyMeasurementsAnnotationComposer,
          $BodyMeasurementsCreateCompanionBuilder,
          $BodyMeasurementsUpdateCompanionBuilder,
          (
            BodyMeasurement,
            BaseReferences<_$AppDatabase, BodyMeasurements, BodyMeasurement>,
          ),
          BodyMeasurement,
          PrefetchHooks Function()
        > {
  $BodyMeasurementsTableManager(_$AppDatabase db, BodyMeasurements table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $BodyMeasurementsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $BodyMeasurementsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $BodyMeasurementsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<int> measuredAt = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<int> offsetMinutes = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> waistCm = const Value.absent(),
                Value<double?> chestCm = const Value.absent(),
                Value<double?> hipsCm = const Value.absent(),
                Value<double?> armCm = const Value.absent(),
                Value<double?> thighCm = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BodyMeasurementsCompanion(
                id: id,
                measuredAt: measuredAt,
                localDate: localDate,
                offsetMinutes: offsetMinutes,
                weightKg: weightKg,
                waistCm: waistCm,
                chestCm: chestCm,
                hipsCm: hipsCm,
                armCm: armCm,
                thighCm: thighCm,
                note: note,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required int measuredAt,
                required String localDate,
                required int offsetMinutes,
                Value<double?> weightKg = const Value.absent(),
                Value<double?> waistCm = const Value.absent(),
                Value<double?> chestCm = const Value.absent(),
                Value<double?> hipsCm = const Value.absent(),
                Value<double?> armCm = const Value.absent(),
                Value<double?> thighCm = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => BodyMeasurementsCompanion.insert(
                id: id,
                measuredAt: measuredAt,
                localDate: localDate,
                offsetMinutes: offsetMinutes,
                weightKg: weightKg,
                waistCm: waistCm,
                chestCm: chestCm,
                hipsCm: hipsCm,
                armCm: armCm,
                thighCm: thighCm,
                note: note,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<BodyMeasurements, BodyMeasurement>(table),
                  BaseReferences<
                    _$AppDatabase,
                    BodyMeasurements,
                    BodyMeasurement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $BodyMeasurementsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      BodyMeasurements,
      BodyMeasurement,
      $BodyMeasurementsFilterComposer,
      $BodyMeasurementsOrderingComposer,
      $BodyMeasurementsAnnotationComposer,
      $BodyMeasurementsCreateCompanionBuilder,
      $BodyMeasurementsUpdateCompanionBuilder,
      (
        BodyMeasurement,
        BaseReferences<_$AppDatabase, BodyMeasurements, BodyMeasurement>,
      ),
      BodyMeasurement,
      PrefetchHooks Function()
    >;
typedef $ProgressPhotosCreateCompanionBuilder =
    ProgressPhotosCompanion Function({
      Value<String?> id,
      required int takenAt,
      required String localDate,
      required int offsetMinutes,
      required String privateRelPath,
      Value<String?> thumbnailRelPath,
      required int byteSize,
      required String sha256,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $ProgressPhotosUpdateCompanionBuilder =
    ProgressPhotosCompanion Function({
      Value<String?> id,
      Value<int> takenAt,
      Value<String> localDate,
      Value<int> offsetMinutes,
      Value<String> privateRelPath,
      Value<String?> thumbnailRelPath,
      Value<int> byteSize,
      Value<String> sha256,
      Value<String?> note,
      Value<int> rowid,
    });

class $ProgressPhotosFilterComposer
    extends Composer<_$AppDatabase, ProgressPhotos> {
  $ProgressPhotosFilterComposer({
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

  ColumnFilters<int> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get privateRelPath => $composableBuilder(
    column: $table.privateRelPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnailRelPath => $composableBuilder(
    column: $table.thumbnailRelPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get byteSize => $composableBuilder(
    column: $table.byteSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $ProgressPhotosOrderingComposer
    extends Composer<_$AppDatabase, ProgressPhotos> {
  $ProgressPhotosOrderingComposer({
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

  ColumnOrderings<int> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get privateRelPath => $composableBuilder(
    column: $table.privateRelPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnailRelPath => $composableBuilder(
    column: $table.thumbnailRelPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get byteSize => $composableBuilder(
    column: $table.byteSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ProgressPhotosAnnotationComposer
    extends Composer<_$AppDatabase, ProgressPhotos> {
  $ProgressPhotosAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get privateRelPath => $composableBuilder(
    column: $table.privateRelPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thumbnailRelPath => $composableBuilder(
    column: $table.thumbnailRelPath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get byteSize =>
      $composableBuilder(column: $table.byteSize, builder: (column) => column);

  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $ProgressPhotosTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ProgressPhotos,
          ProgressPhoto,
          $ProgressPhotosFilterComposer,
          $ProgressPhotosOrderingComposer,
          $ProgressPhotosAnnotationComposer,
          $ProgressPhotosCreateCompanionBuilder,
          $ProgressPhotosUpdateCompanionBuilder,
          (
            ProgressPhoto,
            BaseReferences<_$AppDatabase, ProgressPhotos, ProgressPhoto>,
          ),
          ProgressPhoto,
          PrefetchHooks Function()
        > {
  $ProgressPhotosTableManager(_$AppDatabase db, ProgressPhotos table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ProgressPhotosFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ProgressPhotosOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ProgressPhotosAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<int> takenAt = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<int> offsetMinutes = const Value.absent(),
                Value<String> privateRelPath = const Value.absent(),
                Value<String?> thumbnailRelPath = const Value.absent(),
                Value<int> byteSize = const Value.absent(),
                Value<String> sha256 = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgressPhotosCompanion(
                id: id,
                takenAt: takenAt,
                localDate: localDate,
                offsetMinutes: offsetMinutes,
                privateRelPath: privateRelPath,
                thumbnailRelPath: thumbnailRelPath,
                byteSize: byteSize,
                sha256: sha256,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required int takenAt,
                required String localDate,
                required int offsetMinutes,
                required String privateRelPath,
                Value<String?> thumbnailRelPath = const Value.absent(),
                required int byteSize,
                required String sha256,
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgressPhotosCompanion.insert(
                id: id,
                takenAt: takenAt,
                localDate: localDate,
                offsetMinutes: offsetMinutes,
                privateRelPath: privateRelPath,
                thumbnailRelPath: thumbnailRelPath,
                byteSize: byteSize,
                sha256: sha256,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ProgressPhotos, ProgressPhoto>(table),
                  BaseReferences<_$AppDatabase, ProgressPhotos, ProgressPhoto>(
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

typedef $ProgressPhotosProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ProgressPhotos,
      ProgressPhoto,
      $ProgressPhotosFilterComposer,
      $ProgressPhotosOrderingComposer,
      $ProgressPhotosAnnotationComposer,
      $ProgressPhotosCreateCompanionBuilder,
      $ProgressPhotosUpdateCompanionBuilder,
      (
        ProgressPhoto,
        BaseReferences<_$AppDatabase, ProgressPhotos, ProgressPhoto>,
      ),
      ProgressPhoto,
      PrefetchHooks Function()
    >;
typedef $FoodMasterCreateCompanionBuilder =
    FoodMasterCompanion Function({
      Value<String?> id,
      required String name,
      required String searchText,
      Value<double?> servingGrams,
      Value<double?> kcal100g,
      Value<double?> protein100g,
      Value<double?> carbs100g,
      Value<double?> fat100g,
      Value<String?> sourceRef,
      required int isCustom,
      Value<int> archived,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $FoodMasterUpdateCompanionBuilder =
    FoodMasterCompanion Function({
      Value<String?> id,
      Value<String> name,
      Value<String> searchText,
      Value<double?> servingGrams,
      Value<double?> kcal100g,
      Value<double?> protein100g,
      Value<double?> carbs100g,
      Value<double?> fat100g,
      Value<String?> sourceRef,
      Value<int> isCustom,
      Value<int> archived,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $FoodMasterReferences
    extends BaseReferences<_$AppDatabase, FoodMaster, FoodMasterData> {
  $FoodMasterReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<FoodLogs, List<FoodLog>> _foodLogsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.foodLogs,
    aliasName: 'food_master__id__food_logs__food_id',
  );

  $FoodLogsProcessedTableManager get foodLogsRefs {
    final manager = $FoodLogsTableManager(
      $_db,
      $_db.foodLogs,
    ).filter((f) => f.foodId.id.sqlEquals($_itemColumn<String>('id')));

    final cache = $_typedResult.readTableOrNull(_foodLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $FoodMasterFilterComposer extends Composer<_$AppDatabase, FoodMaster> {
  $FoodMasterFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get servingGrams => $composableBuilder(
    column: $table.servingGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal100g => $composableBuilder(
    column: $table.kcal100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get protein100g => $composableBuilder(
    column: $table.protein100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbs100g => $composableBuilder(
    column: $table.carbs100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat100g => $composableBuilder(
    column: $table.fat100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceRef => $composableBuilder(
    column: $table.sourceRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> foodLogsRefs(
    Expression<bool> Function($FoodLogsFilterComposer f) f,
  ) {
    final $FoodLogsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodLogs,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FoodLogsFilterComposer(
            $db: $db,
            $table: $db.foodLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $FoodMasterOrderingComposer extends Composer<_$AppDatabase, FoodMaster> {
  $FoodMasterOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get servingGrams => $composableBuilder(
    column: $table.servingGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal100g => $composableBuilder(
    column: $table.kcal100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get protein100g => $composableBuilder(
    column: $table.protein100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbs100g => $composableBuilder(
    column: $table.carbs100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat100g => $composableBuilder(
    column: $table.fat100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceRef => $composableBuilder(
    column: $table.sourceRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $FoodMasterAnnotationComposer
    extends Composer<_$AppDatabase, FoodMaster> {
  $FoodMasterAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => column,
  );

  GeneratedColumn<double> get servingGrams => $composableBuilder(
    column: $table.servingGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get kcal100g =>
      $composableBuilder(column: $table.kcal100g, builder: (column) => column);

  GeneratedColumn<double> get protein100g => $composableBuilder(
    column: $table.protein100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get carbs100g =>
      $composableBuilder(column: $table.carbs100g, builder: (column) => column);

  GeneratedColumn<double> get fat100g =>
      $composableBuilder(column: $table.fat100g, builder: (column) => column);

  GeneratedColumn<String> get sourceRef =>
      $composableBuilder(column: $table.sourceRef, builder: (column) => column);

  GeneratedColumn<int> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<int> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> foodLogsRefs<T extends Object>(
    Expression<T> Function($FoodLogsAnnotationComposer a) f,
  ) {
    final $FoodLogsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodLogs,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FoodLogsAnnotationComposer(
            $db: $db,
            $table: $db.foodLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $FoodMasterTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          FoodMaster,
          FoodMasterData,
          $FoodMasterFilterComposer,
          $FoodMasterOrderingComposer,
          $FoodMasterAnnotationComposer,
          $FoodMasterCreateCompanionBuilder,
          $FoodMasterUpdateCompanionBuilder,
          (FoodMasterData, $FoodMasterReferences),
          FoodMasterData,
          PrefetchHooks Function({bool foodLogsRefs})
        > {
  $FoodMasterTableManager(_$AppDatabase db, FoodMaster table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FoodMasterFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FoodMasterOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FoodMasterAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> searchText = const Value.absent(),
                Value<double?> servingGrams = const Value.absent(),
                Value<double?> kcal100g = const Value.absent(),
                Value<double?> protein100g = const Value.absent(),
                Value<double?> carbs100g = const Value.absent(),
                Value<double?> fat100g = const Value.absent(),
                Value<String?> sourceRef = const Value.absent(),
                Value<int> isCustom = const Value.absent(),
                Value<int> archived = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodMasterCompanion(
                id: id,
                name: name,
                searchText: searchText,
                servingGrams: servingGrams,
                kcal100g: kcal100g,
                protein100g: protein100g,
                carbs100g: carbs100g,
                fat100g: fat100g,
                sourceRef: sourceRef,
                isCustom: isCustom,
                archived: archived,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String name,
                required String searchText,
                Value<double?> servingGrams = const Value.absent(),
                Value<double?> kcal100g = const Value.absent(),
                Value<double?> protein100g = const Value.absent(),
                Value<double?> carbs100g = const Value.absent(),
                Value<double?> fat100g = const Value.absent(),
                Value<String?> sourceRef = const Value.absent(),
                required int isCustom,
                Value<int> archived = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => FoodMasterCompanion.insert(
                id: id,
                name: name,
                searchText: searchText,
                servingGrams: servingGrams,
                kcal100g: kcal100g,
                protein100g: protein100g,
                carbs100g: carbs100g,
                fat100g: fat100g,
                sourceRef: sourceRef,
                isCustom: isCustom,
                archived: archived,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<FoodMaster, FoodMasterData>(table),
                  $FoodMasterReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({foodLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (foodLogsRefs) db.foodLogs],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (foodLogsRefs)
                    await $_getPrefetchedDataByColumns<
                      FoodMasterData,
                      FoodMaster,
                      FoodLog,
                      FoodLogs
                    >(
                      currentTable: table,
                      referencedTable: $FoodMasterReferences._foodLogsRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $FoodMasterReferences(db, table, p0).foodLogsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'food_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $FoodMasterProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      FoodMaster,
      FoodMasterData,
      $FoodMasterFilterComposer,
      $FoodMasterOrderingComposer,
      $FoodMasterAnnotationComposer,
      $FoodMasterCreateCompanionBuilder,
      $FoodMasterUpdateCompanionBuilder,
      (FoodMasterData, $FoodMasterReferences),
      FoodMasterData,
      PrefetchHooks Function({bool foodLogsRefs})
    >;
typedef $FoodLogsCreateCompanionBuilder =
    FoodLogsCompanion Function({
      Value<String?> id,
      Value<String?> foodId,
      required String nameSnapshot,
      required int loggedAt,
      required String localDate,
      required int offsetMinutes,
      required String meal,
      required double grams,
      Value<double?> kcal,
      Value<double?> proteinG,
      Value<double?> carbsG,
      Value<double?> fatG,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $FoodLogsUpdateCompanionBuilder =
    FoodLogsCompanion Function({
      Value<String?> id,
      Value<String?> foodId,
      Value<String> nameSnapshot,
      Value<int> loggedAt,
      Value<String> localDate,
      Value<int> offsetMinutes,
      Value<String> meal,
      Value<double> grams,
      Value<double?> kcal,
      Value<double?> proteinG,
      Value<double?> carbsG,
      Value<double?> fatG,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $FoodLogsReferences
    extends BaseReferences<_$AppDatabase, FoodLogs, FoodLog> {
  $FoodLogsReferences(super.$_db, super.$_table, super.$_typedResult);

  static FoodMaster _foodIdTable(_$AppDatabase db) =>
      db.foodMaster.createAlias('food_logs__food_id__food_master__id');

  $FoodMasterProcessedTableManager? get foodId {
    final $_column = $_itemColumn<String>('food_id');
    if ($_column == null) return null;
    final manager = $FoodMasterTableManager(
      $_db,
      $_db.foodMaster,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $FoodLogsFilterComposer extends Composer<_$AppDatabase, FoodLogs> {
  $FoodLogsFilterComposer({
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

  ColumnFilters<String> get nameSnapshot => $composableBuilder(
    column: $table.nameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meal => $composableBuilder(
    column: $table.meal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbsG => $composableBuilder(
    column: $table.carbsG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $FoodMasterFilterComposer get foodId {
    final $FoodMasterFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodMaster,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FoodMasterFilterComposer(
            $db: $db,
            $table: $db.foodMaster,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FoodLogsOrderingComposer extends Composer<_$AppDatabase, FoodLogs> {
  $FoodLogsOrderingComposer({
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

  ColumnOrderings<String> get nameSnapshot => $composableBuilder(
    column: $table.nameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meal => $composableBuilder(
    column: $table.meal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbsG => $composableBuilder(
    column: $table.carbsG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $FoodMasterOrderingComposer get foodId {
    final $FoodMasterOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodMaster,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FoodMasterOrderingComposer(
            $db: $db,
            $table: $db.foodMaster,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FoodLogsAnnotationComposer extends Composer<_$AppDatabase, FoodLogs> {
  $FoodLogsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameSnapshot => $composableBuilder(
    column: $table.nameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get meal =>
      $composableBuilder(column: $table.meal, builder: (column) => column);

  GeneratedColumn<double> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get proteinG =>
      $composableBuilder(column: $table.proteinG, builder: (column) => column);

  GeneratedColumn<double> get carbsG =>
      $composableBuilder(column: $table.carbsG, builder: (column) => column);

  GeneratedColumn<double> get fatG =>
      $composableBuilder(column: $table.fatG, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $FoodMasterAnnotationComposer get foodId {
    final $FoodMasterAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foodMaster,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FoodMasterAnnotationComposer(
            $db: $db,
            $table: $db.foodMaster,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FoodLogsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          FoodLogs,
          FoodLog,
          $FoodLogsFilterComposer,
          $FoodLogsOrderingComposer,
          $FoodLogsAnnotationComposer,
          $FoodLogsCreateCompanionBuilder,
          $FoodLogsUpdateCompanionBuilder,
          (FoodLog, $FoodLogsReferences),
          FoodLog,
          PrefetchHooks Function({bool foodId})
        > {
  $FoodLogsTableManager(_$AppDatabase db, FoodLogs table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FoodLogsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FoodLogsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FoodLogsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String?> foodId = const Value.absent(),
                Value<String> nameSnapshot = const Value.absent(),
                Value<int> loggedAt = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<int> offsetMinutes = const Value.absent(),
                Value<String> meal = const Value.absent(),
                Value<double> grams = const Value.absent(),
                Value<double?> kcal = const Value.absent(),
                Value<double?> proteinG = const Value.absent(),
                Value<double?> carbsG = const Value.absent(),
                Value<double?> fatG = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodLogsCompanion(
                id: id,
                foodId: foodId,
                nameSnapshot: nameSnapshot,
                loggedAt: loggedAt,
                localDate: localDate,
                offsetMinutes: offsetMinutes,
                meal: meal,
                grams: grams,
                kcal: kcal,
                proteinG: proteinG,
                carbsG: carbsG,
                fatG: fatG,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String?> foodId = const Value.absent(),
                required String nameSnapshot,
                required int loggedAt,
                required String localDate,
                required int offsetMinutes,
                required String meal,
                required double grams,
                Value<double?> kcal = const Value.absent(),
                Value<double?> proteinG = const Value.absent(),
                Value<double?> carbsG = const Value.absent(),
                Value<double?> fatG = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => FoodLogsCompanion.insert(
                id: id,
                foodId: foodId,
                nameSnapshot: nameSnapshot,
                loggedAt: loggedAt,
                localDate: localDate,
                offsetMinutes: offsetMinutes,
                meal: meal,
                grams: grams,
                kcal: kcal,
                proteinG: proteinG,
                carbsG: carbsG,
                fatG: fatG,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<FoodLogs, FoodLog>(table),
                  $FoodLogsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({foodId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (foodId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.foodId,
                                referencedTable: $FoodLogsReferences
                                    ._foodIdTable(db),
                                referencedColumn: $FoodLogsReferences
                                    ._foodIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $FoodLogsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      FoodLogs,
      FoodLog,
      $FoodLogsFilterComposer,
      $FoodLogsOrderingComposer,
      $FoodLogsAnnotationComposer,
      $FoodLogsCreateCompanionBuilder,
      $FoodLogsUpdateCompanionBuilder,
      (FoodLog, $FoodLogsReferences),
      FoodLog,
      PrefetchHooks Function({bool foodId})
    >;
typedef $WaterLogsCreateCompanionBuilder =
    WaterLogsCompanion Function({
      Value<String?> id,
      required int loggedAt,
      required String localDate,
      required int offsetMinutes,
      required int volumeMl,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $WaterLogsUpdateCompanionBuilder =
    WaterLogsCompanion Function({
      Value<String?> id,
      Value<int> loggedAt,
      Value<String> localDate,
      Value<int> offsetMinutes,
      Value<int> volumeMl,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $WaterLogsFilterComposer extends Composer<_$AppDatabase, WaterLogs> {
  $WaterLogsFilterComposer({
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

  ColumnFilters<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get volumeMl => $composableBuilder(
    column: $table.volumeMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $WaterLogsOrderingComposer extends Composer<_$AppDatabase, WaterLogs> {
  $WaterLogsOrderingComposer({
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

  ColumnOrderings<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get volumeMl => $composableBuilder(
    column: $table.volumeMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $WaterLogsAnnotationComposer extends Composer<_$AppDatabase, WaterLogs> {
  $WaterLogsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get volumeMl =>
      $composableBuilder(column: $table.volumeMl, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $WaterLogsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          WaterLogs,
          WaterLog,
          $WaterLogsFilterComposer,
          $WaterLogsOrderingComposer,
          $WaterLogsAnnotationComposer,
          $WaterLogsCreateCompanionBuilder,
          $WaterLogsUpdateCompanionBuilder,
          (WaterLog, BaseReferences<_$AppDatabase, WaterLogs, WaterLog>),
          WaterLog,
          PrefetchHooks Function()
        > {
  $WaterLogsTableManager(_$AppDatabase db, WaterLogs table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $WaterLogsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $WaterLogsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $WaterLogsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<int> loggedAt = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<int> offsetMinutes = const Value.absent(),
                Value<int> volumeMl = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterLogsCompanion(
                id: id,
                loggedAt: loggedAt,
                localDate: localDate,
                offsetMinutes: offsetMinutes,
                volumeMl: volumeMl,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required int loggedAt,
                required String localDate,
                required int offsetMinutes,
                required int volumeMl,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => WaterLogsCompanion.insert(
                id: id,
                loggedAt: loggedAt,
                localDate: localDate,
                offsetMinutes: offsetMinutes,
                volumeMl: volumeMl,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<WaterLogs, WaterLog>(table),
                  BaseReferences<_$AppDatabase, WaterLogs, WaterLog>(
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

typedef $WaterLogsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      WaterLogs,
      WaterLog,
      $WaterLogsFilterComposer,
      $WaterLogsOrderingComposer,
      $WaterLogsAnnotationComposer,
      $WaterLogsCreateCompanionBuilder,
      $WaterLogsUpdateCompanionBuilder,
      (WaterLog, BaseReferences<_$AppDatabase, WaterLogs, WaterLog>),
      WaterLog,
      PrefetchHooks Function()
    >;
typedef $FitnessGoalsCreateCompanionBuilder =
    FitnessGoalsCompanion Function({
      Value<String?> id,
      required String metric,
      required double value,
      required String unit,
      required int userDefined,
      required int active,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $FitnessGoalsUpdateCompanionBuilder =
    FitnessGoalsCompanion Function({
      Value<String?> id,
      Value<String> metric,
      Value<double> value,
      Value<String> unit,
      Value<int> userDefined,
      Value<int> active,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $FitnessGoalsFilterComposer
    extends Composer<_$AppDatabase, FitnessGoals> {
  $FitnessGoalsFilterComposer({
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

  ColumnFilters<String> get metric => $composableBuilder(
    column: $table.metric,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userDefined => $composableBuilder(
    column: $table.userDefined,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $FitnessGoalsOrderingComposer
    extends Composer<_$AppDatabase, FitnessGoals> {
  $FitnessGoalsOrderingComposer({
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

  ColumnOrderings<String> get metric => $composableBuilder(
    column: $table.metric,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userDefined => $composableBuilder(
    column: $table.userDefined,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $FitnessGoalsAnnotationComposer
    extends Composer<_$AppDatabase, FitnessGoals> {
  $FitnessGoalsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get metric =>
      $composableBuilder(column: $table.metric, builder: (column) => column);

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<int> get userDefined => $composableBuilder(
    column: $table.userDefined,
    builder: (column) => column,
  );

  GeneratedColumn<int> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $FitnessGoalsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          FitnessGoals,
          FitnessGoal,
          $FitnessGoalsFilterComposer,
          $FitnessGoalsOrderingComposer,
          $FitnessGoalsAnnotationComposer,
          $FitnessGoalsCreateCompanionBuilder,
          $FitnessGoalsUpdateCompanionBuilder,
          (
            FitnessGoal,
            BaseReferences<_$AppDatabase, FitnessGoals, FitnessGoal>,
          ),
          FitnessGoal,
          PrefetchHooks Function()
        > {
  $FitnessGoalsTableManager(_$AppDatabase db, FitnessGoals table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FitnessGoalsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FitnessGoalsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FitnessGoalsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> metric = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<int> userDefined = const Value.absent(),
                Value<int> active = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FitnessGoalsCompanion(
                id: id,
                metric: metric,
                value: value,
                unit: unit,
                userDefined: userDefined,
                active: active,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String metric,
                required double value,
                required String unit,
                required int userDefined,
                required int active,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => FitnessGoalsCompanion.insert(
                id: id,
                metric: metric,
                value: value,
                unit: unit,
                userDefined: userDefined,
                active: active,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<FitnessGoals, FitnessGoal>(table),
                  BaseReferences<_$AppDatabase, FitnessGoals, FitnessGoal>(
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

typedef $FitnessGoalsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      FitnessGoals,
      FitnessGoal,
      $FitnessGoalsFilterComposer,
      $FitnessGoalsOrderingComposer,
      $FitnessGoalsAnnotationComposer,
      $FitnessGoalsCreateCompanionBuilder,
      $FitnessGoalsUpdateCompanionBuilder,
      (FitnessGoal, BaseReferences<_$AppDatabase, FitnessGoals, FitnessGoal>),
      FitnessGoal,
      PrefetchHooks Function()
    >;
typedef $RemindersCreateCompanionBuilder =
    RemindersCompanion Function({
      Value<String?> id,
      required String kind,
      required int hour,
      required int minute,
      required int weekdaysMask,
      required int enabled,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $RemindersUpdateCompanionBuilder =
    RemindersCompanion Function({
      Value<String?> id,
      Value<String> kind,
      Value<int> hour,
      Value<int> minute,
      Value<int> weekdaysMask,
      Value<int> enabled,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $RemindersFilterComposer extends Composer<_$AppDatabase, Reminders> {
  $RemindersFilterComposer({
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

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $RemindersOrderingComposer extends Composer<_$AppDatabase, Reminders> {
  $RemindersOrderingComposer({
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

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $RemindersAnnotationComposer extends Composer<_$AppDatabase, Reminders> {
  $RemindersAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get hour =>
      $composableBuilder(column: $table.hour, builder: (column) => column);

  GeneratedColumn<int> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);

  GeneratedColumn<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => column,
  );

  GeneratedColumn<int> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $RemindersTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Reminders,
          Reminder,
          $RemindersFilterComposer,
          $RemindersOrderingComposer,
          $RemindersAnnotationComposer,
          $RemindersCreateCompanionBuilder,
          $RemindersUpdateCompanionBuilder,
          (Reminder, BaseReferences<_$AppDatabase, Reminders, Reminder>),
          Reminder,
          PrefetchHooks Function()
        > {
  $RemindersTableManager(_$AppDatabase db, Reminders table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RemindersFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RemindersOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $RemindersAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> hour = const Value.absent(),
                Value<int> minute = const Value.absent(),
                Value<int> weekdaysMask = const Value.absent(),
                Value<int> enabled = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion(
                id: id,
                kind: kind,
                hour: hour,
                minute: minute,
                weekdaysMask: weekdaysMask,
                enabled: enabled,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String kind,
                required int hour,
                required int minute,
                required int weekdaysMask,
                required int enabled,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion.insert(
                id: id,
                kind: kind,
                hour: hour,
                minute: minute,
                weekdaysMask: weekdaysMask,
                enabled: enabled,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Reminders, Reminder>(table),
                  BaseReferences<_$AppDatabase, Reminders, Reminder>(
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

typedef $RemindersProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Reminders,
      Reminder,
      $RemindersFilterComposer,
      $RemindersOrderingComposer,
      $RemindersAnnotationComposer,
      $RemindersCreateCompanionBuilder,
      $RemindersUpdateCompanionBuilder,
      (Reminder, BaseReferences<_$AppDatabase, Reminders, Reminder>),
      Reminder,
      PrefetchHooks Function()
    >;
typedef $AppSettingsCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String?> key,
      required String valueJson,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $AppSettingsUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String?> key,
      Value<String> valueJson,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $AppSettingsFilterComposer extends Composer<_$AppDatabase, AppSettings> {
  $AppSettingsFilterComposer({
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

  ColumnFilters<String> get valueJson => $composableBuilder(
    column: $table.valueJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $AppSettingsOrderingComposer
    extends Composer<_$AppDatabase, AppSettings> {
  $AppSettingsOrderingComposer({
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

  ColumnOrderings<String> get valueJson => $composableBuilder(
    column: $table.valueJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $AppSettingsAnnotationComposer
    extends Composer<_$AppDatabase, AppSettings> {
  $AppSettingsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get valueJson =>
      $composableBuilder(column: $table.valueJson, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $AppSettingsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          AppSettings,
          AppSetting,
          $AppSettingsFilterComposer,
          $AppSettingsOrderingComposer,
          $AppSettingsAnnotationComposer,
          $AppSettingsCreateCompanionBuilder,
          $AppSettingsUpdateCompanionBuilder,
          (AppSetting, BaseReferences<_$AppDatabase, AppSettings, AppSetting>),
          AppSetting,
          PrefetchHooks Function()
        > {
  $AppSettingsTableManager(_$AppDatabase db, AppSettings table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $AppSettingsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $AppSettingsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $AppSettingsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> key = const Value.absent(),
                Value<String> valueJson = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(
                key: key,
                valueJson: valueJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> key = const Value.absent(),
                required String valueJson,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                valueJson: valueJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<AppSettings, AppSetting>(table),
                  BaseReferences<_$AppDatabase, AppSettings, AppSetting>(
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

typedef $AppSettingsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      AppSettings,
      AppSetting,
      $AppSettingsFilterComposer,
      $AppSettingsOrderingComposer,
      $AppSettingsAnnotationComposer,
      $AppSettingsCreateCompanionBuilder,
      $AppSettingsUpdateCompanionBuilder,
      (AppSetting, BaseReferences<_$AppDatabase, AppSettings, AppSetting>),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $PurchaseEntitlementsCreateCompanionBuilder =
    PurchaseEntitlementsCompanion Function({
      Value<String?> productId,
      required String displayState,
      Value<int?> lastObservedAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $PurchaseEntitlementsUpdateCompanionBuilder =
    PurchaseEntitlementsCompanion Function({
      Value<String?> productId,
      Value<String> displayState,
      Value<int?> lastObservedAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $PurchaseEntitlementsFilterComposer
    extends Composer<_$AppDatabase, PurchaseEntitlements> {
  $PurchaseEntitlementsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayState => $composableBuilder(
    column: $table.displayState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastObservedAt => $composableBuilder(
    column: $table.lastObservedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $PurchaseEntitlementsOrderingComposer
    extends Composer<_$AppDatabase, PurchaseEntitlements> {
  $PurchaseEntitlementsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayState => $composableBuilder(
    column: $table.displayState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastObservedAt => $composableBuilder(
    column: $table.lastObservedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $PurchaseEntitlementsAnnotationComposer
    extends Composer<_$AppDatabase, PurchaseEntitlements> {
  $PurchaseEntitlementsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<String> get displayState => $composableBuilder(
    column: $table.displayState,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastObservedAt => $composableBuilder(
    column: $table.lastObservedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $PurchaseEntitlementsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          PurchaseEntitlements,
          PurchaseEntitlement,
          $PurchaseEntitlementsFilterComposer,
          $PurchaseEntitlementsOrderingComposer,
          $PurchaseEntitlementsAnnotationComposer,
          $PurchaseEntitlementsCreateCompanionBuilder,
          $PurchaseEntitlementsUpdateCompanionBuilder,
          (
            PurchaseEntitlement,
            BaseReferences<
              _$AppDatabase,
              PurchaseEntitlements,
              PurchaseEntitlement
            >,
          ),
          PurchaseEntitlement,
          PrefetchHooks Function()
        > {
  $PurchaseEntitlementsTableManager(
    _$AppDatabase db,
    PurchaseEntitlements table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PurchaseEntitlementsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PurchaseEntitlementsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PurchaseEntitlementsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> productId = const Value.absent(),
                Value<String> displayState = const Value.absent(),
                Value<int?> lastObservedAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PurchaseEntitlementsCompanion(
                productId: productId,
                displayState: displayState,
                lastObservedAt: lastObservedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> productId = const Value.absent(),
                required String displayState,
                Value<int?> lastObservedAt = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PurchaseEntitlementsCompanion.insert(
                productId: productId,
                displayState: displayState,
                lastObservedAt: lastObservedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<PurchaseEntitlements, PurchaseEntitlement>(table),
                  BaseReferences<
                    _$AppDatabase,
                    PurchaseEntitlements,
                    PurchaseEntitlement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $PurchaseEntitlementsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      PurchaseEntitlements,
      PurchaseEntitlement,
      $PurchaseEntitlementsFilterComposer,
      $PurchaseEntitlementsOrderingComposer,
      $PurchaseEntitlementsAnnotationComposer,
      $PurchaseEntitlementsCreateCompanionBuilder,
      $PurchaseEntitlementsUpdateCompanionBuilder,
      (
        PurchaseEntitlement,
        BaseReferences<
          _$AppDatabase,
          PurchaseEntitlements,
          PurchaseEntitlement
        >,
      ),
      PurchaseEntitlement,
      PrefetchHooks Function()
    >;
typedef $BackupHistoryCreateCompanionBuilder =
    BackupHistoryCompanion Function({
      Value<String?> id,
      required String operation,
      required String status,
      required int createdAt,
      required int formatVersion,
      Value<int> rowid,
    });
typedef $BackupHistoryUpdateCompanionBuilder =
    BackupHistoryCompanion Function({
      Value<String?> id,
      Value<String> operation,
      Value<String> status,
      Value<int> createdAt,
      Value<int> formatVersion,
      Value<int> rowid,
    });

class $BackupHistoryFilterComposer
    extends Composer<_$AppDatabase, BackupHistory> {
  $BackupHistoryFilterComposer({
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

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get formatVersion => $composableBuilder(
    column: $table.formatVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $BackupHistoryOrderingComposer
    extends Composer<_$AppDatabase, BackupHistory> {
  $BackupHistoryOrderingComposer({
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

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get formatVersion => $composableBuilder(
    column: $table.formatVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $BackupHistoryAnnotationComposer
    extends Composer<_$AppDatabase, BackupHistory> {
  $BackupHistoryAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get formatVersion => $composableBuilder(
    column: $table.formatVersion,
    builder: (column) => column,
  );
}

class $BackupHistoryTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          BackupHistory,
          BackupHistoryData,
          $BackupHistoryFilterComposer,
          $BackupHistoryOrderingComposer,
          $BackupHistoryAnnotationComposer,
          $BackupHistoryCreateCompanionBuilder,
          $BackupHistoryUpdateCompanionBuilder,
          (
            BackupHistoryData,
            BaseReferences<_$AppDatabase, BackupHistory, BackupHistoryData>,
          ),
          BackupHistoryData,
          PrefetchHooks Function()
        > {
  $BackupHistoryTableManager(_$AppDatabase db, BackupHistory table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $BackupHistoryFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $BackupHistoryOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $BackupHistoryAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> formatVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BackupHistoryCompanion(
                id: id,
                operation: operation,
                status: status,
                createdAt: createdAt,
                formatVersion: formatVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                required String operation,
                required String status,
                required int createdAt,
                required int formatVersion,
                Value<int> rowid = const Value.absent(),
              }) => BackupHistoryCompanion.insert(
                id: id,
                operation: operation,
                status: status,
                createdAt: createdAt,
                formatVersion: formatVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<BackupHistory, BackupHistoryData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    BackupHistory,
                    BackupHistoryData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $BackupHistoryProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      BackupHistory,
      BackupHistoryData,
      $BackupHistoryFilterComposer,
      $BackupHistoryOrderingComposer,
      $BackupHistoryAnnotationComposer,
      $BackupHistoryCreateCompanionBuilder,
      $BackupHistoryUpdateCompanionBuilder,
      (
        BackupHistoryData,
        BaseReferences<_$AppDatabase, BackupHistory, BackupHistoryData>,
      ),
      BackupHistoryData,
      PrefetchHooks Function()
    >;
typedef $SeedMetadataCreateCompanionBuilder =
    SeedMetadataCompanion Function({
      Value<String?> contentKey,
      required int version,
      required String checksum,
      required int appliedAt,
      Value<int> rowid,
    });
typedef $SeedMetadataUpdateCompanionBuilder =
    SeedMetadataCompanion Function({
      Value<String?> contentKey,
      Value<int> version,
      Value<String> checksum,
      Value<int> appliedAt,
      Value<int> rowid,
    });

class $SeedMetadataFilterComposer
    extends Composer<_$AppDatabase, SeedMetadata> {
  $SeedMetadataFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checksum => $composableBuilder(
    column: $table.checksum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get appliedAt => $composableBuilder(
    column: $table.appliedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $SeedMetadataOrderingComposer
    extends Composer<_$AppDatabase, SeedMetadata> {
  $SeedMetadataOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checksum => $composableBuilder(
    column: $table.checksum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get appliedAt => $composableBuilder(
    column: $table.appliedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $SeedMetadataAnnotationComposer
    extends Composer<_$AppDatabase, SeedMetadata> {
  $SeedMetadataAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get checksum =>
      $composableBuilder(column: $table.checksum, builder: (column) => column);

  GeneratedColumn<int> get appliedAt =>
      $composableBuilder(column: $table.appliedAt, builder: (column) => column);
}

class $SeedMetadataTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          SeedMetadata,
          SeedMetadataData,
          $SeedMetadataFilterComposer,
          $SeedMetadataOrderingComposer,
          $SeedMetadataAnnotationComposer,
          $SeedMetadataCreateCompanionBuilder,
          $SeedMetadataUpdateCompanionBuilder,
          (
            SeedMetadataData,
            BaseReferences<_$AppDatabase, SeedMetadata, SeedMetadataData>,
          ),
          SeedMetadataData,
          PrefetchHooks Function()
        > {
  $SeedMetadataTableManager(_$AppDatabase db, SeedMetadata table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $SeedMetadataFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $SeedMetadataOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $SeedMetadataAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> contentKey = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> checksum = const Value.absent(),
                Value<int> appliedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SeedMetadataCompanion(
                contentKey: contentKey,
                version: version,
                checksum: checksum,
                appliedAt: appliedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> contentKey = const Value.absent(),
                required int version,
                required String checksum,
                required int appliedAt,
                Value<int> rowid = const Value.absent(),
              }) => SeedMetadataCompanion.insert(
                contentKey: contentKey,
                version: version,
                checksum: checksum,
                appliedAt: appliedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<SeedMetadata, SeedMetadataData>(table),
                  BaseReferences<_$AppDatabase, SeedMetadata, SeedMetadataData>(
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

typedef $SeedMetadataProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      SeedMetadata,
      SeedMetadataData,
      $SeedMetadataFilterComposer,
      $SeedMetadataOrderingComposer,
      $SeedMetadataAnnotationComposer,
      $SeedMetadataCreateCompanionBuilder,
      $SeedMetadataUpdateCompanionBuilder,
      (
        SeedMetadataData,
        BaseReferences<_$AppDatabase, SeedMetadata, SeedMetadataData>,
      ),
      SeedMetadataData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $UserProfilesTableManager get userProfiles =>
      $UserProfilesTableManager(_db, _db.userProfiles);
  $MuscleGroupsTableManager get muscleGroups =>
      $MuscleGroupsTableManager(_db, _db.muscleGroups);
  $EquipmentTableManager get equipment =>
      $EquipmentTableManager(_db, _db.equipment);
  $ExercisesTableManager get exercises =>
      $ExercisesTableManager(_db, _db.exercises);
  $ExerciseMusclesTableManager get exerciseMuscles =>
      $ExerciseMusclesTableManager(_db, _db.exerciseMuscles);
  $ExerciseFavoritesTableManager get exerciseFavorites =>
      $ExerciseFavoritesTableManager(_db, _db.exerciseFavorites);
  $WorkoutPlansTableManager get workoutPlans =>
      $WorkoutPlansTableManager(_db, _db.workoutPlans);
  $WorkoutPlanDaysTableManager get workoutPlanDays =>
      $WorkoutPlanDaysTableManager(_db, _db.workoutPlanDays);
  $WorkoutPlanExercisesTableManager get workoutPlanExercises =>
      $WorkoutPlanExercisesTableManager(_db, _db.workoutPlanExercises);
  $WorkoutSessionsTableManager get workoutSessions =>
      $WorkoutSessionsTableManager(_db, _db.workoutSessions);
  $SessionExercisesTableManager get sessionExercises =>
      $SessionExercisesTableManager(_db, _db.sessionExercises);
  $WorkoutSetsTableManager get workoutSets =>
      $WorkoutSetsTableManager(_db, _db.workoutSets);
  $PersonalRecordsTableManager get personalRecords =>
      $PersonalRecordsTableManager(_db, _db.personalRecords);
  $BodyMeasurementsTableManager get bodyMeasurements =>
      $BodyMeasurementsTableManager(_db, _db.bodyMeasurements);
  $ProgressPhotosTableManager get progressPhotos =>
      $ProgressPhotosTableManager(_db, _db.progressPhotos);
  $FoodMasterTableManager get foodMaster =>
      $FoodMasterTableManager(_db, _db.foodMaster);
  $FoodLogsTableManager get foodLogs =>
      $FoodLogsTableManager(_db, _db.foodLogs);
  $WaterLogsTableManager get waterLogs =>
      $WaterLogsTableManager(_db, _db.waterLogs);
  $FitnessGoalsTableManager get fitnessGoals =>
      $FitnessGoalsTableManager(_db, _db.fitnessGoals);
  $RemindersTableManager get reminders =>
      $RemindersTableManager(_db, _db.reminders);
  $AppSettingsTableManager get appSettings =>
      $AppSettingsTableManager(_db, _db.appSettings);
  $PurchaseEntitlementsTableManager get purchaseEntitlements =>
      $PurchaseEntitlementsTableManager(_db, _db.purchaseEntitlements);
  $BackupHistoryTableManager get backupHistory =>
      $BackupHistoryTableManager(_db, _db.backupHistory);
  $SeedMetadataTableManager get seedMetadata =>
      $SeedMetadataTableManager(_db, _db.seedMetadata);
}
