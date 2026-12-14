// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $PostureNoteTable extends PostureNote
    with TableInfo<$PostureNoteTable, PostureNoteData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PostureNoteTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PostureStatus, int> statusIdx =
      GeneratedColumn<int>(
        'status_idx',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<PostureStatus>($PostureNoteTable.$converterstatusIdx);
  static const VerificationMeta _durationMeta = const VerificationMeta(
    'duration',
  );
  @override
  late final GeneratedColumn<int> duration = GeneratedColumn<int>(
    'duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _averageAngleMeta = const VerificationMeta(
    'averageAngle',
  );
  @override
  late final GeneratedColumn<int> averageAngle = GeneratedColumn<int>(
    'average_angle',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    statusIdx,
    duration,
    timestamp,
    averageAngle,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'posture_note';
  @override
  VerificationContext validateIntegrity(
    Insertable<PostureNoteData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('duration')) {
      context.handle(
        _durationMeta,
        duration.isAcceptableOrUnknown(data['duration']!, _durationMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    }
    if (data.containsKey('average_angle')) {
      context.handle(
        _averageAngleMeta,
        averageAngle.isAcceptableOrUnknown(
          data['average_angle']!,
          _averageAngleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_averageAngleMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PostureNoteData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PostureNoteData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      statusIdx: $PostureNoteTable.$converterstatusIdx.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}status_idx'],
        )!,
      ),
      duration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      averageAngle: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}average_angle'],
      )!,
    );
  }

  @override
  $PostureNoteTable createAlias(String alias) {
    return $PostureNoteTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PostureStatus, int, int> $converterstatusIdx =
      const EnumIndexConverter<PostureStatus>(PostureStatus.values);
}

class PostureNoteData extends DataClass implements Insertable<PostureNoteData> {
  final int id;
  final PostureStatus statusIdx;
  final int duration;
  final DateTime timestamp;
  final int averageAngle;
  const PostureNoteData({
    required this.id,
    required this.statusIdx,
    required this.duration,
    required this.timestamp,
    required this.averageAngle,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['status_idx'] = Variable<int>(
        $PostureNoteTable.$converterstatusIdx.toSql(statusIdx),
      );
    }
    map['duration'] = Variable<int>(duration);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['average_angle'] = Variable<int>(averageAngle);
    return map;
  }

  PostureNoteCompanion toCompanion(bool nullToAbsent) {
    return PostureNoteCompanion(
      id: Value(id),
      statusIdx: Value(statusIdx),
      duration: Value(duration),
      timestamp: Value(timestamp),
      averageAngle: Value(averageAngle),
    );
  }

  factory PostureNoteData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PostureNoteData(
      id: serializer.fromJson<int>(json['id']),
      statusIdx: $PostureNoteTable.$converterstatusIdx.fromJson(
        serializer.fromJson<int>(json['statusIdx']),
      ),
      duration: serializer.fromJson<int>(json['duration']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      averageAngle: serializer.fromJson<int>(json['averageAngle']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'statusIdx': serializer.toJson<int>(
        $PostureNoteTable.$converterstatusIdx.toJson(statusIdx),
      ),
      'duration': serializer.toJson<int>(duration),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'averageAngle': serializer.toJson<int>(averageAngle),
    };
  }

  PostureNoteData copyWith({
    int? id,
    PostureStatus? statusIdx,
    int? duration,
    DateTime? timestamp,
    int? averageAngle,
  }) => PostureNoteData(
    id: id ?? this.id,
    statusIdx: statusIdx ?? this.statusIdx,
    duration: duration ?? this.duration,
    timestamp: timestamp ?? this.timestamp,
    averageAngle: averageAngle ?? this.averageAngle,
  );
  PostureNoteData copyWithCompanion(PostureNoteCompanion data) {
    return PostureNoteData(
      id: data.id.present ? data.id.value : this.id,
      statusIdx: data.statusIdx.present ? data.statusIdx.value : this.statusIdx,
      duration: data.duration.present ? data.duration.value : this.duration,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      averageAngle: data.averageAngle.present
          ? data.averageAngle.value
          : this.averageAngle,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PostureNoteData(')
          ..write('id: $id, ')
          ..write('statusIdx: $statusIdx, ')
          ..write('duration: $duration, ')
          ..write('timestamp: $timestamp, ')
          ..write('averageAngle: $averageAngle')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, statusIdx, duration, timestamp, averageAngle);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PostureNoteData &&
          other.id == this.id &&
          other.statusIdx == this.statusIdx &&
          other.duration == this.duration &&
          other.timestamp == this.timestamp &&
          other.averageAngle == this.averageAngle);
}

class PostureNoteCompanion extends UpdateCompanion<PostureNoteData> {
  final Value<int> id;
  final Value<PostureStatus> statusIdx;
  final Value<int> duration;
  final Value<DateTime> timestamp;
  final Value<int> averageAngle;
  const PostureNoteCompanion({
    this.id = const Value.absent(),
    this.statusIdx = const Value.absent(),
    this.duration = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.averageAngle = const Value.absent(),
  });
  PostureNoteCompanion.insert({
    this.id = const Value.absent(),
    required PostureStatus statusIdx,
    required int duration,
    this.timestamp = const Value.absent(),
    required int averageAngle,
  }) : statusIdx = Value(statusIdx),
       duration = Value(duration),
       averageAngle = Value(averageAngle);
  static Insertable<PostureNoteData> custom({
    Expression<int>? id,
    Expression<int>? statusIdx,
    Expression<int>? duration,
    Expression<DateTime>? timestamp,
    Expression<int>? averageAngle,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (statusIdx != null) 'status_idx': statusIdx,
      if (duration != null) 'duration': duration,
      if (timestamp != null) 'timestamp': timestamp,
      if (averageAngle != null) 'average_angle': averageAngle,
    });
  }

  PostureNoteCompanion copyWith({
    Value<int>? id,
    Value<PostureStatus>? statusIdx,
    Value<int>? duration,
    Value<DateTime>? timestamp,
    Value<int>? averageAngle,
  }) {
    return PostureNoteCompanion(
      id: id ?? this.id,
      statusIdx: statusIdx ?? this.statusIdx,
      duration: duration ?? this.duration,
      timestamp: timestamp ?? this.timestamp,
      averageAngle: averageAngle ?? this.averageAngle,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (statusIdx.present) {
      map['status_idx'] = Variable<int>(
        $PostureNoteTable.$converterstatusIdx.toSql(statusIdx.value),
      );
    }
    if (duration.present) {
      map['duration'] = Variable<int>(duration.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (averageAngle.present) {
      map['average_angle'] = Variable<int>(averageAngle.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PostureNoteCompanion(')
          ..write('id: $id, ')
          ..write('statusIdx: $statusIdx, ')
          ..write('duration: $duration, ')
          ..write('timestamp: $timestamp, ')
          ..write('averageAngle: $averageAngle')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PostureNoteTable postureNote = $PostureNoteTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [postureNote];
}

typedef $$PostureNoteTableCreateCompanionBuilder =
    PostureNoteCompanion Function({
      Value<int> id,
      required PostureStatus statusIdx,
      required int duration,
      Value<DateTime> timestamp,
      required int averageAngle,
    });
typedef $$PostureNoteTableUpdateCompanionBuilder =
    PostureNoteCompanion Function({
      Value<int> id,
      Value<PostureStatus> statusIdx,
      Value<int> duration,
      Value<DateTime> timestamp,
      Value<int> averageAngle,
    });

class $$PostureNoteTableFilterComposer
    extends Composer<_$AppDatabase, $PostureNoteTable> {
  $$PostureNoteTableFilterComposer({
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

  ColumnWithTypeConverterFilters<PostureStatus, PostureStatus, int>
  get statusIdx => $composableBuilder(
    column: $table.statusIdx,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get averageAngle => $composableBuilder(
    column: $table.averageAngle,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PostureNoteTableOrderingComposer
    extends Composer<_$AppDatabase, $PostureNoteTable> {
  $$PostureNoteTableOrderingComposer({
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

  ColumnOrderings<int> get statusIdx => $composableBuilder(
    column: $table.statusIdx,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get averageAngle => $composableBuilder(
    column: $table.averageAngle,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PostureNoteTableAnnotationComposer
    extends Composer<_$AppDatabase, $PostureNoteTable> {
  $$PostureNoteTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PostureStatus, int> get statusIdx =>
      $composableBuilder(column: $table.statusIdx, builder: (column) => column);

  GeneratedColumn<int> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<int> get averageAngle => $composableBuilder(
    column: $table.averageAngle,
    builder: (column) => column,
  );
}

class $$PostureNoteTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PostureNoteTable,
          PostureNoteData,
          $$PostureNoteTableFilterComposer,
          $$PostureNoteTableOrderingComposer,
          $$PostureNoteTableAnnotationComposer,
          $$PostureNoteTableCreateCompanionBuilder,
          $$PostureNoteTableUpdateCompanionBuilder,
          (
            PostureNoteData,
            BaseReferences<_$AppDatabase, $PostureNoteTable, PostureNoteData>,
          ),
          PostureNoteData,
          PrefetchHooks Function()
        > {
  $$PostureNoteTableTableManager(_$AppDatabase db, $PostureNoteTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PostureNoteTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PostureNoteTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PostureNoteTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<PostureStatus> statusIdx = const Value.absent(),
                Value<int> duration = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<int> averageAngle = const Value.absent(),
              }) => PostureNoteCompanion(
                id: id,
                statusIdx: statusIdx,
                duration: duration,
                timestamp: timestamp,
                averageAngle: averageAngle,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required PostureStatus statusIdx,
                required int duration,
                Value<DateTime> timestamp = const Value.absent(),
                required int averageAngle,
              }) => PostureNoteCompanion.insert(
                id: id,
                statusIdx: statusIdx,
                duration: duration,
                timestamp: timestamp,
                averageAngle: averageAngle,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PostureNoteTable, PostureNoteData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PostureNoteTable,
                    PostureNoteData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PostureNoteTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PostureNoteTable,
      PostureNoteData,
      $$PostureNoteTableFilterComposer,
      $$PostureNoteTableOrderingComposer,
      $$PostureNoteTableAnnotationComposer,
      $$PostureNoteTableCreateCompanionBuilder,
      $$PostureNoteTableUpdateCompanionBuilder,
      (
        PostureNoteData,
        BaseReferences<_$AppDatabase, $PostureNoteTable, PostureNoteData>,
      ),
      PostureNoteData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PostureNoteTableTableManager get postureNote =>
      $$PostureNoteTableTableManager(_db, _db.postureNote);
}
