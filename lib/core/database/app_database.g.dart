// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ReceiptsTable extends Receipts with TableInfo<$ReceiptsTable, Receipt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReceiptsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _merchantNameMeta = const VerificationMeta(
    'merchantName',
  );
  @override
  late final GeneratedColumn<String> merchantName = GeneratedColumn<String>(
    'merchant_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Unknown'),
  );
  static const VerificationMeta _totalAmountMeta = const VerificationMeta(
    'totalAmount',
  );
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
    'total_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<DateTime> purchaseDate = GeneratedColumn<DateTime>(
    'purchase_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _warrantyDateMeta = const VerificationMeta(
    'warrantyDate',
  );
  @override
  late final GeneratedColumn<DateTime> warrantyDate = GeneratedColumn<DateTime>(
    'warranty_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    merchantName,
    totalAmount,
    purchaseDate,
    imagePath,
    warrantyDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'receipts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Receipt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('merchant_name')) {
      context.handle(
        _merchantNameMeta,
        merchantName.isAcceptableOrUnknown(
          data['merchant_name']!,
          _merchantNameMeta,
        ),
      );
    }
    if (data.containsKey('total_amount')) {
      context.handle(
        _totalAmountMeta,
        totalAmount.isAcceptableOrUnknown(
          data['total_amount']!,
          _totalAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseDateMeta);
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    } else if (isInserting) {
      context.missing(_imagePathMeta);
    }
    if (data.containsKey('warranty_date')) {
      context.handle(
        _warrantyDateMeta,
        warrantyDate.isAcceptableOrUnknown(
          data['warranty_date']!,
          _warrantyDateMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Receipt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Receipt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      merchantName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}merchant_name'],
      )!,
      totalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_amount'],
      )!,
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}purchase_date'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      )!,
      warrantyDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}warranty_date'],
      ),
    );
  }

  @override
  $ReceiptsTable createAlias(String alias) {
    return $ReceiptsTable(attachedDatabase, alias);
  }
}

class Receipt extends DataClass implements Insertable<Receipt> {
  final int id;
  final String merchantName;
  final double totalAmount;
  final DateTime purchaseDate;
  final String imagePath;
  final DateTime? warrantyDate;
  const Receipt({
    required this.id,
    required this.merchantName,
    required this.totalAmount,
    required this.purchaseDate,
    required this.imagePath,
    this.warrantyDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['merchant_name'] = Variable<String>(merchantName);
    map['total_amount'] = Variable<double>(totalAmount);
    map['purchase_date'] = Variable<DateTime>(purchaseDate);
    map['image_path'] = Variable<String>(imagePath);
    if (!nullToAbsent || warrantyDate != null) {
      map['warranty_date'] = Variable<DateTime>(warrantyDate);
    }
    return map;
  }

  ReceiptsCompanion toCompanion(bool nullToAbsent) {
    return ReceiptsCompanion(
      id: Value(id),
      merchantName: Value(merchantName),
      totalAmount: Value(totalAmount),
      purchaseDate: Value(purchaseDate),
      imagePath: Value(imagePath),
      warrantyDate: warrantyDate == null && nullToAbsent
          ? const Value.absent()
          : Value(warrantyDate),
    );
  }

  factory Receipt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Receipt(
      id: serializer.fromJson<int>(json['id']),
      merchantName: serializer.fromJson<String>(json['merchantName']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
      purchaseDate: serializer.fromJson<DateTime>(json['purchaseDate']),
      imagePath: serializer.fromJson<String>(json['imagePath']),
      warrantyDate: serializer.fromJson<DateTime?>(json['warrantyDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'merchantName': serializer.toJson<String>(merchantName),
      'totalAmount': serializer.toJson<double>(totalAmount),
      'purchaseDate': serializer.toJson<DateTime>(purchaseDate),
      'imagePath': serializer.toJson<String>(imagePath),
      'warrantyDate': serializer.toJson<DateTime?>(warrantyDate),
    };
  }

  Receipt copyWith({
    int? id,
    String? merchantName,
    double? totalAmount,
    DateTime? purchaseDate,
    String? imagePath,
    Value<DateTime?> warrantyDate = const Value.absent(),
  }) => Receipt(
    id: id ?? this.id,
    merchantName: merchantName ?? this.merchantName,
    totalAmount: totalAmount ?? this.totalAmount,
    purchaseDate: purchaseDate ?? this.purchaseDate,
    imagePath: imagePath ?? this.imagePath,
    warrantyDate: warrantyDate.present ? warrantyDate.value : this.warrantyDate,
  );
  Receipt copyWithCompanion(ReceiptsCompanion data) {
    return Receipt(
      id: data.id.present ? data.id.value : this.id,
      merchantName: data.merchantName.present
          ? data.merchantName.value
          : this.merchantName,
      totalAmount: data.totalAmount.present
          ? data.totalAmount.value
          : this.totalAmount,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      warrantyDate: data.warrantyDate.present
          ? data.warrantyDate.value
          : this.warrantyDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Receipt(')
          ..write('id: $id, ')
          ..write('merchantName: $merchantName, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('imagePath: $imagePath, ')
          ..write('warrantyDate: $warrantyDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    merchantName,
    totalAmount,
    purchaseDate,
    imagePath,
    warrantyDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Receipt &&
          other.id == this.id &&
          other.merchantName == this.merchantName &&
          other.totalAmount == this.totalAmount &&
          other.purchaseDate == this.purchaseDate &&
          other.imagePath == this.imagePath &&
          other.warrantyDate == this.warrantyDate);
}

class ReceiptsCompanion extends UpdateCompanion<Receipt> {
  final Value<int> id;
  final Value<String> merchantName;
  final Value<double> totalAmount;
  final Value<DateTime> purchaseDate;
  final Value<String> imagePath;
  final Value<DateTime?> warrantyDate;
  const ReceiptsCompanion({
    this.id = const Value.absent(),
    this.merchantName = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.warrantyDate = const Value.absent(),
  });
  ReceiptsCompanion.insert({
    this.id = const Value.absent(),
    this.merchantName = const Value.absent(),
    required double totalAmount,
    required DateTime purchaseDate,
    required String imagePath,
    this.warrantyDate = const Value.absent(),
  }) : totalAmount = Value(totalAmount),
       purchaseDate = Value(purchaseDate),
       imagePath = Value(imagePath);
  static Insertable<Receipt> custom({
    Expression<int>? id,
    Expression<String>? merchantName,
    Expression<double>? totalAmount,
    Expression<DateTime>? purchaseDate,
    Expression<String>? imagePath,
    Expression<DateTime>? warrantyDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (merchantName != null) 'merchant_name': merchantName,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (imagePath != null) 'image_path': imagePath,
      if (warrantyDate != null) 'warranty_date': warrantyDate,
    });
  }

  ReceiptsCompanion copyWith({
    Value<int>? id,
    Value<String>? merchantName,
    Value<double>? totalAmount,
    Value<DateTime>? purchaseDate,
    Value<String>? imagePath,
    Value<DateTime?>? warrantyDate,
  }) {
    return ReceiptsCompanion(
      id: id ?? this.id,
      merchantName: merchantName ?? this.merchantName,
      totalAmount: totalAmount ?? this.totalAmount,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      imagePath: imagePath ?? this.imagePath,
      warrantyDate: warrantyDate ?? this.warrantyDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (merchantName.present) {
      map['merchant_name'] = Variable<String>(merchantName.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (warrantyDate.present) {
      map['warranty_date'] = Variable<DateTime>(warrantyDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReceiptsCompanion(')
          ..write('id: $id, ')
          ..write('merchantName: $merchantName, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('imagePath: $imagePath, ')
          ..write('warrantyDate: $warrantyDate')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ReceiptsTable receipts = $ReceiptsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [receipts];
}

typedef $$ReceiptsTableCreateCompanionBuilder =
    ReceiptsCompanion Function({
      Value<int> id,
      Value<String> merchantName,
      required double totalAmount,
      required DateTime purchaseDate,
      required String imagePath,
      Value<DateTime?> warrantyDate,
    });
typedef $$ReceiptsTableUpdateCompanionBuilder =
    ReceiptsCompanion Function({
      Value<int> id,
      Value<String> merchantName,
      Value<double> totalAmount,
      Value<DateTime> purchaseDate,
      Value<String> imagePath,
      Value<DateTime?> warrantyDate,
    });

class $$ReceiptsTableFilterComposer
    extends Composer<_$AppDatabase, $ReceiptsTable> {
  $$ReceiptsTableFilterComposer({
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

  ColumnFilters<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get warrantyDate => $composableBuilder(
    column: $table.warrantyDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReceiptsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReceiptsTable> {
  $$ReceiptsTableOrderingComposer({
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

  ColumnOrderings<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get warrantyDate => $composableBuilder(
    column: $table.warrantyDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReceiptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReceiptsTable> {
  $$ReceiptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<DateTime> get warrantyDate => $composableBuilder(
    column: $table.warrantyDate,
    builder: (column) => column,
  );
}

class $$ReceiptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReceiptsTable,
          Receipt,
          $$ReceiptsTableFilterComposer,
          $$ReceiptsTableOrderingComposer,
          $$ReceiptsTableAnnotationComposer,
          $$ReceiptsTableCreateCompanionBuilder,
          $$ReceiptsTableUpdateCompanionBuilder,
          (Receipt, BaseReferences<_$AppDatabase, $ReceiptsTable, Receipt>),
          Receipt,
          PrefetchHooks Function()
        > {
  $$ReceiptsTableTableManager(_$AppDatabase db, $ReceiptsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReceiptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReceiptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReceiptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> merchantName = const Value.absent(),
                Value<double> totalAmount = const Value.absent(),
                Value<DateTime> purchaseDate = const Value.absent(),
                Value<String> imagePath = const Value.absent(),
                Value<DateTime?> warrantyDate = const Value.absent(),
              }) => ReceiptsCompanion(
                id: id,
                merchantName: merchantName,
                totalAmount: totalAmount,
                purchaseDate: purchaseDate,
                imagePath: imagePath,
                warrantyDate: warrantyDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> merchantName = const Value.absent(),
                required double totalAmount,
                required DateTime purchaseDate,
                required String imagePath,
                Value<DateTime?> warrantyDate = const Value.absent(),
              }) => ReceiptsCompanion.insert(
                id: id,
                merchantName: merchantName,
                totalAmount: totalAmount,
                purchaseDate: purchaseDate,
                imagePath: imagePath,
                warrantyDate: warrantyDate,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReceiptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReceiptsTable,
      Receipt,
      $$ReceiptsTableFilterComposer,
      $$ReceiptsTableOrderingComposer,
      $$ReceiptsTableAnnotationComposer,
      $$ReceiptsTableCreateCompanionBuilder,
      $$ReceiptsTableUpdateCompanionBuilder,
      (Receipt, BaseReferences<_$AppDatabase, $ReceiptsTable, Receipt>),
      Receipt,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ReceiptsTableTableManager get receipts =>
      $$ReceiptsTableTableManager(_db, _db.receipts);
}
