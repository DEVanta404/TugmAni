import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class HarvestRecords extends Table {
  TextColumn get id => text()();
  TextColumn get farmerId => text().named('farmer_id')();
  TextColumn get cooperativeId => text().nullable().named('cooperative_id')();
  TextColumn get cropId => text().named('crop_id')();
  RealColumn get quantityKg => real().named('quantity_kg')();
  RealColumn get enteredQuantity =>
      real().nullable().named('entered_quantity')();
  TextColumn get enteredUnit => text().nullable().named('entered_unit')();
  DateTimeColumn get harvestedAt => dateTime().named('harvested_at')();
  DateTimeColumn get availableFrom =>
      dateTime().nullable().named('available_from')();
  TextColumn get condition => text()();
  TextColumn get remarks => text().nullable()();
  DateTimeColumn get clientCreatedAt => dateTime().named('client_created_at')();
  DateTimeColumn get clientUpdatedAt => dateTime().named('client_updated_at')();
  DateTimeColumn get serverReceivedAt =>
      dateTime().named('server_received_at')();
  IntColumn get rowVersion =>
      integer().named('row_version').withDefault(const Constant(1))();
  DateTimeColumn get deletedAt => dateTime().nullable().named('deleted_at')();
  TextColumn get createdBy => text().nullable().named('created_by')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();
  TextColumn get syncStatus =>
      text().named('sync_status').withDefault(const Constant('pending'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [HarvestRecords])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(
      '${directory.path}${Platform.pathSeparator}tugmani.sqlite',
    );
    return NativeDatabase.createInBackground(file);
  });
}
