import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugmani_mobile/database.dart';
import 'package:tugmani_mobile/sync_hardening.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

void main() {
  group('sync hardening', () {
    test('classifies Dio status table', () {
      for (final status in [408, 429, 500, 502, 503]) {
        expect(
          classifySyncError(
            dioException: DioException(
              requestOptions: RequestOptions(path: '/sync'),
              response: Response(
                requestOptions: RequestOptions(path: '/sync'),
                statusCode: status,
              ),
            ),
          ),
          SyncErrorKind.retryable,
        );
      }
      for (final status in [400, 403, 404, 422]) {
        expect(
          classifySyncError(
            dioException: DioException(
              requestOptions: RequestOptions(path: '/sync'),
              response: Response(
                requestOptions: RequestOptions(path: '/sync'),
                statusCode: status,
              ),
            ),
          ),
          SyncErrorKind.permanent,
        );
      }
      expect(
        classifySyncError(statusCode: 401),
        SyncErrorKind.auth,
      );
    });

    test('backoff schedule is capped and jitter bounded', () {
      const random = 0.5;
      final durations = [
        for (var attempt = 1; attempt <= 10; attempt++)
          syncBackoff(attempt: attempt, random: () => random),
      ];
      expect(durations.first.inSeconds, 30);
      expect(durations[1].inSeconds, 120);
      expect(durations[2].inSeconds, 600);
      expect(durations[3].inSeconds, 3600);
      expect(durations[9].inSeconds, lessThanOrEqualTo(3600));
    });

    test('Retry-After overrides backoff', () {
      final result = syncBackoff(
        attempt: 1,
        random: () => 0.5,
        retryAfter: const Duration(seconds: 90),
      );
      expect(result, const Duration(seconds: 90));
    });

    test('outbox stops after attempt 8', () {
      final now = DateTime.utc(2026, 12, 17);
      expect(
        shouldSelectOutbox(
          status: 'FAILED',
          attemptCount: 7,
          nextRetryAt: now,
          now: now,
        ),
        isTrue,
      );
      expect(
        shouldSelectOutbox(
          status: 'FAILED',
          attemptCount: 8,
          nextRetryAt: null,
          now: now,
        ),
        isFalse,
      );
    });

    test('pull merge table covers every local state', () {
      final server = {'rowVersion': 2, 'deletedAt': null};
      expect(
        mergeDecision(local: null, server: server)['action'],
        'insert',
      );
      expect(
        mergeDecision(
          local: {'syncStatus': 'SYNCED', 'baseVersion': 1},
          server: server,
        )['action'],
        'overwrite',
      );
      expect(
        mergeDecision(
          local: {'syncStatus': 'PENDING', 'baseVersion': 2},
          server: server,
        )['action'],
        'keepLocal',
      );
      expect(
        mergeDecision(
          local: {'syncStatus': 'FAILED', 'baseVersion': 1},
          server: server,
        )['action'],
        'conflict',
      );
      expect(
        mergeDecision(
          local: {'syncStatus': 'CONFLICT', 'baseVersion': 1},
          server: server,
        )['action'],
        'snapshot',
      );
      expect(
        mergeDecision(
          local: {'syncStatus': 'PENDING', 'baseVersion': 1},
          server: {'rowVersion': 2, 'deletedAt': '2026-12-17T00:00:00Z'},
        )['action'],
        'conflict',
      );
    });

    test('offline create edit delete and stale sync recovery', () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      await database.resetStaleSynchronizing();

      final now = DateTime.utc(2026, 12, 17);
      final id = const Uuid().v4();
      await database.into(database.harvestRecords).insert(
            HarvestRecordsCompanion.insert(
              id: id,
              farmerId: 'farmer',
              cooperativeId: const Value(null),
              cropId: 'crop',
              quantityKg: 10,
              harvestedAt: now,
              availableFrom: const Value(null),
              condition: 'GOOD',
              remarks: const Value(null),
              clientCreatedAt: now,
              clientUpdatedAt: now,
              serverReceivedAt: now,
              rowVersion: const Value(0),
              deletedAt: const Value(null),
              createdBy: const Value(null),
              updatedAt: now,
              syncStatus: const Value('PENDING'),
              baseVersion: const Value(0),
              isDeleted: const Value(false),
            ),
          );
      await (database.update(database.harvestRecords)
            ..where((row) => row.id.equals(id)))
          .write(HarvestRecordsCompanion(
        quantityKg: const Value(12),
        syncStatus: const Value('SYNCHRONIZING'),
      ));
      await database.resetStaleSynchronizing();
      var record = await (database.select(database.harvestRecords)
            ..where((row) => row.id.equals(id)))
          .getSingle();
      expect(record.syncStatus, 'PENDING');
      expect(record.quantityKg, 12);

      await (database.update(database.harvestRecords)
            ..where((row) => row.id.equals(id)))
          .write(HarvestRecordsCompanion(
        isDeleted: const Value(true),
        deletedAt: Value(now),
      ));
      record = await (database.select(database.harvestRecords)
            ..where((row) => row.id.equals(id)))
          .getSingle();
      expect(record.isDeleted, isTrue);
      expect(record.deletedAt?.toUtc(), now.toUtc());
    });

    test('manual retry resets FAILED state', () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final now = DateTime.utc(2026, 12, 17);
      await database.into(database.harvestRecords).insert(
            HarvestRecordsCompanion.insert(
              id: 'record',
              farmerId: 'farmer',
              cooperativeId: const Value(null),
              cropId: 'crop',
              quantityKg: 10,
              harvestedAt: now,
              availableFrom: const Value(null),
              condition: 'GOOD',
              remarks: const Value(null),
              clientCreatedAt: now,
              clientUpdatedAt: now,
              serverReceivedAt: now,
              deletedAt: const Value(null),
              createdBy: const Value(null),
              updatedAt: now,
              syncStatus: const Value('FAILED'),
              attemptCount: const Value(7),
              nextRetryAt: Value(now.add(const Duration(hours: 1))),
              lastError: const Value('Temporary problem'),
            ),
          );
      await database.manualRetryAll();
      final record = await database
          .select(database.harvestRecords)
          .getSingle();
      expect(record.syncStatus, 'PENDING');
      expect(record.attemptCount, 0);
      expect(record.nextRetryAt, null);
      expect(record.lastError, null);
    });

    test('v1 persisted database migrates to the current schema and keeps data', () async {
      final directory = await Directory.systemTemp.createTemp(
        'tugmani_migration_test',
      );
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}/tugmani.sqlite');

      final v1 = sqlite.sqlite3.open(file.path);
      v1.execute('PRAGMA user_version = 1');
      v1.execute(
        'CREATE TABLE harvest_records ('
        'id TEXT PRIMARY KEY, farmer_id TEXT NOT NULL, cooperative_id TEXT, '
        'crop_id TEXT NOT NULL, quantity_kg REAL NOT NULL, entered_quantity REAL, '
        'entered_unit TEXT, harvested_at INTEGER NOT NULL, available_from INTEGER, '
        'condition TEXT NOT NULL, remarks TEXT, client_created_at INTEGER NOT NULL, '
        'client_updated_at INTEGER NOT NOT NULL, server_received_at INTEGER NOT NULL, '
        'row_version INTEGER NOT NULL DEFAULT 1, deleted_at INTEGER, created_by TEXT, '
        'updated_at INTEGER NOT NULL, sync_status TEXT NOT NULL DEFAULT \'pending\')'
            .replaceAll('NOT NOT', 'NOT'),
      );
      v1.execute(
        "INSERT INTO harvest_records "
        "(id, farmer_id, crop_id, quantity_kg, harvested_at, condition, "
        "client_created_at, client_updated_at, server_received_at, updated_at) "
        "VALUES ('one', 'farmer', 'crop', 5.0, 1, 'GOOD', 1, 1, 1, 1)",
      );
      v1.close();

      final database = AppDatabase(NativeDatabase(file));
      addTearDown(database.close);
      final row = await database
          .select(database.harvestRecords)
          .getSingle();
      final version = await database
          .customSelect('PRAGMA user_version')
          .getSingle();
      expect(row.id, 'one');
      expect(row.quantityKg, 5);
      expect(row.baseVersion, 0);
      expect(version.data['user_version'], 3);
    });
  });
}
