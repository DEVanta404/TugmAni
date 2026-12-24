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
  IntColumn get baseVersion =>
      integer().named('base_version').withDefault(const Constant(0))();
  IntColumn get attemptCount =>
      integer().named('attempt_count').withDefault(const Constant(0))();
  DateTimeColumn get nextRetryAt =>
      dateTime().nullable().named('next_retry_at')();
  TextColumn get lastError => text().nullable().named('last_error')();
  BoolColumn get isDeleted =>
      boolean().named('is_deleted').withDefault(const Constant(false))();
  TextColumn get conflictServerJson =>
      text().nullable().named('conflict_server_json')();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Crops extends Table {
  TextColumn get id => text()();
  TextColumn get nameEn => text().named('name_en')();
  TextColumn get nameFil => text().nullable().named('name_fil')();
  TextColumn get category => text()();
  BoolColumn get isActive =>
      boolean().named('is_active').withDefault(const Constant(true))();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CropUnitConversions extends Table {
  TextColumn get id => text()();
  TextColumn get cropId => text().named('crop_id')();
  TextColumn get unitName => text().named('unit_name')();
  RealColumn get kgPerUnit => real().named('kg_per_unit')();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class SyncMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

class SyncLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get startedAt => dateTime().named('started_at')();
  IntColumn get itemsSent => integer().named('items_sent')();
  IntColumn get applied => integer()();
  IntColumn get duplicate => integer()();
  IntColumn get conflict => integer()();
  IntColumn get rejected => integer()();
  IntColumn get failed => integer()();
  IntColumn get durationMs => integer().named('duration_ms')();
}

class ProfileCache extends Table {
  TextColumn get userId => text().named('user_id')();
  TextColumn get fullName => text().named('full_name')();
  TextColumn get role => text()();
  TextColumn get verificationStatus => text().named('verification_status')();
  DateTimeColumn get cachedAt => dateTime().named('cached_at')();

  @override
  Set<Column<Object>> get primaryKey => {userId};
}

class MembershipCache extends Table {
  TextColumn get cooperativeId => text().named('cooperative_id')();
  TextColumn get cooperativeName => text().named('cooperative_name')();
  TextColumn get membershipRole => text().named('membership_role')();
  TextColumn get status => text()();
  DateTimeColumn get cachedAt => dateTime().named('cached_at')();

  @override
  Set<Column<Object>> get primaryKey => {cooperativeId};
}

@DriftDatabase(
  tables: [
    HarvestRecords,
    Crops,
    CropUnitConversions,
    SyncMeta,
    SyncLogs,
    ProfileCache,
    MembershipCache,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      if (from == 1) {
        await migrator.createTable(crops);
        await migrator.createTable(cropUnitConversions);
        await migrator.createTable(syncMeta);
        await migrator.createTable(syncLogs);
        await migrator.addColumn(harvestRecords, harvestRecords.baseVersion);
        await migrator.addColumn(harvestRecords, harvestRecords.attemptCount);
        await migrator.addColumn(harvestRecords, harvestRecords.nextRetryAt);
        await migrator.addColumn(harvestRecords, harvestRecords.lastError);
        await migrator.addColumn(harvestRecords, harvestRecords.isDeleted);
        await migrator.addColumn(
          harvestRecords,
          harvestRecords.conflictServerJson,
        );
      }
      if (from < 3) {
        await migrator.createTable(profileCache);
        await migrator.createTable(membershipCache);
      }
    },
  );

  Future<void> cacheProfile({
    required String userId,
    required String fullName,
    required String role,
    required String verificationStatus,
    required DateTime cachedAt,
  }) async {
    await into(profileCache).insertOnConflictUpdate(
      ProfileCacheCompanion.insert(
        userId: userId,
        fullName: fullName,
        role: role,
        verificationStatus: verificationStatus,
        cachedAt: cachedAt,
      ),
    );
  }

  Future<void> cacheMemberships(
    List<Map<String, dynamic>> memberships, {
    required DateTime cachedAt,
  }) async {
    await transaction(() => _replaceMembershipCache(memberships, cachedAt));
  }

  Future<void> cacheProfileAndMemberships({
    required String userId,
    required String fullName,
    required String role,
    required String verificationStatus,
    required List<Map<String, dynamic>> memberships,
    required DateTime cachedAt,
  }) async {
    await transaction(() async {
      await into(profileCache).insertOnConflictUpdate(
        ProfileCacheCompanion.insert(
          userId: userId,
          fullName: fullName,
          role: role,
          verificationStatus: verificationStatus,
          cachedAt: cachedAt,
        ),
      );
      await _replaceMembershipCache(memberships, cachedAt);
    });
  }

  Future<void> _replaceMembershipCache(
    List<Map<String, dynamic>> memberships,
    DateTime cachedAt,
  ) async {
    await delete(membershipCache).go();
    for (final membership in memberships) {
      final cooperative = membership['cooperative'] as Map<String, dynamic>;
      await into(membershipCache).insert(
        MembershipCacheCompanion.insert(
          cooperativeId: membership['cooperativeId'] as String,
          cooperativeName: cooperative['name'] as String,
          membershipRole: membership['membershipRole'] as String,
          status: membership['status'] as String,
          cachedAt: cachedAt,
        ),
      );
    }
  }

  Future<void> clearProfileAndMembershipCache() async {
    await transaction(() async {
      await delete(profileCache).go();
      await delete(membershipCache).go();
    });
  }

  Future<void> resetStaleSynchronizing() async {
    await (update(harvestRecords)
          ..where((row) => row.syncStatus.equals('SYNCHRONIZING')))
        .write(const HarvestRecordsCompanion(syncStatus: Value('PENDING')));
  }

  Future<void> manualRetryAll() async {
    await (update(
      harvestRecords,
    )..where((row) => row.syncStatus.equals('FAILED'))).write(
      const HarvestRecordsCompanion(
        syncStatus: Value('PENDING'),
        attemptCount: Value(0),
        nextRetryAt: Value(null),
        lastError: Value(null),
      ),
    );
  }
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
