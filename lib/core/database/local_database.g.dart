// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_database.dart';

// ignore_for_file: type=lint
class $TagsTable extends Tags with TableInfo<$TagsTable, Tag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
      'tag_id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
      'color', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _lastUpdatedMeta =
      const VerificationMeta('lastUpdated');
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
      'last_updated', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [tagId, name, color, lastUpdated];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tags';
  @override
  VerificationContext validateIntegrity(Insertable<Tag> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('tag_id')) {
      context.handle(
          _tagIdMeta, tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('last_updated')) {
      context.handle(
          _lastUpdatedMeta,
          lastUpdated.isAcceptableOrUnknown(
              data['last_updated']!, _lastUpdatedMeta));
    } else if (isInserting) {
      context.missing(_lastUpdatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tagId};
  @override
  Tag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tag(
      tagId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tag_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color'])!,
      lastUpdated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_updated'])!,
    );
  }

  @override
  $TagsTable createAlias(String alias) {
    return $TagsTable(attachedDatabase, alias);
  }
}

class Tag extends DataClass implements Insertable<Tag> {
  final int tagId;
  final String name;
  final int color;
  final DateTime lastUpdated;
  const Tag(
      {required this.tagId,
      required this.name,
      required this.color,
      required this.lastUpdated});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['tag_id'] = Variable<int>(tagId);
    map['name'] = Variable<String>(name);
    map['color'] = Variable<int>(color);
    map['last_updated'] = Variable<DateTime>(lastUpdated);
    return map;
  }

  TagsCompanion toCompanion(bool nullToAbsent) {
    return TagsCompanion(
      tagId: Value(tagId),
      name: Value(name),
      color: Value(color),
      lastUpdated: Value(lastUpdated),
    );
  }

  factory Tag.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tag(
      tagId: serializer.fromJson<int>(json['tagId']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<int>(json['color']),
      lastUpdated: serializer.fromJson<DateTime>(json['lastUpdated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tagId': serializer.toJson<int>(tagId),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<int>(color),
      'lastUpdated': serializer.toJson<DateTime>(lastUpdated),
    };
  }

  Tag copyWith({int? tagId, String? name, int? color, DateTime? lastUpdated}) =>
      Tag(
        tagId: tagId ?? this.tagId,
        name: name ?? this.name,
        color: color ?? this.color,
        lastUpdated: lastUpdated ?? this.lastUpdated,
      );
  Tag copyWithCompanion(TagsCompanion data) {
    return Tag(
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      lastUpdated:
          data.lastUpdated.present ? data.lastUpdated.value : this.lastUpdated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tag(')
          ..write('tagId: $tagId, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(tagId, name, color, lastUpdated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tag &&
          other.tagId == this.tagId &&
          other.name == this.name &&
          other.color == this.color &&
          other.lastUpdated == this.lastUpdated);
}

class TagsCompanion extends UpdateCompanion<Tag> {
  final Value<int> tagId;
  final Value<String> name;
  final Value<int> color;
  final Value<DateTime> lastUpdated;
  const TagsCompanion({
    this.tagId = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.lastUpdated = const Value.absent(),
  });
  TagsCompanion.insert({
    this.tagId = const Value.absent(),
    required String name,
    required int color,
    required DateTime lastUpdated,
  })  : name = Value(name),
        color = Value(color),
        lastUpdated = Value(lastUpdated);
  static Insertable<Tag> custom({
    Expression<int>? tagId,
    Expression<String>? name,
    Expression<int>? color,
    Expression<DateTime>? lastUpdated,
  }) {
    return RawValuesInsertable({
      if (tagId != null) 'tag_id': tagId,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (lastUpdated != null) 'last_updated': lastUpdated,
    });
  }

  TagsCompanion copyWith(
      {Value<int>? tagId,
      Value<String>? name,
      Value<int>? color,
      Value<DateTime>? lastUpdated}) {
    return TagsCompanion(
      tagId: tagId ?? this.tagId,
      name: name ?? this.name,
      color: color ?? this.color,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tagId.present) {
      map['tag_id'] = Variable<int>(tagId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsCompanion(')
          ..write('tagId: $tagId, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }
}

class $TagsOrderTable extends TagsOrder
    with TableInfo<$TagsOrderTable, TagsOrderData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagsOrderTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _orderMeta = const VerificationMeta('order');
  @override
  late final GeneratedColumn<String> order = GeneratedColumn<String>(
      'order', aliasedName, false,
      additionalChecks: GeneratedColumn.checkTextLength(),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _lastUpdatedMeta =
      const VerificationMeta('lastUpdated');
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
      'last_updated', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, order, lastUpdated];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tags_order';
  @override
  VerificationContext validateIntegrity(Insertable<TagsOrderData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('order')) {
      context.handle(
          _orderMeta, order.isAcceptableOrUnknown(data['order']!, _orderMeta));
    } else if (isInserting) {
      context.missing(_orderMeta);
    }
    if (data.containsKey('last_updated')) {
      context.handle(
          _lastUpdatedMeta,
          lastUpdated.isAcceptableOrUnknown(
              data['last_updated']!, _lastUpdatedMeta));
    } else if (isInserting) {
      context.missing(_lastUpdatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TagsOrderData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TagsOrderData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      order: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}order'])!,
      lastUpdated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_updated'])!,
    );
  }

  @override
  $TagsOrderTable createAlias(String alias) {
    return $TagsOrderTable(attachedDatabase, alias);
  }
}

class TagsOrderData extends DataClass implements Insertable<TagsOrderData> {
  final int id;
  final String order;
  final DateTime lastUpdated;
  const TagsOrderData(
      {required this.id, required this.order, required this.lastUpdated});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['order'] = Variable<String>(order);
    map['last_updated'] = Variable<DateTime>(lastUpdated);
    return map;
  }

  TagsOrderCompanion toCompanion(bool nullToAbsent) {
    return TagsOrderCompanion(
      id: Value(id),
      order: Value(order),
      lastUpdated: Value(lastUpdated),
    );
  }

  factory TagsOrderData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TagsOrderData(
      id: serializer.fromJson<int>(json['id']),
      order: serializer.fromJson<String>(json['order']),
      lastUpdated: serializer.fromJson<DateTime>(json['lastUpdated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'order': serializer.toJson<String>(order),
      'lastUpdated': serializer.toJson<DateTime>(lastUpdated),
    };
  }

  TagsOrderData copyWith({int? id, String? order, DateTime? lastUpdated}) =>
      TagsOrderData(
        id: id ?? this.id,
        order: order ?? this.order,
        lastUpdated: lastUpdated ?? this.lastUpdated,
      );
  TagsOrderData copyWithCompanion(TagsOrderCompanion data) {
    return TagsOrderData(
      id: data.id.present ? data.id.value : this.id,
      order: data.order.present ? data.order.value : this.order,
      lastUpdated:
          data.lastUpdated.present ? data.lastUpdated.value : this.lastUpdated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TagsOrderData(')
          ..write('id: $id, ')
          ..write('order: $order, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, order, lastUpdated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TagsOrderData &&
          other.id == this.id &&
          other.order == this.order &&
          other.lastUpdated == this.lastUpdated);
}

class TagsOrderCompanion extends UpdateCompanion<TagsOrderData> {
  final Value<int> id;
  final Value<String> order;
  final Value<DateTime> lastUpdated;
  const TagsOrderCompanion({
    this.id = const Value.absent(),
    this.order = const Value.absent(),
    this.lastUpdated = const Value.absent(),
  });
  TagsOrderCompanion.insert({
    this.id = const Value.absent(),
    required String order,
    required DateTime lastUpdated,
  })  : order = Value(order),
        lastUpdated = Value(lastUpdated);
  static Insertable<TagsOrderData> custom({
    Expression<int>? id,
    Expression<String>? order,
    Expression<DateTime>? lastUpdated,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (order != null) 'order': order,
      if (lastUpdated != null) 'last_updated': lastUpdated,
    });
  }

  TagsOrderCompanion copyWith(
      {Value<int>? id, Value<String>? order, Value<DateTime>? lastUpdated}) {
    return TagsOrderCompanion(
      id: id ?? this.id,
      order: order ?? this.order,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (order.present) {
      map['order'] = Variable<String>(order.value);
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsOrderCompanion(')
          ..write('id: $id, ')
          ..write('order: $order, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }
}

class $FocusSessionsTable extends FocusSessions
    with TableInfo<$FocusSessionsTable, FocusSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FocusSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _focusSessionIdMeta =
      const VerificationMeta('focusSessionId');
  @override
  late final GeneratedColumn<int> focusSessionId = GeneratedColumn<int>(
      'focus_session_id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _timerTypeMeta =
      const VerificationMeta('timerType');
  @override
  late final GeneratedColumnWithTypeConverter<FocusTimerType, int> timerType =
      GeneratedColumn<int>('timer_type', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<FocusTimerType>(
              $FocusSessionsTable.$convertertimerType);
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
      'tag_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES tags (tag_id)'));
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<int> taskId = GeneratedColumn<int>(
      'task_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _startTimeMeta =
      const VerificationMeta('startTime');
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
      'start_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endTimeMeta =
      const VerificationMeta('endTime');
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
      'end_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _focusSecondsMeta =
      const VerificationMeta('focusSeconds');
  @override
  late final GeneratedColumn<int> focusSeconds = GeneratedColumn<int>(
      'focus_seconds', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _breakSecondsMeta =
      const VerificationMeta('breakSeconds');
  @override
  late final GeneratedColumn<int> breakSeconds = GeneratedColumn<int>(
      'break_seconds', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _lastUpdatedMeta =
      const VerificationMeta('lastUpdated');
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
      'last_updated', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        focusSessionId,
        timerType,
        tagId,
        taskId,
        startTime,
        endTime,
        focusSeconds,
        breakSeconds,
        lastUpdated
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_sessions';
  @override
  VerificationContext validateIntegrity(Insertable<FocusSession> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('focus_session_id')) {
      context.handle(
          _focusSessionIdMeta,
          focusSessionId.isAcceptableOrUnknown(
              data['focus_session_id']!, _focusSessionIdMeta));
    }
    context.handle(_timerTypeMeta, const VerificationResult.success());
    if (data.containsKey('tag_id')) {
      context.handle(
          _tagIdMeta, tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta));
    }
    if (data.containsKey('task_id')) {
      context.handle(_taskIdMeta,
          taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta));
    }
    if (data.containsKey('start_time')) {
      context.handle(_startTimeMeta,
          startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta));
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(_endTimeMeta,
          endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta));
    } else if (isInserting) {
      context.missing(_endTimeMeta);
    }
    if (data.containsKey('focus_seconds')) {
      context.handle(
          _focusSecondsMeta,
          focusSeconds.isAcceptableOrUnknown(
              data['focus_seconds']!, _focusSecondsMeta));
    } else if (isInserting) {
      context.missing(_focusSecondsMeta);
    }
    if (data.containsKey('break_seconds')) {
      context.handle(
          _breakSecondsMeta,
          breakSeconds.isAcceptableOrUnknown(
              data['break_seconds']!, _breakSecondsMeta));
    } else if (isInserting) {
      context.missing(_breakSecondsMeta);
    }
    if (data.containsKey('last_updated')) {
      context.handle(
          _lastUpdatedMeta,
          lastUpdated.isAcceptableOrUnknown(
              data['last_updated']!, _lastUpdatedMeta));
    } else if (isInserting) {
      context.missing(_lastUpdatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {focusSessionId};
  @override
  FocusSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusSession(
      focusSessionId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}focus_session_id'])!,
      timerType: $FocusSessionsTable.$convertertimerType.fromSql(
          attachedDatabase.typeMapping
              .read(DriftSqlType.int, data['${effectivePrefix}timer_type'])!),
      tagId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tag_id']),
      taskId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}task_id']),
      startTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_time'])!,
      endTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_time'])!,
      focusSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}focus_seconds'])!,
      breakSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}break_seconds'])!,
      lastUpdated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_updated'])!,
    );
  }

  @override
  $FocusSessionsTable createAlias(String alias) {
    return $FocusSessionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FocusTimerType, int, int> $convertertimerType =
      const EnumIndexConverter<FocusTimerType>(FocusTimerType.values);
}

class FocusSession extends DataClass implements Insertable<FocusSession> {
  final int focusSessionId;
  final FocusTimerType timerType;
  final int? tagId;
  final int? taskId;
  final DateTime startTime;
  final DateTime endTime;
  final int focusSeconds;
  final int breakSeconds;
  final DateTime lastUpdated;
  const FocusSession(
      {required this.focusSessionId,
      required this.timerType,
      this.tagId,
      this.taskId,
      required this.startTime,
      required this.endTime,
      required this.focusSeconds,
      required this.breakSeconds,
      required this.lastUpdated});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['focus_session_id'] = Variable<int>(focusSessionId);
    {
      map['timer_type'] = Variable<int>(
          $FocusSessionsTable.$convertertimerType.toSql(timerType));
    }
    if (!nullToAbsent || tagId != null) {
      map['tag_id'] = Variable<int>(tagId);
    }
    if (!nullToAbsent || taskId != null) {
      map['task_id'] = Variable<int>(taskId);
    }
    map['start_time'] = Variable<DateTime>(startTime);
    map['end_time'] = Variable<DateTime>(endTime);
    map['focus_seconds'] = Variable<int>(focusSeconds);
    map['break_seconds'] = Variable<int>(breakSeconds);
    map['last_updated'] = Variable<DateTime>(lastUpdated);
    return map;
  }

  FocusSessionsCompanion toCompanion(bool nullToAbsent) {
    return FocusSessionsCompanion(
      focusSessionId: Value(focusSessionId),
      timerType: Value(timerType),
      tagId:
          tagId == null && nullToAbsent ? const Value.absent() : Value(tagId),
      taskId:
          taskId == null && nullToAbsent ? const Value.absent() : Value(taskId),
      startTime: Value(startTime),
      endTime: Value(endTime),
      focusSeconds: Value(focusSeconds),
      breakSeconds: Value(breakSeconds),
      lastUpdated: Value(lastUpdated),
    );
  }

  factory FocusSession.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusSession(
      focusSessionId: serializer.fromJson<int>(json['focusSessionId']),
      timerType: $FocusSessionsTable.$convertertimerType
          .fromJson(serializer.fromJson<int>(json['timerType'])),
      tagId: serializer.fromJson<int?>(json['tagId']),
      taskId: serializer.fromJson<int?>(json['taskId']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime>(json['endTime']),
      focusSeconds: serializer.fromJson<int>(json['focusSeconds']),
      breakSeconds: serializer.fromJson<int>(json['breakSeconds']),
      lastUpdated: serializer.fromJson<DateTime>(json['lastUpdated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'focusSessionId': serializer.toJson<int>(focusSessionId),
      'timerType': serializer.toJson<int>(
          $FocusSessionsTable.$convertertimerType.toJson(timerType)),
      'tagId': serializer.toJson<int?>(tagId),
      'taskId': serializer.toJson<int?>(taskId),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime>(endTime),
      'focusSeconds': serializer.toJson<int>(focusSeconds),
      'breakSeconds': serializer.toJson<int>(breakSeconds),
      'lastUpdated': serializer.toJson<DateTime>(lastUpdated),
    };
  }

  FocusSession copyWith(
          {int? focusSessionId,
          FocusTimerType? timerType,
          Value<int?> tagId = const Value.absent(),
          Value<int?> taskId = const Value.absent(),
          DateTime? startTime,
          DateTime? endTime,
          int? focusSeconds,
          int? breakSeconds,
          DateTime? lastUpdated}) =>
      FocusSession(
        focusSessionId: focusSessionId ?? this.focusSessionId,
        timerType: timerType ?? this.timerType,
        tagId: tagId.present ? tagId.value : this.tagId,
        taskId: taskId.present ? taskId.value : this.taskId,
        startTime: startTime ?? this.startTime,
        endTime: endTime ?? this.endTime,
        focusSeconds: focusSeconds ?? this.focusSeconds,
        breakSeconds: breakSeconds ?? this.breakSeconds,
        lastUpdated: lastUpdated ?? this.lastUpdated,
      );
  FocusSession copyWithCompanion(FocusSessionsCompanion data) {
    return FocusSession(
      focusSessionId: data.focusSessionId.present
          ? data.focusSessionId.value
          : this.focusSessionId,
      timerType: data.timerType.present ? data.timerType.value : this.timerType,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      focusSeconds: data.focusSeconds.present
          ? data.focusSeconds.value
          : this.focusSeconds,
      breakSeconds: data.breakSeconds.present
          ? data.breakSeconds.value
          : this.breakSeconds,
      lastUpdated:
          data.lastUpdated.present ? data.lastUpdated.value : this.lastUpdated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusSession(')
          ..write('focusSessionId: $focusSessionId, ')
          ..write('timerType: $timerType, ')
          ..write('tagId: $tagId, ')
          ..write('taskId: $taskId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('focusSeconds: $focusSeconds, ')
          ..write('breakSeconds: $breakSeconds, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(focusSessionId, timerType, tagId, taskId,
      startTime, endTime, focusSeconds, breakSeconds, lastUpdated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusSession &&
          other.focusSessionId == this.focusSessionId &&
          other.timerType == this.timerType &&
          other.tagId == this.tagId &&
          other.taskId == this.taskId &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.focusSeconds == this.focusSeconds &&
          other.breakSeconds == this.breakSeconds &&
          other.lastUpdated == this.lastUpdated);
}

class FocusSessionsCompanion extends UpdateCompanion<FocusSession> {
  final Value<int> focusSessionId;
  final Value<FocusTimerType> timerType;
  final Value<int?> tagId;
  final Value<int?> taskId;
  final Value<DateTime> startTime;
  final Value<DateTime> endTime;
  final Value<int> focusSeconds;
  final Value<int> breakSeconds;
  final Value<DateTime> lastUpdated;
  const FocusSessionsCompanion({
    this.focusSessionId = const Value.absent(),
    this.timerType = const Value.absent(),
    this.tagId = const Value.absent(),
    this.taskId = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.focusSeconds = const Value.absent(),
    this.breakSeconds = const Value.absent(),
    this.lastUpdated = const Value.absent(),
  });
  FocusSessionsCompanion.insert({
    this.focusSessionId = const Value.absent(),
    required FocusTimerType timerType,
    this.tagId = const Value.absent(),
    this.taskId = const Value.absent(),
    required DateTime startTime,
    required DateTime endTime,
    required int focusSeconds,
    required int breakSeconds,
    required DateTime lastUpdated,
  })  : timerType = Value(timerType),
        startTime = Value(startTime),
        endTime = Value(endTime),
        focusSeconds = Value(focusSeconds),
        breakSeconds = Value(breakSeconds),
        lastUpdated = Value(lastUpdated);
  static Insertable<FocusSession> custom({
    Expression<int>? focusSessionId,
    Expression<int>? timerType,
    Expression<int>? tagId,
    Expression<int>? taskId,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<int>? focusSeconds,
    Expression<int>? breakSeconds,
    Expression<DateTime>? lastUpdated,
  }) {
    return RawValuesInsertable({
      if (focusSessionId != null) 'focus_session_id': focusSessionId,
      if (timerType != null) 'timer_type': timerType,
      if (tagId != null) 'tag_id': tagId,
      if (taskId != null) 'task_id': taskId,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (focusSeconds != null) 'focus_seconds': focusSeconds,
      if (breakSeconds != null) 'break_seconds': breakSeconds,
      if (lastUpdated != null) 'last_updated': lastUpdated,
    });
  }

  FocusSessionsCompanion copyWith(
      {Value<int>? focusSessionId,
      Value<FocusTimerType>? timerType,
      Value<int?>? tagId,
      Value<int?>? taskId,
      Value<DateTime>? startTime,
      Value<DateTime>? endTime,
      Value<int>? focusSeconds,
      Value<int>? breakSeconds,
      Value<DateTime>? lastUpdated}) {
    return FocusSessionsCompanion(
      focusSessionId: focusSessionId ?? this.focusSessionId,
      timerType: timerType ?? this.timerType,
      tagId: tagId ?? this.tagId,
      taskId: taskId ?? this.taskId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      focusSeconds: focusSeconds ?? this.focusSeconds,
      breakSeconds: breakSeconds ?? this.breakSeconds,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (focusSessionId.present) {
      map['focus_session_id'] = Variable<int>(focusSessionId.value);
    }
    if (timerType.present) {
      map['timer_type'] = Variable<int>(
          $FocusSessionsTable.$convertertimerType.toSql(timerType.value));
    }
    if (tagId.present) {
      map['tag_id'] = Variable<int>(tagId.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<int>(taskId.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (focusSeconds.present) {
      map['focus_seconds'] = Variable<int>(focusSeconds.value);
    }
    if (breakSeconds.present) {
      map['break_seconds'] = Variable<int>(breakSeconds.value);
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionsCompanion(')
          ..write('focusSessionId: $focusSessionId, ')
          ..write('timerType: $timerType, ')
          ..write('tagId: $tagId, ')
          ..write('taskId: $taskId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('focusSeconds: $focusSeconds, ')
          ..write('breakSeconds: $breakSeconds, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }
}

class $FocusSessionSettingsTable extends FocusSessionSettings
    with TableInfo<$FocusSessionSettingsTable, FocusSessionSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FocusSessionSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _timerTypeMeta =
      const VerificationMeta('timerType');
  @override
  late final GeneratedColumnWithTypeConverter<FocusTimerType, int> timerType =
      GeneratedColumn<int>('timer_type', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<FocusTimerType>(
              $FocusSessionSettingsTable.$convertertimerType);
  static const VerificationMeta _countdownTimeMeta =
      const VerificationMeta('countdownTime');
  @override
  late final GeneratedColumn<int> countdownTime = GeneratedColumn<int>(
      'countdown_time', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _customCountdownTimeMeta =
      const VerificationMeta('customCountdownTime');
  @override
  late final GeneratedColumn<int> customCountdownTime = GeneratedColumn<int>(
      'custom_countdown_time', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastSelectedTagIdMeta =
      const VerificationMeta('lastSelectedTagId');
  @override
  late final GeneratedColumn<int> lastSelectedTagId = GeneratedColumn<int>(
      'last_selected_tag_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES tags (tag_id)'));
  static const VerificationMeta _lastSelectedTaskIdMeta =
      const VerificationMeta('lastSelectedTaskId');
  @override
  late final GeneratedColumn<int> lastSelectedTaskId = GeneratedColumn<int>(
      'last_selected_task_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastUpdatedMeta =
      const VerificationMeta('lastUpdated');
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
      'last_updated', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        timerType,
        countdownTime,
        customCountdownTime,
        lastSelectedTagId,
        lastSelectedTaskId,
        lastUpdated
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_session_settings';
  @override
  VerificationContext validateIntegrity(
      Insertable<FocusSessionSetting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    context.handle(_timerTypeMeta, const VerificationResult.success());
    if (data.containsKey('countdown_time')) {
      context.handle(
          _countdownTimeMeta,
          countdownTime.isAcceptableOrUnknown(
              data['countdown_time']!, _countdownTimeMeta));
    } else if (isInserting) {
      context.missing(_countdownTimeMeta);
    }
    if (data.containsKey('custom_countdown_time')) {
      context.handle(
          _customCountdownTimeMeta,
          customCountdownTime.isAcceptableOrUnknown(
              data['custom_countdown_time']!, _customCountdownTimeMeta));
    }
    if (data.containsKey('last_selected_tag_id')) {
      context.handle(
          _lastSelectedTagIdMeta,
          lastSelectedTagId.isAcceptableOrUnknown(
              data['last_selected_tag_id']!, _lastSelectedTagIdMeta));
    }
    if (data.containsKey('last_selected_task_id')) {
      context.handle(
          _lastSelectedTaskIdMeta,
          lastSelectedTaskId.isAcceptableOrUnknown(
              data['last_selected_task_id']!, _lastSelectedTaskIdMeta));
    }
    if (data.containsKey('last_updated')) {
      context.handle(
          _lastUpdatedMeta,
          lastUpdated.isAcceptableOrUnknown(
              data['last_updated']!, _lastUpdatedMeta));
    } else if (isInserting) {
      context.missing(_lastUpdatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FocusSessionSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusSessionSetting(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      timerType: $FocusSessionSettingsTable.$convertertimerType.fromSql(
          attachedDatabase.typeMapping
              .read(DriftSqlType.int, data['${effectivePrefix}timer_type'])!),
      countdownTime: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}countdown_time'])!,
      customCountdownTime: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}custom_countdown_time']),
      lastSelectedTagId: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}last_selected_tag_id']),
      lastSelectedTaskId: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}last_selected_task_id']),
      lastUpdated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_updated'])!,
    );
  }

  @override
  $FocusSessionSettingsTable createAlias(String alias) {
    return $FocusSessionSettingsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FocusTimerType, int, int> $convertertimerType =
      const EnumIndexConverter<FocusTimerType>(FocusTimerType.values);
}

class FocusSessionSetting extends DataClass
    implements Insertable<FocusSessionSetting> {
  final int id;
  final FocusTimerType timerType;
  final int countdownTime;
  final int? customCountdownTime;
  final int? lastSelectedTagId;
  final int? lastSelectedTaskId;
  final DateTime lastUpdated;
  const FocusSessionSetting(
      {required this.id,
      required this.timerType,
      required this.countdownTime,
      this.customCountdownTime,
      this.lastSelectedTagId,
      this.lastSelectedTaskId,
      required this.lastUpdated});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['timer_type'] = Variable<int>(
          $FocusSessionSettingsTable.$convertertimerType.toSql(timerType));
    }
    map['countdown_time'] = Variable<int>(countdownTime);
    if (!nullToAbsent || customCountdownTime != null) {
      map['custom_countdown_time'] = Variable<int>(customCountdownTime);
    }
    if (!nullToAbsent || lastSelectedTagId != null) {
      map['last_selected_tag_id'] = Variable<int>(lastSelectedTagId);
    }
    if (!nullToAbsent || lastSelectedTaskId != null) {
      map['last_selected_task_id'] = Variable<int>(lastSelectedTaskId);
    }
    map['last_updated'] = Variable<DateTime>(lastUpdated);
    return map;
  }

  FocusSessionSettingsCompanion toCompanion(bool nullToAbsent) {
    return FocusSessionSettingsCompanion(
      id: Value(id),
      timerType: Value(timerType),
      countdownTime: Value(countdownTime),
      customCountdownTime: customCountdownTime == null && nullToAbsent
          ? const Value.absent()
          : Value(customCountdownTime),
      lastSelectedTagId: lastSelectedTagId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSelectedTagId),
      lastSelectedTaskId: lastSelectedTaskId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSelectedTaskId),
      lastUpdated: Value(lastUpdated),
    );
  }

  factory FocusSessionSetting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusSessionSetting(
      id: serializer.fromJson<int>(json['id']),
      timerType: $FocusSessionSettingsTable.$convertertimerType
          .fromJson(serializer.fromJson<int>(json['timerType'])),
      countdownTime: serializer.fromJson<int>(json['countdownTime']),
      customCountdownTime:
          serializer.fromJson<int?>(json['customCountdownTime']),
      lastSelectedTagId: serializer.fromJson<int?>(json['lastSelectedTagId']),
      lastSelectedTaskId: serializer.fromJson<int?>(json['lastSelectedTaskId']),
      lastUpdated: serializer.fromJson<DateTime>(json['lastUpdated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'timerType': serializer.toJson<int>(
          $FocusSessionSettingsTable.$convertertimerType.toJson(timerType)),
      'countdownTime': serializer.toJson<int>(countdownTime),
      'customCountdownTime': serializer.toJson<int?>(customCountdownTime),
      'lastSelectedTagId': serializer.toJson<int?>(lastSelectedTagId),
      'lastSelectedTaskId': serializer.toJson<int?>(lastSelectedTaskId),
      'lastUpdated': serializer.toJson<DateTime>(lastUpdated),
    };
  }

  FocusSessionSetting copyWith(
          {int? id,
          FocusTimerType? timerType,
          int? countdownTime,
          Value<int?> customCountdownTime = const Value.absent(),
          Value<int?> lastSelectedTagId = const Value.absent(),
          Value<int?> lastSelectedTaskId = const Value.absent(),
          DateTime? lastUpdated}) =>
      FocusSessionSetting(
        id: id ?? this.id,
        timerType: timerType ?? this.timerType,
        countdownTime: countdownTime ?? this.countdownTime,
        customCountdownTime: customCountdownTime.present
            ? customCountdownTime.value
            : this.customCountdownTime,
        lastSelectedTagId: lastSelectedTagId.present
            ? lastSelectedTagId.value
            : this.lastSelectedTagId,
        lastSelectedTaskId: lastSelectedTaskId.present
            ? lastSelectedTaskId.value
            : this.lastSelectedTaskId,
        lastUpdated: lastUpdated ?? this.lastUpdated,
      );
  FocusSessionSetting copyWithCompanion(FocusSessionSettingsCompanion data) {
    return FocusSessionSetting(
      id: data.id.present ? data.id.value : this.id,
      timerType: data.timerType.present ? data.timerType.value : this.timerType,
      countdownTime: data.countdownTime.present
          ? data.countdownTime.value
          : this.countdownTime,
      customCountdownTime: data.customCountdownTime.present
          ? data.customCountdownTime.value
          : this.customCountdownTime,
      lastSelectedTagId: data.lastSelectedTagId.present
          ? data.lastSelectedTagId.value
          : this.lastSelectedTagId,
      lastSelectedTaskId: data.lastSelectedTaskId.present
          ? data.lastSelectedTaskId.value
          : this.lastSelectedTaskId,
      lastUpdated:
          data.lastUpdated.present ? data.lastUpdated.value : this.lastUpdated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionSetting(')
          ..write('id: $id, ')
          ..write('timerType: $timerType, ')
          ..write('countdownTime: $countdownTime, ')
          ..write('customCountdownTime: $customCountdownTime, ')
          ..write('lastSelectedTagId: $lastSelectedTagId, ')
          ..write('lastSelectedTaskId: $lastSelectedTaskId, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, timerType, countdownTime,
      customCountdownTime, lastSelectedTagId, lastSelectedTaskId, lastUpdated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusSessionSetting &&
          other.id == this.id &&
          other.timerType == this.timerType &&
          other.countdownTime == this.countdownTime &&
          other.customCountdownTime == this.customCountdownTime &&
          other.lastSelectedTagId == this.lastSelectedTagId &&
          other.lastSelectedTaskId == this.lastSelectedTaskId &&
          other.lastUpdated == this.lastUpdated);
}

class FocusSessionSettingsCompanion
    extends UpdateCompanion<FocusSessionSetting> {
  final Value<int> id;
  final Value<FocusTimerType> timerType;
  final Value<int> countdownTime;
  final Value<int?> customCountdownTime;
  final Value<int?> lastSelectedTagId;
  final Value<int?> lastSelectedTaskId;
  final Value<DateTime> lastUpdated;
  const FocusSessionSettingsCompanion({
    this.id = const Value.absent(),
    this.timerType = const Value.absent(),
    this.countdownTime = const Value.absent(),
    this.customCountdownTime = const Value.absent(),
    this.lastSelectedTagId = const Value.absent(),
    this.lastSelectedTaskId = const Value.absent(),
    this.lastUpdated = const Value.absent(),
  });
  FocusSessionSettingsCompanion.insert({
    this.id = const Value.absent(),
    required FocusTimerType timerType,
    required int countdownTime,
    this.customCountdownTime = const Value.absent(),
    this.lastSelectedTagId = const Value.absent(),
    this.lastSelectedTaskId = const Value.absent(),
    required DateTime lastUpdated,
  })  : timerType = Value(timerType),
        countdownTime = Value(countdownTime),
        lastUpdated = Value(lastUpdated);
  static Insertable<FocusSessionSetting> custom({
    Expression<int>? id,
    Expression<int>? timerType,
    Expression<int>? countdownTime,
    Expression<int>? customCountdownTime,
    Expression<int>? lastSelectedTagId,
    Expression<int>? lastSelectedTaskId,
    Expression<DateTime>? lastUpdated,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (timerType != null) 'timer_type': timerType,
      if (countdownTime != null) 'countdown_time': countdownTime,
      if (customCountdownTime != null)
        'custom_countdown_time': customCountdownTime,
      if (lastSelectedTagId != null) 'last_selected_tag_id': lastSelectedTagId,
      if (lastSelectedTaskId != null)
        'last_selected_task_id': lastSelectedTaskId,
      if (lastUpdated != null) 'last_updated': lastUpdated,
    });
  }

  FocusSessionSettingsCompanion copyWith(
      {Value<int>? id,
      Value<FocusTimerType>? timerType,
      Value<int>? countdownTime,
      Value<int?>? customCountdownTime,
      Value<int?>? lastSelectedTagId,
      Value<int?>? lastSelectedTaskId,
      Value<DateTime>? lastUpdated}) {
    return FocusSessionSettingsCompanion(
      id: id ?? this.id,
      timerType: timerType ?? this.timerType,
      countdownTime: countdownTime ?? this.countdownTime,
      customCountdownTime: customCountdownTime ?? this.customCountdownTime,
      lastSelectedTagId: lastSelectedTagId ?? this.lastSelectedTagId,
      lastSelectedTaskId: lastSelectedTaskId ?? this.lastSelectedTaskId,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (timerType.present) {
      map['timer_type'] = Variable<int>($FocusSessionSettingsTable
          .$convertertimerType
          .toSql(timerType.value));
    }
    if (countdownTime.present) {
      map['countdown_time'] = Variable<int>(countdownTime.value);
    }
    if (customCountdownTime.present) {
      map['custom_countdown_time'] = Variable<int>(customCountdownTime.value);
    }
    if (lastSelectedTagId.present) {
      map['last_selected_tag_id'] = Variable<int>(lastSelectedTagId.value);
    }
    if (lastSelectedTaskId.present) {
      map['last_selected_task_id'] = Variable<int>(lastSelectedTaskId.value);
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionSettingsCompanion(')
          ..write('id: $id, ')
          ..write('timerType: $timerType, ')
          ..write('countdownTime: $countdownTime, ')
          ..write('customCountdownTime: $customCountdownTime, ')
          ..write('lastSelectedTagId: $lastSelectedTagId, ')
          ..write('lastSelectedTaskId: $lastSelectedTaskId, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }
}

class $TasksTable extends Tasks with TableInfo<$TasksTable, Task> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<int> taskId = GeneratedColumn<int>(
      'task_id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _taskNameMeta =
      const VerificationMeta('taskName');
  @override
  late final GeneratedColumn<String> taskName = GeneratedColumn<String>(
      'task_name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
      'tag_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES tags (tag_id)'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _completedAtMeta =
      const VerificationMeta('completedAt');
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
      'completed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastUpdatedMeta =
      const VerificationMeta('lastUpdated');
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
      'last_updated', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        taskId,
        taskName,
        description,
        tagId,
        createdAt,
        completedAt,
        lastUpdated
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tasks';
  @override
  VerificationContext validateIntegrity(Insertable<Task> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('task_id')) {
      context.handle(_taskIdMeta,
          taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta));
    }
    if (data.containsKey('task_name')) {
      context.handle(_taskNameMeta,
          taskName.isAcceptableOrUnknown(data['task_name']!, _taskNameMeta));
    } else if (isInserting) {
      context.missing(_taskNameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('tag_id')) {
      context.handle(
          _tagIdMeta, tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
          _completedAtMeta,
          completedAt.isAcceptableOrUnknown(
              data['completed_at']!, _completedAtMeta));
    }
    if (data.containsKey('last_updated')) {
      context.handle(
          _lastUpdatedMeta,
          lastUpdated.isAcceptableOrUnknown(
              data['last_updated']!, _lastUpdatedMeta));
    } else if (isInserting) {
      context.missing(_lastUpdatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {taskId};
  @override
  Task map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Task(
      taskId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}task_id'])!,
      taskName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}task_name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      tagId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tag_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      completedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}completed_at']),
      lastUpdated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_updated'])!,
    );
  }

  @override
  $TasksTable createAlias(String alias) {
    return $TasksTable(attachedDatabase, alias);
  }
}

class Task extends DataClass implements Insertable<Task> {
  final int taskId;
  final String taskName;
  final String? description;
  final int? tagId;
  final DateTime createdAt;
  final DateTime? completedAt;
  final DateTime lastUpdated;
  const Task(
      {required this.taskId,
      required this.taskName,
      this.description,
      this.tagId,
      required this.createdAt,
      this.completedAt,
      required this.lastUpdated});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['task_id'] = Variable<int>(taskId);
    map['task_name'] = Variable<String>(taskName);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || tagId != null) {
      map['tag_id'] = Variable<int>(tagId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['last_updated'] = Variable<DateTime>(lastUpdated);
    return map;
  }

  TasksCompanion toCompanion(bool nullToAbsent) {
    return TasksCompanion(
      taskId: Value(taskId),
      taskName: Value(taskName),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      tagId:
          tagId == null && nullToAbsent ? const Value.absent() : Value(tagId),
      createdAt: Value(createdAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      lastUpdated: Value(lastUpdated),
    );
  }

  factory Task.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Task(
      taskId: serializer.fromJson<int>(json['taskId']),
      taskName: serializer.fromJson<String>(json['taskName']),
      description: serializer.fromJson<String?>(json['description']),
      tagId: serializer.fromJson<int?>(json['tagId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      lastUpdated: serializer.fromJson<DateTime>(json['lastUpdated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'taskId': serializer.toJson<int>(taskId),
      'taskName': serializer.toJson<String>(taskName),
      'description': serializer.toJson<String?>(description),
      'tagId': serializer.toJson<int?>(tagId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'lastUpdated': serializer.toJson<DateTime>(lastUpdated),
    };
  }

  Task copyWith(
          {int? taskId,
          String? taskName,
          Value<String?> description = const Value.absent(),
          Value<int?> tagId = const Value.absent(),
          DateTime? createdAt,
          Value<DateTime?> completedAt = const Value.absent(),
          DateTime? lastUpdated}) =>
      Task(
        taskId: taskId ?? this.taskId,
        taskName: taskName ?? this.taskName,
        description: description.present ? description.value : this.description,
        tagId: tagId.present ? tagId.value : this.tagId,
        createdAt: createdAt ?? this.createdAt,
        completedAt: completedAt.present ? completedAt.value : this.completedAt,
        lastUpdated: lastUpdated ?? this.lastUpdated,
      );
  Task copyWithCompanion(TasksCompanion data) {
    return Task(
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      taskName: data.taskName.present ? data.taskName.value : this.taskName,
      description:
          data.description.present ? data.description.value : this.description,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      completedAt:
          data.completedAt.present ? data.completedAt.value : this.completedAt,
      lastUpdated:
          data.lastUpdated.present ? data.lastUpdated.value : this.lastUpdated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Task(')
          ..write('taskId: $taskId, ')
          ..write('taskName: $taskName, ')
          ..write('description: $description, ')
          ..write('tagId: $tagId, ')
          ..write('createdAt: $createdAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(taskId, taskName, description, tagId,
      createdAt, completedAt, lastUpdated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Task &&
          other.taskId == this.taskId &&
          other.taskName == this.taskName &&
          other.description == this.description &&
          other.tagId == this.tagId &&
          other.createdAt == this.createdAt &&
          other.completedAt == this.completedAt &&
          other.lastUpdated == this.lastUpdated);
}

class TasksCompanion extends UpdateCompanion<Task> {
  final Value<int> taskId;
  final Value<String> taskName;
  final Value<String?> description;
  final Value<int?> tagId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> completedAt;
  final Value<DateTime> lastUpdated;
  const TasksCompanion({
    this.taskId = const Value.absent(),
    this.taskName = const Value.absent(),
    this.description = const Value.absent(),
    this.tagId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.lastUpdated = const Value.absent(),
  });
  TasksCompanion.insert({
    this.taskId = const Value.absent(),
    required String taskName,
    this.description = const Value.absent(),
    this.tagId = const Value.absent(),
    required DateTime createdAt,
    this.completedAt = const Value.absent(),
    required DateTime lastUpdated,
  })  : taskName = Value(taskName),
        createdAt = Value(createdAt),
        lastUpdated = Value(lastUpdated);
  static Insertable<Task> custom({
    Expression<int>? taskId,
    Expression<String>? taskName,
    Expression<String>? description,
    Expression<int>? tagId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? completedAt,
    Expression<DateTime>? lastUpdated,
  }) {
    return RawValuesInsertable({
      if (taskId != null) 'task_id': taskId,
      if (taskName != null) 'task_name': taskName,
      if (description != null) 'description': description,
      if (tagId != null) 'tag_id': tagId,
      if (createdAt != null) 'created_at': createdAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (lastUpdated != null) 'last_updated': lastUpdated,
    });
  }

  TasksCompanion copyWith(
      {Value<int>? taskId,
      Value<String>? taskName,
      Value<String?>? description,
      Value<int?>? tagId,
      Value<DateTime>? createdAt,
      Value<DateTime?>? completedAt,
      Value<DateTime>? lastUpdated}) {
    return TasksCompanion(
      taskId: taskId ?? this.taskId,
      taskName: taskName ?? this.taskName,
      description: description ?? this.description,
      tagId: tagId ?? this.tagId,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (taskId.present) {
      map['task_id'] = Variable<int>(taskId.value);
    }
    if (taskName.present) {
      map['task_name'] = Variable<String>(taskName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<int>(tagId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TasksCompanion(')
          ..write('taskId: $taskId, ')
          ..write('taskName: $taskName, ')
          ..write('description: $description, ')
          ..write('tagId: $tagId, ')
          ..write('createdAt: $createdAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }
}

class $UncompletedTasksOrderTable extends UncompletedTasksOrder
    with TableInfo<$UncompletedTasksOrderTable, UncompletedTasksOrderData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UncompletedTasksOrderTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _orderMeta = const VerificationMeta('order');
  @override
  late final GeneratedColumn<String> order = GeneratedColumn<String>(
      'order', aliasedName, false,
      additionalChecks: GeneratedColumn.checkTextLength(),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _lastUpdatedMeta =
      const VerificationMeta('lastUpdated');
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
      'last_updated', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, order, lastUpdated];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'uncompleted_tasks_order';
  @override
  VerificationContext validateIntegrity(
      Insertable<UncompletedTasksOrderData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('order')) {
      context.handle(
          _orderMeta, order.isAcceptableOrUnknown(data['order']!, _orderMeta));
    } else if (isInserting) {
      context.missing(_orderMeta);
    }
    if (data.containsKey('last_updated')) {
      context.handle(
          _lastUpdatedMeta,
          lastUpdated.isAcceptableOrUnknown(
              data['last_updated']!, _lastUpdatedMeta));
    } else if (isInserting) {
      context.missing(_lastUpdatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UncompletedTasksOrderData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UncompletedTasksOrderData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      order: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}order'])!,
      lastUpdated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_updated'])!,
    );
  }

  @override
  $UncompletedTasksOrderTable createAlias(String alias) {
    return $UncompletedTasksOrderTable(attachedDatabase, alias);
  }
}

class UncompletedTasksOrderData extends DataClass
    implements Insertable<UncompletedTasksOrderData> {
  final int id;
  final String order;
  final DateTime lastUpdated;
  const UncompletedTasksOrderData(
      {required this.id, required this.order, required this.lastUpdated});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['order'] = Variable<String>(order);
    map['last_updated'] = Variable<DateTime>(lastUpdated);
    return map;
  }

  UncompletedTasksOrderCompanion toCompanion(bool nullToAbsent) {
    return UncompletedTasksOrderCompanion(
      id: Value(id),
      order: Value(order),
      lastUpdated: Value(lastUpdated),
    );
  }

  factory UncompletedTasksOrderData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UncompletedTasksOrderData(
      id: serializer.fromJson<int>(json['id']),
      order: serializer.fromJson<String>(json['order']),
      lastUpdated: serializer.fromJson<DateTime>(json['lastUpdated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'order': serializer.toJson<String>(order),
      'lastUpdated': serializer.toJson<DateTime>(lastUpdated),
    };
  }

  UncompletedTasksOrderData copyWith(
          {int? id, String? order, DateTime? lastUpdated}) =>
      UncompletedTasksOrderData(
        id: id ?? this.id,
        order: order ?? this.order,
        lastUpdated: lastUpdated ?? this.lastUpdated,
      );
  UncompletedTasksOrderData copyWithCompanion(
      UncompletedTasksOrderCompanion data) {
    return UncompletedTasksOrderData(
      id: data.id.present ? data.id.value : this.id,
      order: data.order.present ? data.order.value : this.order,
      lastUpdated:
          data.lastUpdated.present ? data.lastUpdated.value : this.lastUpdated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UncompletedTasksOrderData(')
          ..write('id: $id, ')
          ..write('order: $order, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, order, lastUpdated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UncompletedTasksOrderData &&
          other.id == this.id &&
          other.order == this.order &&
          other.lastUpdated == this.lastUpdated);
}

class UncompletedTasksOrderCompanion
    extends UpdateCompanion<UncompletedTasksOrderData> {
  final Value<int> id;
  final Value<String> order;
  final Value<DateTime> lastUpdated;
  const UncompletedTasksOrderCompanion({
    this.id = const Value.absent(),
    this.order = const Value.absent(),
    this.lastUpdated = const Value.absent(),
  });
  UncompletedTasksOrderCompanion.insert({
    this.id = const Value.absent(),
    required String order,
    required DateTime lastUpdated,
  })  : order = Value(order),
        lastUpdated = Value(lastUpdated);
  static Insertable<UncompletedTasksOrderData> custom({
    Expression<int>? id,
    Expression<String>? order,
    Expression<DateTime>? lastUpdated,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (order != null) 'order': order,
      if (lastUpdated != null) 'last_updated': lastUpdated,
    });
  }

  UncompletedTasksOrderCompanion copyWith(
      {Value<int>? id, Value<String>? order, Value<DateTime>? lastUpdated}) {
    return UncompletedTasksOrderCompanion(
      id: id ?? this.id,
      order: order ?? this.order,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (order.present) {
      map['order'] = Variable<String>(order.value);
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UncompletedTasksOrderCompanion(')
          ..write('id: $id, ')
          ..write('order: $order, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }
}

abstract class _$LocalDatabase extends GeneratedDatabase {
  _$LocalDatabase(QueryExecutor e) : super(e);
  $LocalDatabaseManager get managers => $LocalDatabaseManager(this);
  late final $TagsTable tags = $TagsTable(this);
  late final $TagsOrderTable tagsOrder = $TagsOrderTable(this);
  late final $FocusSessionsTable focusSessions = $FocusSessionsTable(this);
  late final $FocusSessionSettingsTable focusSessionSettings =
      $FocusSessionSettingsTable(this);
  late final $TasksTable tasks = $TasksTable(this);
  late final $UncompletedTasksOrderTable uncompletedTasksOrder =
      $UncompletedTasksOrderTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        tags,
        tagsOrder,
        focusSessions,
        focusSessionSettings,
        tasks,
        uncompletedTasksOrder
      ];
}

typedef $$TagsTableCreateCompanionBuilder = TagsCompanion Function({
  Value<int> tagId,
  required String name,
  required int color,
  required DateTime lastUpdated,
});
typedef $$TagsTableUpdateCompanionBuilder = TagsCompanion Function({
  Value<int> tagId,
  Value<String> name,
  Value<int> color,
  Value<DateTime> lastUpdated,
});

final class $$TagsTableReferences
    extends BaseReferences<_$LocalDatabase, $TagsTable, Tag> {
  $$TagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FocusSessionsTable, List<FocusSession>>
      _focusSessionsRefsTable(_$LocalDatabase db) =>
          MultiTypedResultKey.fromTable(db.focusSessions,
              aliasName:
                  $_aliasNameGenerator(db.tags.tagId, db.focusSessions.tagId));

  $$FocusSessionsTableProcessedTableManager get focusSessionsRefs {
    final manager = $$FocusSessionsTableTableManager($_db, $_db.focusSessions)
        .filter((f) => f.tagId.tagId($_item.tagId));

    final cache = $_typedResult.readTableOrNull(_focusSessionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$FocusSessionSettingsTable,
      List<FocusSessionSetting>> _focusSessionSettingsRefsTable(
          _$LocalDatabase db) =>
      MultiTypedResultKey.fromTable(db.focusSessionSettings,
          aliasName: $_aliasNameGenerator(
              db.tags.tagId, db.focusSessionSettings.lastSelectedTagId));

  $$FocusSessionSettingsTableProcessedTableManager
      get focusSessionSettingsRefs {
    final manager =
        $$FocusSessionSettingsTableTableManager($_db, $_db.focusSessionSettings)
            .filter((f) => f.lastSelectedTagId.tagId($_item.tagId));

    final cache =
        $_typedResult.readTableOrNull(_focusSessionSettingsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TasksTable, List<Task>> _tasksRefsTable(
          _$LocalDatabase db) =>
      MultiTypedResultKey.fromTable(db.tasks,
          aliasName: $_aliasNameGenerator(db.tags.tagId, db.tasks.tagId));

  $$TasksTableProcessedTableManager get tasksRefs {
    final manager = $$TasksTableTableManager($_db, $_db.tasks)
        .filter((f) => f.tagId.tagId($_item.tagId));

    final cache = $_typedResult.readTableOrNull(_tasksRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$TagsTableFilterComposer extends Composer<_$LocalDatabase, $TagsTable> {
  $$TagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get tagId => $composableBuilder(
      column: $table.tagId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnFilters(column));

  Expression<bool> focusSessionsRefs(
      Expression<bool> Function($$FocusSessionsTableFilterComposer f) f) {
    final $$FocusSessionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.focusSessions,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FocusSessionsTableFilterComposer(
              $db: $db,
              $table: $db.focusSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> focusSessionSettingsRefs(
      Expression<bool> Function($$FocusSessionSettingsTableFilterComposer f)
          f) {
    final $$FocusSessionSettingsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.focusSessionSettings,
        getReferencedColumn: (t) => t.lastSelectedTagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FocusSessionSettingsTableFilterComposer(
              $db: $db,
              $table: $db.focusSessionSettings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> tasksRefs(
      Expression<bool> Function($$TasksTableFilterComposer f) f) {
    final $$TasksTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.tasks,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TasksTableFilterComposer(
              $db: $db,
              $table: $db.tasks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TagsTableOrderingComposer
    extends Composer<_$LocalDatabase, $TagsTable> {
  $$TagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get tagId => $composableBuilder(
      column: $table.tagId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnOrderings(column));
}

class $$TagsTableAnnotationComposer
    extends Composer<_$LocalDatabase, $TagsTable> {
  $$TagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get tagId =>
      $composableBuilder(column: $table.tagId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => column);

  Expression<T> focusSessionsRefs<T extends Object>(
      Expression<T> Function($$FocusSessionsTableAnnotationComposer a) f) {
    final $$FocusSessionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.focusSessions,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FocusSessionsTableAnnotationComposer(
              $db: $db,
              $table: $db.focusSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> focusSessionSettingsRefs<T extends Object>(
      Expression<T> Function($$FocusSessionSettingsTableAnnotationComposer a)
          f) {
    final $$FocusSessionSettingsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.tagId,
            referencedTable: $db.focusSessionSettings,
            getReferencedColumn: (t) => t.lastSelectedTagId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FocusSessionSettingsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.focusSessionSettings,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> tasksRefs<T extends Object>(
      Expression<T> Function($$TasksTableAnnotationComposer a) f) {
    final $$TasksTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.tasks,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TasksTableAnnotationComposer(
              $db: $db,
              $table: $db.tasks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TagsTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $TagsTable,
    Tag,
    $$TagsTableFilterComposer,
    $$TagsTableOrderingComposer,
    $$TagsTableAnnotationComposer,
    $$TagsTableCreateCompanionBuilder,
    $$TagsTableUpdateCompanionBuilder,
    (Tag, $$TagsTableReferences),
    Tag,
    PrefetchHooks Function(
        {bool focusSessionsRefs,
        bool focusSessionSettingsRefs,
        bool tasksRefs})> {
  $$TagsTableTableManager(_$LocalDatabase db, $TagsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> tagId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> color = const Value.absent(),
            Value<DateTime> lastUpdated = const Value.absent(),
          }) =>
              TagsCompanion(
            tagId: tagId,
            name: name,
            color: color,
            lastUpdated: lastUpdated,
          ),
          createCompanionCallback: ({
            Value<int> tagId = const Value.absent(),
            required String name,
            required int color,
            required DateTime lastUpdated,
          }) =>
              TagsCompanion.insert(
            tagId: tagId,
            name: name,
            color: color,
            lastUpdated: lastUpdated,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$TagsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {focusSessionsRefs = false,
              focusSessionSettingsRefs = false,
              tasksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (focusSessionsRefs) db.focusSessions,
                if (focusSessionSettingsRefs) db.focusSessionSettings,
                if (tasksRefs) db.tasks
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (focusSessionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$TagsTableReferences._focusSessionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$TagsTableReferences(db, table, p0)
                                .focusSessionsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.tagId == item.tagId),
                        typedResults: items),
                  if (focusSessionSettingsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$TagsTableReferences
                            ._focusSessionSettingsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$TagsTableReferences(db, table, p0)
                                .focusSessionSettingsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems.where(
                                (e) => e.lastSelectedTagId == item.tagId),
                        typedResults: items),
                  if (tasksRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$TagsTableReferences._tasksRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$TagsTableReferences(db, table, p0).tasksRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.tagId == item.tagId),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$TagsTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $TagsTable,
    Tag,
    $$TagsTableFilterComposer,
    $$TagsTableOrderingComposer,
    $$TagsTableAnnotationComposer,
    $$TagsTableCreateCompanionBuilder,
    $$TagsTableUpdateCompanionBuilder,
    (Tag, $$TagsTableReferences),
    Tag,
    PrefetchHooks Function(
        {bool focusSessionsRefs,
        bool focusSessionSettingsRefs,
        bool tasksRefs})>;
typedef $$TagsOrderTableCreateCompanionBuilder = TagsOrderCompanion Function({
  Value<int> id,
  required String order,
  required DateTime lastUpdated,
});
typedef $$TagsOrderTableUpdateCompanionBuilder = TagsOrderCompanion Function({
  Value<int> id,
  Value<String> order,
  Value<DateTime> lastUpdated,
});

class $$TagsOrderTableFilterComposer
    extends Composer<_$LocalDatabase, $TagsOrderTable> {
  $$TagsOrderTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get order => $composableBuilder(
      column: $table.order, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnFilters(column));
}

class $$TagsOrderTableOrderingComposer
    extends Composer<_$LocalDatabase, $TagsOrderTable> {
  $$TagsOrderTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get order => $composableBuilder(
      column: $table.order, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnOrderings(column));
}

class $$TagsOrderTableAnnotationComposer
    extends Composer<_$LocalDatabase, $TagsOrderTable> {
  $$TagsOrderTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get order =>
      $composableBuilder(column: $table.order, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => column);
}

class $$TagsOrderTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $TagsOrderTable,
    TagsOrderData,
    $$TagsOrderTableFilterComposer,
    $$TagsOrderTableOrderingComposer,
    $$TagsOrderTableAnnotationComposer,
    $$TagsOrderTableCreateCompanionBuilder,
    $$TagsOrderTableUpdateCompanionBuilder,
    (
      TagsOrderData,
      BaseReferences<_$LocalDatabase, $TagsOrderTable, TagsOrderData>
    ),
    TagsOrderData,
    PrefetchHooks Function()> {
  $$TagsOrderTableTableManager(_$LocalDatabase db, $TagsOrderTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagsOrderTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagsOrderTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagsOrderTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> order = const Value.absent(),
            Value<DateTime> lastUpdated = const Value.absent(),
          }) =>
              TagsOrderCompanion(
            id: id,
            order: order,
            lastUpdated: lastUpdated,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String order,
            required DateTime lastUpdated,
          }) =>
              TagsOrderCompanion.insert(
            id: id,
            order: order,
            lastUpdated: lastUpdated,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TagsOrderTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $TagsOrderTable,
    TagsOrderData,
    $$TagsOrderTableFilterComposer,
    $$TagsOrderTableOrderingComposer,
    $$TagsOrderTableAnnotationComposer,
    $$TagsOrderTableCreateCompanionBuilder,
    $$TagsOrderTableUpdateCompanionBuilder,
    (
      TagsOrderData,
      BaseReferences<_$LocalDatabase, $TagsOrderTable, TagsOrderData>
    ),
    TagsOrderData,
    PrefetchHooks Function()>;
typedef $$FocusSessionsTableCreateCompanionBuilder = FocusSessionsCompanion
    Function({
  Value<int> focusSessionId,
  required FocusTimerType timerType,
  Value<int?> tagId,
  Value<int?> taskId,
  required DateTime startTime,
  required DateTime endTime,
  required int focusSeconds,
  required int breakSeconds,
  required DateTime lastUpdated,
});
typedef $$FocusSessionsTableUpdateCompanionBuilder = FocusSessionsCompanion
    Function({
  Value<int> focusSessionId,
  Value<FocusTimerType> timerType,
  Value<int?> tagId,
  Value<int?> taskId,
  Value<DateTime> startTime,
  Value<DateTime> endTime,
  Value<int> focusSeconds,
  Value<int> breakSeconds,
  Value<DateTime> lastUpdated,
});

final class $$FocusSessionsTableReferences
    extends BaseReferences<_$LocalDatabase, $FocusSessionsTable, FocusSession> {
  $$FocusSessionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $TagsTable _tagIdTable(_$LocalDatabase db) => db.tags
      .createAlias($_aliasNameGenerator(db.focusSessions.tagId, db.tags.tagId));

  $$TagsTableProcessedTableManager? get tagId {
    if ($_item.tagId == null) return null;
    final manager = $$TagsTableTableManager($_db, $_db.tags)
        .filter((f) => f.tagId($_item.tagId!));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FocusSessionsTableFilterComposer
    extends Composer<_$LocalDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get focusSessionId => $composableBuilder(
      column: $table.focusSessionId,
      builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<FocusTimerType, FocusTimerType, int>
      get timerType => $composableBuilder(
          column: $table.timerType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get taskId => $composableBuilder(
      column: $table.taskId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get focusSeconds => $composableBuilder(
      column: $table.focusSeconds, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get breakSeconds => $composableBuilder(
      column: $table.breakSeconds, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnFilters(column));

  $$TagsTableFilterComposer get tagId {
    final $$TagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableFilterComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FocusSessionsTableOrderingComposer
    extends Composer<_$LocalDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get focusSessionId => $composableBuilder(
      column: $table.focusSessionId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get timerType => $composableBuilder(
      column: $table.timerType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get taskId => $composableBuilder(
      column: $table.taskId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get focusSeconds => $composableBuilder(
      column: $table.focusSeconds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get breakSeconds => $composableBuilder(
      column: $table.breakSeconds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnOrderings(column));

  $$TagsTableOrderingComposer get tagId {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableOrderingComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FocusSessionsTableAnnotationComposer
    extends Composer<_$LocalDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get focusSessionId => $composableBuilder(
      column: $table.focusSessionId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FocusTimerType, int> get timerType =>
      $composableBuilder(column: $table.timerType, builder: (column) => column);

  GeneratedColumn<int> get taskId =>
      $composableBuilder(column: $table.taskId, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<int> get focusSeconds => $composableBuilder(
      column: $table.focusSeconds, builder: (column) => column);

  GeneratedColumn<int> get breakSeconds => $composableBuilder(
      column: $table.breakSeconds, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => column);

  $$TagsTableAnnotationComposer get tagId {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableAnnotationComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FocusSessionsTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $FocusSessionsTable,
    FocusSession,
    $$FocusSessionsTableFilterComposer,
    $$FocusSessionsTableOrderingComposer,
    $$FocusSessionsTableAnnotationComposer,
    $$FocusSessionsTableCreateCompanionBuilder,
    $$FocusSessionsTableUpdateCompanionBuilder,
    (FocusSession, $$FocusSessionsTableReferences),
    FocusSession,
    PrefetchHooks Function({bool tagId})> {
  $$FocusSessionsTableTableManager(
      _$LocalDatabase db, $FocusSessionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FocusSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FocusSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FocusSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> focusSessionId = const Value.absent(),
            Value<FocusTimerType> timerType = const Value.absent(),
            Value<int?> tagId = const Value.absent(),
            Value<int?> taskId = const Value.absent(),
            Value<DateTime> startTime = const Value.absent(),
            Value<DateTime> endTime = const Value.absent(),
            Value<int> focusSeconds = const Value.absent(),
            Value<int> breakSeconds = const Value.absent(),
            Value<DateTime> lastUpdated = const Value.absent(),
          }) =>
              FocusSessionsCompanion(
            focusSessionId: focusSessionId,
            timerType: timerType,
            tagId: tagId,
            taskId: taskId,
            startTime: startTime,
            endTime: endTime,
            focusSeconds: focusSeconds,
            breakSeconds: breakSeconds,
            lastUpdated: lastUpdated,
          ),
          createCompanionCallback: ({
            Value<int> focusSessionId = const Value.absent(),
            required FocusTimerType timerType,
            Value<int?> tagId = const Value.absent(),
            Value<int?> taskId = const Value.absent(),
            required DateTime startTime,
            required DateTime endTime,
            required int focusSeconds,
            required int breakSeconds,
            required DateTime lastUpdated,
          }) =>
              FocusSessionsCompanion.insert(
            focusSessionId: focusSessionId,
            timerType: timerType,
            tagId: tagId,
            taskId: taskId,
            startTime: startTime,
            endTime: endTime,
            focusSeconds: focusSeconds,
            breakSeconds: breakSeconds,
            lastUpdated: lastUpdated,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FocusSessionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({tagId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (tagId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.tagId,
                    referencedTable:
                        $$FocusSessionsTableReferences._tagIdTable(db),
                    referencedColumn:
                        $$FocusSessionsTableReferences._tagIdTable(db).tagId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FocusSessionsTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $FocusSessionsTable,
    FocusSession,
    $$FocusSessionsTableFilterComposer,
    $$FocusSessionsTableOrderingComposer,
    $$FocusSessionsTableAnnotationComposer,
    $$FocusSessionsTableCreateCompanionBuilder,
    $$FocusSessionsTableUpdateCompanionBuilder,
    (FocusSession, $$FocusSessionsTableReferences),
    FocusSession,
    PrefetchHooks Function({bool tagId})>;
typedef $$FocusSessionSettingsTableCreateCompanionBuilder
    = FocusSessionSettingsCompanion Function({
  Value<int> id,
  required FocusTimerType timerType,
  required int countdownTime,
  Value<int?> customCountdownTime,
  Value<int?> lastSelectedTagId,
  Value<int?> lastSelectedTaskId,
  required DateTime lastUpdated,
});
typedef $$FocusSessionSettingsTableUpdateCompanionBuilder
    = FocusSessionSettingsCompanion Function({
  Value<int> id,
  Value<FocusTimerType> timerType,
  Value<int> countdownTime,
  Value<int?> customCountdownTime,
  Value<int?> lastSelectedTagId,
  Value<int?> lastSelectedTaskId,
  Value<DateTime> lastUpdated,
});

final class $$FocusSessionSettingsTableReferences extends BaseReferences<
    _$LocalDatabase, $FocusSessionSettingsTable, FocusSessionSetting> {
  $$FocusSessionSettingsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $TagsTable _lastSelectedTagIdTable(_$LocalDatabase db) =>
      db.tags.createAlias($_aliasNameGenerator(
          db.focusSessionSettings.lastSelectedTagId, db.tags.tagId));

  $$TagsTableProcessedTableManager? get lastSelectedTagId {
    if ($_item.lastSelectedTagId == null) return null;
    final manager = $$TagsTableTableManager($_db, $_db.tags)
        .filter((f) => f.tagId($_item.lastSelectedTagId!));
    final item = $_typedResult.readTableOrNull(_lastSelectedTagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FocusSessionSettingsTableFilterComposer
    extends Composer<_$LocalDatabase, $FocusSessionSettingsTable> {
  $$FocusSessionSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<FocusTimerType, FocusTimerType, int>
      get timerType => $composableBuilder(
          column: $table.timerType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get countdownTime => $composableBuilder(
      column: $table.countdownTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get customCountdownTime => $composableBuilder(
      column: $table.customCountdownTime,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastSelectedTaskId => $composableBuilder(
      column: $table.lastSelectedTaskId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnFilters(column));

  $$TagsTableFilterComposer get lastSelectedTagId {
    final $$TagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lastSelectedTagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableFilterComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FocusSessionSettingsTableOrderingComposer
    extends Composer<_$LocalDatabase, $FocusSessionSettingsTable> {
  $$FocusSessionSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get timerType => $composableBuilder(
      column: $table.timerType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get countdownTime => $composableBuilder(
      column: $table.countdownTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get customCountdownTime => $composableBuilder(
      column: $table.customCountdownTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastSelectedTaskId => $composableBuilder(
      column: $table.lastSelectedTaskId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnOrderings(column));

  $$TagsTableOrderingComposer get lastSelectedTagId {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lastSelectedTagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableOrderingComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FocusSessionSettingsTableAnnotationComposer
    extends Composer<_$LocalDatabase, $FocusSessionSettingsTable> {
  $$FocusSessionSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FocusTimerType, int> get timerType =>
      $composableBuilder(column: $table.timerType, builder: (column) => column);

  GeneratedColumn<int> get countdownTime => $composableBuilder(
      column: $table.countdownTime, builder: (column) => column);

  GeneratedColumn<int> get customCountdownTime => $composableBuilder(
      column: $table.customCountdownTime, builder: (column) => column);

  GeneratedColumn<int> get lastSelectedTaskId => $composableBuilder(
      column: $table.lastSelectedTaskId, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => column);

  $$TagsTableAnnotationComposer get lastSelectedTagId {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lastSelectedTagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableAnnotationComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FocusSessionSettingsTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $FocusSessionSettingsTable,
    FocusSessionSetting,
    $$FocusSessionSettingsTableFilterComposer,
    $$FocusSessionSettingsTableOrderingComposer,
    $$FocusSessionSettingsTableAnnotationComposer,
    $$FocusSessionSettingsTableCreateCompanionBuilder,
    $$FocusSessionSettingsTableUpdateCompanionBuilder,
    (FocusSessionSetting, $$FocusSessionSettingsTableReferences),
    FocusSessionSetting,
    PrefetchHooks Function({bool lastSelectedTagId})> {
  $$FocusSessionSettingsTableTableManager(
      _$LocalDatabase db, $FocusSessionSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FocusSessionSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FocusSessionSettingsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FocusSessionSettingsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<FocusTimerType> timerType = const Value.absent(),
            Value<int> countdownTime = const Value.absent(),
            Value<int?> customCountdownTime = const Value.absent(),
            Value<int?> lastSelectedTagId = const Value.absent(),
            Value<int?> lastSelectedTaskId = const Value.absent(),
            Value<DateTime> lastUpdated = const Value.absent(),
          }) =>
              FocusSessionSettingsCompanion(
            id: id,
            timerType: timerType,
            countdownTime: countdownTime,
            customCountdownTime: customCountdownTime,
            lastSelectedTagId: lastSelectedTagId,
            lastSelectedTaskId: lastSelectedTaskId,
            lastUpdated: lastUpdated,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required FocusTimerType timerType,
            required int countdownTime,
            Value<int?> customCountdownTime = const Value.absent(),
            Value<int?> lastSelectedTagId = const Value.absent(),
            Value<int?> lastSelectedTaskId = const Value.absent(),
            required DateTime lastUpdated,
          }) =>
              FocusSessionSettingsCompanion.insert(
            id: id,
            timerType: timerType,
            countdownTime: countdownTime,
            customCountdownTime: customCountdownTime,
            lastSelectedTagId: lastSelectedTagId,
            lastSelectedTaskId: lastSelectedTaskId,
            lastUpdated: lastUpdated,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FocusSessionSettingsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({lastSelectedTagId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (lastSelectedTagId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.lastSelectedTagId,
                    referencedTable: $$FocusSessionSettingsTableReferences
                        ._lastSelectedTagIdTable(db),
                    referencedColumn: $$FocusSessionSettingsTableReferences
                        ._lastSelectedTagIdTable(db)
                        .tagId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FocusSessionSettingsTableProcessedTableManager
    = ProcessedTableManager<
        _$LocalDatabase,
        $FocusSessionSettingsTable,
        FocusSessionSetting,
        $$FocusSessionSettingsTableFilterComposer,
        $$FocusSessionSettingsTableOrderingComposer,
        $$FocusSessionSettingsTableAnnotationComposer,
        $$FocusSessionSettingsTableCreateCompanionBuilder,
        $$FocusSessionSettingsTableUpdateCompanionBuilder,
        (FocusSessionSetting, $$FocusSessionSettingsTableReferences),
        FocusSessionSetting,
        PrefetchHooks Function({bool lastSelectedTagId})>;
typedef $$TasksTableCreateCompanionBuilder = TasksCompanion Function({
  Value<int> taskId,
  required String taskName,
  Value<String?> description,
  Value<int?> tagId,
  required DateTime createdAt,
  Value<DateTime?> completedAt,
  required DateTime lastUpdated,
});
typedef $$TasksTableUpdateCompanionBuilder = TasksCompanion Function({
  Value<int> taskId,
  Value<String> taskName,
  Value<String?> description,
  Value<int?> tagId,
  Value<DateTime> createdAt,
  Value<DateTime?> completedAt,
  Value<DateTime> lastUpdated,
});

final class $$TasksTableReferences
    extends BaseReferences<_$LocalDatabase, $TasksTable, Task> {
  $$TasksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TagsTable _tagIdTable(_$LocalDatabase db) =>
      db.tags.createAlias($_aliasNameGenerator(db.tasks.tagId, db.tags.tagId));

  $$TagsTableProcessedTableManager? get tagId {
    if ($_item.tagId == null) return null;
    final manager = $$TagsTableTableManager($_db, $_db.tags)
        .filter((f) => f.tagId($_item.tagId!));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TasksTableFilterComposer
    extends Composer<_$LocalDatabase, $TasksTable> {
  $$TasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get taskId => $composableBuilder(
      column: $table.taskId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get taskName => $composableBuilder(
      column: $table.taskName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnFilters(column));

  $$TagsTableFilterComposer get tagId {
    final $$TagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableFilterComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TasksTableOrderingComposer
    extends Composer<_$LocalDatabase, $TasksTable> {
  $$TasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get taskId => $composableBuilder(
      column: $table.taskId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get taskName => $composableBuilder(
      column: $table.taskName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnOrderings(column));

  $$TagsTableOrderingComposer get tagId {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableOrderingComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TasksTableAnnotationComposer
    extends Composer<_$LocalDatabase, $TasksTable> {
  $$TasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get taskId =>
      $composableBuilder(column: $table.taskId, builder: (column) => column);

  GeneratedColumn<String> get taskName =>
      $composableBuilder(column: $table.taskName, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => column);

  $$TagsTableAnnotationComposer get tagId {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableAnnotationComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TasksTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $TasksTable,
    Task,
    $$TasksTableFilterComposer,
    $$TasksTableOrderingComposer,
    $$TasksTableAnnotationComposer,
    $$TasksTableCreateCompanionBuilder,
    $$TasksTableUpdateCompanionBuilder,
    (Task, $$TasksTableReferences),
    Task,
    PrefetchHooks Function({bool tagId})> {
  $$TasksTableTableManager(_$LocalDatabase db, $TasksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> taskId = const Value.absent(),
            Value<String> taskName = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int?> tagId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> completedAt = const Value.absent(),
            Value<DateTime> lastUpdated = const Value.absent(),
          }) =>
              TasksCompanion(
            taskId: taskId,
            taskName: taskName,
            description: description,
            tagId: tagId,
            createdAt: createdAt,
            completedAt: completedAt,
            lastUpdated: lastUpdated,
          ),
          createCompanionCallback: ({
            Value<int> taskId = const Value.absent(),
            required String taskName,
            Value<String?> description = const Value.absent(),
            Value<int?> tagId = const Value.absent(),
            required DateTime createdAt,
            Value<DateTime?> completedAt = const Value.absent(),
            required DateTime lastUpdated,
          }) =>
              TasksCompanion.insert(
            taskId: taskId,
            taskName: taskName,
            description: description,
            tagId: tagId,
            createdAt: createdAt,
            completedAt: completedAt,
            lastUpdated: lastUpdated,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$TasksTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({tagId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (tagId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.tagId,
                    referencedTable: $$TasksTableReferences._tagIdTable(db),
                    referencedColumn:
                        $$TasksTableReferences._tagIdTable(db).tagId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TasksTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $TasksTable,
    Task,
    $$TasksTableFilterComposer,
    $$TasksTableOrderingComposer,
    $$TasksTableAnnotationComposer,
    $$TasksTableCreateCompanionBuilder,
    $$TasksTableUpdateCompanionBuilder,
    (Task, $$TasksTableReferences),
    Task,
    PrefetchHooks Function({bool tagId})>;
typedef $$UncompletedTasksOrderTableCreateCompanionBuilder
    = UncompletedTasksOrderCompanion Function({
  Value<int> id,
  required String order,
  required DateTime lastUpdated,
});
typedef $$UncompletedTasksOrderTableUpdateCompanionBuilder
    = UncompletedTasksOrderCompanion Function({
  Value<int> id,
  Value<String> order,
  Value<DateTime> lastUpdated,
});

class $$UncompletedTasksOrderTableFilterComposer
    extends Composer<_$LocalDatabase, $UncompletedTasksOrderTable> {
  $$UncompletedTasksOrderTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get order => $composableBuilder(
      column: $table.order, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnFilters(column));
}

class $$UncompletedTasksOrderTableOrderingComposer
    extends Composer<_$LocalDatabase, $UncompletedTasksOrderTable> {
  $$UncompletedTasksOrderTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get order => $composableBuilder(
      column: $table.order, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnOrderings(column));
}

class $$UncompletedTasksOrderTableAnnotationComposer
    extends Composer<_$LocalDatabase, $UncompletedTasksOrderTable> {
  $$UncompletedTasksOrderTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get order =>
      $composableBuilder(column: $table.order, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => column);
}

class $$UncompletedTasksOrderTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $UncompletedTasksOrderTable,
    UncompletedTasksOrderData,
    $$UncompletedTasksOrderTableFilterComposer,
    $$UncompletedTasksOrderTableOrderingComposer,
    $$UncompletedTasksOrderTableAnnotationComposer,
    $$UncompletedTasksOrderTableCreateCompanionBuilder,
    $$UncompletedTasksOrderTableUpdateCompanionBuilder,
    (
      UncompletedTasksOrderData,
      BaseReferences<_$LocalDatabase, $UncompletedTasksOrderTable,
          UncompletedTasksOrderData>
    ),
    UncompletedTasksOrderData,
    PrefetchHooks Function()> {
  $$UncompletedTasksOrderTableTableManager(
      _$LocalDatabase db, $UncompletedTasksOrderTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UncompletedTasksOrderTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$UncompletedTasksOrderTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UncompletedTasksOrderTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> order = const Value.absent(),
            Value<DateTime> lastUpdated = const Value.absent(),
          }) =>
              UncompletedTasksOrderCompanion(
            id: id,
            order: order,
            lastUpdated: lastUpdated,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String order,
            required DateTime lastUpdated,
          }) =>
              UncompletedTasksOrderCompanion.insert(
            id: id,
            order: order,
            lastUpdated: lastUpdated,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UncompletedTasksOrderTableProcessedTableManager
    = ProcessedTableManager<
        _$LocalDatabase,
        $UncompletedTasksOrderTable,
        UncompletedTasksOrderData,
        $$UncompletedTasksOrderTableFilterComposer,
        $$UncompletedTasksOrderTableOrderingComposer,
        $$UncompletedTasksOrderTableAnnotationComposer,
        $$UncompletedTasksOrderTableCreateCompanionBuilder,
        $$UncompletedTasksOrderTableUpdateCompanionBuilder,
        (
          UncompletedTasksOrderData,
          BaseReferences<_$LocalDatabase, $UncompletedTasksOrderTable,
              UncompletedTasksOrderData>
        ),
        UncompletedTasksOrderData,
        PrefetchHooks Function()>;

class $LocalDatabaseManager {
  final _$LocalDatabase _db;
  $LocalDatabaseManager(this._db);
  $$TagsTableTableManager get tags => $$TagsTableTableManager(_db, _db.tags);
  $$TagsOrderTableTableManager get tagsOrder =>
      $$TagsOrderTableTableManager(_db, _db.tagsOrder);
  $$FocusSessionsTableTableManager get focusSessions =>
      $$FocusSessionsTableTableManager(_db, _db.focusSessions);
  $$FocusSessionSettingsTableTableManager get focusSessionSettings =>
      $$FocusSessionSettingsTableTableManager(_db, _db.focusSessionSettings);
  $$TasksTableTableManager get tasks =>
      $$TasksTableTableManager(_db, _db.tasks);
  $$UncompletedTasksOrderTableTableManager get uncompletedTasksOrder =>
      $$UncompletedTasksOrderTableTableManager(_db, _db.uncompletedTasksOrder);
}
