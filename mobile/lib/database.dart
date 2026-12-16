import 'package:drift/drift.dart';

class HarvestRecords extends Table {
  TextColumn get id => text()();
  TextColumn get farmerId => text().named('farmer_id')();
  TextColumn get cooperativeId => text().nullable().named('cooperative_id')();
  TextColumn get cropId => text().named('crop_id')();
  RealColumn get quantityKg => real().named('quantity_kg')();
  RealColumn get enteredQuantity => real().nullable().named('entered_quantity')();
  TextColumn get enteredUnit => text().nullable().named('entered_unit')();
  DateTimeColumn get harvestedAt => dateTime().named('harvested_at')();
  DateTimeColumn get availableFrom => dateTime().nullable().named('available_from')();
  TextColumn get condition => text()();
  TextColumn get remarks => text().nullable()();
  DateTimeColumn get clientCreatedAt => dateTime().named('client_created_at')();
  DateTimeColumn get clientUpdatedAt => dateTime().named('client_updated_at')();
  DateTimeColumn get serverReceivedAt => dateTime().named('server_received_at')();
  IntColumn get rowVersion => integer().named('row_version').withDefault(const Constant(1))();
  DateTimeColumn get deletedAt => dateTime().nullable().named('deleted_at')();
  TextColumn get syncStatus => text().named('sync_status')();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
