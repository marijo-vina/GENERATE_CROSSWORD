// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $PalabrasTable extends Palabras with TableInfo<$PalabrasTable, Palabra> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PalabrasTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _palabraMeta = const VerificationMeta(
    'palabra',
  );
  @override
  late final GeneratedColumn<String> palabra = GeneratedColumn<String>(
    'palabra',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, palabra];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'palabras';
  @override
  VerificationContext validateIntegrity(
    Insertable<Palabra> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('palabra')) {
      context.handle(
        _palabraMeta,
        palabra.isAcceptableOrUnknown(data['palabra']!, _palabraMeta),
      );
    } else if (isInserting) {
      context.missing(_palabraMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Palabra map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Palabra(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      palabra: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}palabra'],
      )!,
    );
  }

  @override
  $PalabrasTable createAlias(String alias) {
    return $PalabrasTable(attachedDatabase, alias);
  }
}

class Palabra extends DataClass implements Insertable<Palabra> {
  final int id;
  final String palabra;
  const Palabra({required this.id, required this.palabra});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['palabra'] = Variable<String>(palabra);
    return map;
  }

  PalabrasCompanion toCompanion(bool nullToAbsent) {
    return PalabrasCompanion(id: Value(id), palabra: Value(palabra));
  }

  factory Palabra.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Palabra(
      id: serializer.fromJson<int>(json['id']),
      palabra: serializer.fromJson<String>(json['palabra']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'palabra': serializer.toJson<String>(palabra),
    };
  }

  Palabra copyWith({int? id, String? palabra}) =>
      Palabra(id: id ?? this.id, palabra: palabra ?? this.palabra);
  Palabra copyWithCompanion(PalabrasCompanion data) {
    return Palabra(
      id: data.id.present ? data.id.value : this.id,
      palabra: data.palabra.present ? data.palabra.value : this.palabra,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Palabra(')
          ..write('id: $id, ')
          ..write('palabra: $palabra')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, palabra);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Palabra &&
          other.id == this.id &&
          other.palabra == this.palabra);
}

class PalabrasCompanion extends UpdateCompanion<Palabra> {
  final Value<int> id;
  final Value<String> palabra;
  const PalabrasCompanion({
    this.id = const Value.absent(),
    this.palabra = const Value.absent(),
  });
  PalabrasCompanion.insert({
    this.id = const Value.absent(),
    required String palabra,
  }) : palabra = Value(palabra);
  static Insertable<Palabra> custom({
    Expression<int>? id,
    Expression<String>? palabra,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (palabra != null) 'palabra': palabra,
    });
  }

  PalabrasCompanion copyWith({Value<int>? id, Value<String>? palabra}) {
    return PalabrasCompanion(
      id: id ?? this.id,
      palabra: palabra ?? this.palabra,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (palabra.present) {
      map['palabra'] = Variable<String>(palabra.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PalabrasCompanion(')
          ..write('id: $id, ')
          ..write('palabra: $palabra')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PalabrasTable palabras = $PalabrasTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [palabras];
}

typedef $$PalabrasTableCreateCompanionBuilder =
    PalabrasCompanion Function({Value<int> id, required String palabra});
typedef $$PalabrasTableUpdateCompanionBuilder =
    PalabrasCompanion Function({Value<int> id, Value<String> palabra});

class $$PalabrasTableFilterComposer
    extends Composer<_$AppDatabase, $PalabrasTable> {
  $$PalabrasTableFilterComposer({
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

  ColumnFilters<String> get palabra => $composableBuilder(
    column: $table.palabra,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PalabrasTableOrderingComposer
    extends Composer<_$AppDatabase, $PalabrasTable> {
  $$PalabrasTableOrderingComposer({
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

  ColumnOrderings<String> get palabra => $composableBuilder(
    column: $table.palabra,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PalabrasTableAnnotationComposer
    extends Composer<_$AppDatabase, $PalabrasTable> {
  $$PalabrasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get palabra =>
      $composableBuilder(column: $table.palabra, builder: (column) => column);
}

class $$PalabrasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PalabrasTable,
          Palabra,
          $$PalabrasTableFilterComposer,
          $$PalabrasTableOrderingComposer,
          $$PalabrasTableAnnotationComposer,
          $$PalabrasTableCreateCompanionBuilder,
          $$PalabrasTableUpdateCompanionBuilder,
          (Palabra, BaseReferences<_$AppDatabase, $PalabrasTable, Palabra>),
          Palabra,
          PrefetchHooks Function()
        > {
  $$PalabrasTableTableManager(_$AppDatabase db, $PalabrasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PalabrasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PalabrasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PalabrasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> palabra = const Value.absent(),
              }) => PalabrasCompanion(id: id, palabra: palabra),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String palabra,
              }) => PalabrasCompanion.insert(id: id, palabra: palabra),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PalabrasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PalabrasTable,
      Palabra,
      $$PalabrasTableFilterComposer,
      $$PalabrasTableOrderingComposer,
      $$PalabrasTableAnnotationComposer,
      $$PalabrasTableCreateCompanionBuilder,
      $$PalabrasTableUpdateCompanionBuilder,
      (Palabra, BaseReferences<_$AppDatabase, $PalabrasTable, Palabra>),
      Palabra,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PalabrasTableTableManager get palabras =>
      $$PalabrasTableTableManager(_db, _db.palabras);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appDatabase)
const appDatabaseProvider = AppDatabaseProvider._();

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  const AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'18ce5c8c4d8ddbfe5a7d819d8fb7d5aca76bf416';
