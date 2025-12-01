import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

class Receipts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get merchantName =>
      text().withDefault(const Constant('Unknown'))();
  RealColumn get totalAmount => real()();
  DateTimeColumn get purchaseDate => dateTime()();
  TextColumn get imagePath => text()();
  DateTimeColumn get warrantyDate => dateTime().nullable()();
}

@DriftDatabase(tables: [Receipts])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<int> insertReceipt(ReceiptsCompanion entry) {
    return into(receipts).insert(entry);
  }

  Future<List<Receipt>> getAllReceipts() {
    return select(receipts).get();
  }

  Future<int> deleteReceipt(int id) {
    return (delete(receipts)..where((tbl) => tbl.id.equals(id))).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'receipts.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
