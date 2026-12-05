// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $NaturePhotosTable extends NaturePhotos
    with TableInfo<$NaturePhotosTable, NaturePhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NaturePhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _assetMeta = const VerificationMeta('asset');
  @override
  late final GeneratedColumn<String> asset = GeneratedColumn<String>(
    'asset',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shortDescriptionMeta = const VerificationMeta(
    'shortDescription',
  );
  @override
  late final GeneratedColumn<String> shortDescription = GeneratedColumn<String>(
    'short_description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullDescriptionMeta = const VerificationMeta(
    'fullDescription',
  );
  @override
  late final GeneratedColumn<String> fullDescription = GeneratedColumn<String>(
    'full_description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    position,
    id,
    asset,
    title,
    category,
    shortDescription,
    fullDescription,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nature_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<NaturePhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('asset')) {
      context.handle(
        _assetMeta,
        asset.isAcceptableOrUnknown(data['asset']!, _assetMeta),
      );
    } else if (isInserting) {
      context.missing(_assetMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('short_description')) {
      context.handle(
        _shortDescriptionMeta,
        shortDescription.isAcceptableOrUnknown(
          data['short_description']!,
          _shortDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shortDescriptionMeta);
    }
    if (data.containsKey('full_description')) {
      context.handle(
        _fullDescriptionMeta,
        fullDescription.isAcceptableOrUnknown(
          data['full_description']!,
          _fullDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fullDescriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {position};
  @override
  NaturePhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NaturePhotoRow(
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      asset: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      shortDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}short_description'],
      )!,
      fullDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_description'],
      )!,
    );
  }

  @override
  $NaturePhotosTable createAlias(String alias) {
    return $NaturePhotosTable(attachedDatabase, alias);
  }
}

class NaturePhotoRow extends DataClass implements Insertable<NaturePhotoRow> {
  final int position;
  final String id;
  final String asset;
  final String title;
  final String category;
  final String shortDescription;
  final String fullDescription;
  const NaturePhotoRow({
    required this.position,
    required this.id,
    required this.asset,
    required this.title,
    required this.category,
    required this.shortDescription,
    required this.fullDescription,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['position'] = Variable<int>(position);
    map['id'] = Variable<String>(id);
    map['asset'] = Variable<String>(asset);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['short_description'] = Variable<String>(shortDescription);
    map['full_description'] = Variable<String>(fullDescription);
    return map;
  }

  NaturePhotosCompanion toCompanion(bool nullToAbsent) {
    return NaturePhotosCompanion(
      position: Value(position),
      id: Value(id),
      asset: Value(asset),
      title: Value(title),
      category: Value(category),
      shortDescription: Value(shortDescription),
      fullDescription: Value(fullDescription),
    );
  }

  factory NaturePhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NaturePhotoRow(
      position: serializer.fromJson<int>(json['position']),
      id: serializer.fromJson<String>(json['id']),
      asset: serializer.fromJson<String>(json['asset']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      shortDescription: serializer.fromJson<String>(json['shortDescription']),
      fullDescription: serializer.fromJson<String>(json['fullDescription']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'position': serializer.toJson<int>(position),
      'id': serializer.toJson<String>(id),
      'asset': serializer.toJson<String>(asset),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'shortDescription': serializer.toJson<String>(shortDescription),
      'fullDescription': serializer.toJson<String>(fullDescription),
    };
  }

  NaturePhotoRow copyWith({
    int? position,
    String? id,
    String? asset,
    String? title,
    String? category,
    String? shortDescription,
    String? fullDescription,
  }) => NaturePhotoRow(
    position: position ?? this.position,
    id: id ?? this.id,
    asset: asset ?? this.asset,
    title: title ?? this.title,
    category: category ?? this.category,
    shortDescription: shortDescription ?? this.shortDescription,
    fullDescription: fullDescription ?? this.fullDescription,
  );
  NaturePhotoRow copyWithCompanion(NaturePhotosCompanion data) {
    return NaturePhotoRow(
      position: data.position.present ? data.position.value : this.position,
      id: data.id.present ? data.id.value : this.id,
      asset: data.asset.present ? data.asset.value : this.asset,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      shortDescription: data.shortDescription.present
          ? data.shortDescription.value
          : this.shortDescription,
      fullDescription: data.fullDescription.present
          ? data.fullDescription.value
          : this.fullDescription,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NaturePhotoRow(')
          ..write('position: $position, ')
          ..write('id: $id, ')
          ..write('asset: $asset, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('shortDescription: $shortDescription, ')
          ..write('fullDescription: $fullDescription')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    position,
    id,
    asset,
    title,
    category,
    shortDescription,
    fullDescription,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NaturePhotoRow &&
          other.position == this.position &&
          other.id == this.id &&
          other.asset == this.asset &&
          other.title == this.title &&
          other.category == this.category &&
          other.shortDescription == this.shortDescription &&
          other.fullDescription == this.fullDescription);
}

class NaturePhotosCompanion extends UpdateCompanion<NaturePhotoRow> {
  final Value<int> position;
  final Value<String> id;
  final Value<String> asset;
  final Value<String> title;
  final Value<String> category;
  final Value<String> shortDescription;
  final Value<String> fullDescription;
  const NaturePhotosCompanion({
    this.position = const Value.absent(),
    this.id = const Value.absent(),
    this.asset = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.shortDescription = const Value.absent(),
    this.fullDescription = const Value.absent(),
  });
  NaturePhotosCompanion.insert({
    this.position = const Value.absent(),
    required String id,
    required String asset,
    required String title,
    required String category,
    required String shortDescription,
    required String fullDescription,
  }) : id = Value(id),
       asset = Value(asset),
       title = Value(title),
       category = Value(category),
       shortDescription = Value(shortDescription),
       fullDescription = Value(fullDescription);
  static Insertable<NaturePhotoRow> custom({
    Expression<int>? position,
    Expression<String>? id,
    Expression<String>? asset,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? shortDescription,
    Expression<String>? fullDescription,
  }) {
    return RawValuesInsertable({
      if (position != null) 'position': position,
      if (id != null) 'id': id,
      if (asset != null) 'asset': asset,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (shortDescription != null) 'short_description': shortDescription,
      if (fullDescription != null) 'full_description': fullDescription,
    });
  }

  NaturePhotosCompanion copyWith({
    Value<int>? position,
    Value<String>? id,
    Value<String>? asset,
    Value<String>? title,
    Value<String>? category,
    Value<String>? shortDescription,
    Value<String>? fullDescription,
  }) {
    return NaturePhotosCompanion(
      position: position ?? this.position,
      id: id ?? this.id,
      asset: asset ?? this.asset,
      title: title ?? this.title,
      category: category ?? this.category,
      shortDescription: shortDescription ?? this.shortDescription,
      fullDescription: fullDescription ?? this.fullDescription,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (asset.present) {
      map['asset'] = Variable<String>(asset.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (shortDescription.present) {
      map['short_description'] = Variable<String>(shortDescription.value);
    }
    if (fullDescription.present) {
      map['full_description'] = Variable<String>(fullDescription.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NaturePhotosCompanion(')
          ..write('position: $position, ')
          ..write('id: $id, ')
          ..write('asset: $asset, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('shortDescription: $shortDescription, ')
          ..write('fullDescription: $fullDescription')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $NaturePhotosTable naturePhotos = $NaturePhotosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [naturePhotos];
}

typedef $$NaturePhotosTableCreateCompanionBuilder =
    NaturePhotosCompanion Function({
      Value<int> position,
      required String id,
      required String asset,
      required String title,
      required String category,
      required String shortDescription,
      required String fullDescription,
    });
typedef $$NaturePhotosTableUpdateCompanionBuilder =
    NaturePhotosCompanion Function({
      Value<int> position,
      Value<String> id,
      Value<String> asset,
      Value<String> title,
      Value<String> category,
      Value<String> shortDescription,
      Value<String> fullDescription,
    });

class $$NaturePhotosTableFilterComposer
    extends Composer<_$AppDatabase, $NaturePhotosTable> {
  $$NaturePhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get asset => $composableBuilder(
    column: $table.asset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shortDescription => $composableBuilder(
    column: $table.shortDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NaturePhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $NaturePhotosTable> {
  $$NaturePhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get asset => $composableBuilder(
    column: $table.asset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shortDescription => $composableBuilder(
    column: $table.shortDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NaturePhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $NaturePhotosTable> {
  $$NaturePhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get asset =>
      $composableBuilder(column: $table.asset, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get shortDescription => $composableBuilder(
    column: $table.shortDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => column,
  );
}

class $$NaturePhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NaturePhotosTable,
          NaturePhotoRow,
          $$NaturePhotosTableFilterComposer,
          $$NaturePhotosTableOrderingComposer,
          $$NaturePhotosTableAnnotationComposer,
          $$NaturePhotosTableCreateCompanionBuilder,
          $$NaturePhotosTableUpdateCompanionBuilder,
          (
            NaturePhotoRow,
            BaseReferences<_$AppDatabase, $NaturePhotosTable, NaturePhotoRow>,
          ),
          NaturePhotoRow,
          PrefetchHooks Function()
        > {
  $$NaturePhotosTableTableManager(_$AppDatabase db, $NaturePhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NaturePhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NaturePhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NaturePhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> position = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> asset = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> shortDescription = const Value.absent(),
                Value<String> fullDescription = const Value.absent(),
              }) => NaturePhotosCompanion(
                position: position,
                id: id,
                asset: asset,
                title: title,
                category: category,
                shortDescription: shortDescription,
                fullDescription: fullDescription,
              ),
          createCompanionCallback:
              ({
                Value<int> position = const Value.absent(),
                required String id,
                required String asset,
                required String title,
                required String category,
                required String shortDescription,
                required String fullDescription,
              }) => NaturePhotosCompanion.insert(
                position: position,
                id: id,
                asset: asset,
                title: title,
                category: category,
                shortDescription: shortDescription,
                fullDescription: fullDescription,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NaturePhotosTable, NaturePhotoRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $NaturePhotosTable,
                    NaturePhotoRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NaturePhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NaturePhotosTable,
      NaturePhotoRow,
      $$NaturePhotosTableFilterComposer,
      $$NaturePhotosTableOrderingComposer,
      $$NaturePhotosTableAnnotationComposer,
      $$NaturePhotosTableCreateCompanionBuilder,
      $$NaturePhotosTableUpdateCompanionBuilder,
      (
        NaturePhotoRow,
        BaseReferences<_$AppDatabase, $NaturePhotosTable, NaturePhotoRow>,
      ),
      NaturePhotoRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$NaturePhotosTableTableManager get naturePhotos =>
      $$NaturePhotosTableTableManager(_db, _db.naturePhotos);
}
