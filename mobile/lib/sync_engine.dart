import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'auth_service.dart' show parseDecimal;
import 'database.dart';
import 'sync_hardening.dart';

class SyncEngine {
  SyncEngine({
    required this.database,
    required this.baseUrl,
    required this.accessToken,
    this.clock,
    this.random,
  });

  final AppDatabase database;
  final String baseUrl;
  final String accessToken;
  final SyncClock? clock;
  final SyncRandom? random;
  bool _running = false;

  Future<Map<String, dynamic>> run({int limit = 50}) async {
    if (_running) return {'ok': false, 'reason': 'single-flight'};
    _running = true;
    final nowForRun = clock?.call() ?? DateTime.now();
    final started = nowForRun;
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      headers: {'Authorization': 'Bearer $accessToken'},
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
    ));
    var refreshAttempted = false;
    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) async {
          if (error.response?.statusCode != 401 || refreshAttempted) {
            handler.next(error);
            return;
          }
          refreshAttempted = true;
          try {
            final response =
                await Supabase.instance.client.auth.refreshSession();
            final session = response.session;
            if (session == null) {
              handler.next(error);
              return;
            }
            error.requestOptions.headers['Authorization'] =
                'Bearer ${session.accessToken}';
            try {
              final retried = await dio.fetch(error.requestOptions);
              handler.resolve(retried);
              return;
            } on DioException catch (retryError) {
              handler.next(retryError);
              return;
            }
          } on Exception {
            handler.next(error);
          }
        },
      ),
    );
    var itemsSent = 0;
    var applied = 0;
    var duplicate = 0;
    var conflict = 0;
    var rejected = 0;
    var failed = 0;

    try {
      await dio.get('/health');
      await database.resetStaleSynchronizing();

      final candidates = await (database.select(database.harvestRecords)
            ..where((row) => row.syncStatus.isIn(['PENDING', 'FAILED']))
            ..orderBy([(row) => OrderingTerm(expression: row.clientUpdatedAt)])
            )
          .get();
      final now = clock?.call() ?? DateTime.now();
      final outbox = candidates
          .where((record) => shouldSelectOutbox(
                status: record.syncStatus,
                attemptCount: record.attemptCount,
                nextRetryAt: record.nextRetryAt,
                now: now,
              ))
          .take(limit)
          .toList();

      itemsSent = outbox.length;
      if (outbox.isNotEmpty) {
        for (final record in outbox) {
          await (database.update(database.harvestRecords)
                ..where((row) => row.id.equals(record.id)))
              .write(const HarvestRecordsCompanion(syncStatus: Value('SYNCHRONIZING')));
        }

        final changes = outbox.map((record) => record.isDeleted
            ? {
                'id': record.id,
                'op': 'delete',
                'baseVersion': record.baseVersion,
              }
            : {
                'id': record.id,
                'op': 'upsert',
                'baseVersion': record.baseVersion,
                'data': {
                  'cropId': record.cropId,
                  'enteredQuantity': record.enteredQuantity,
                  'enteredUnit': record.enteredUnit,
                  'quantityKg': record.quantityKg,
                  'harvestedAt': record.harvestedAt.toUtc().toIso8601String(),
                  'availableFrom':
                      record.availableFrom?.toUtc().toIso8601String(),
                  'condition': record.condition,
                  'remarks': record.remarks,
                  'clientCreatedAt':
                      record.clientCreatedAt.toUtc().toIso8601String(),
                  'clientUpdatedAt':
                      record.clientUpdatedAt.toUtc().toIso8601String(),
                },
              }).toList();

        final response = await dio.post('/api/v1/harvests/sync', data: {
          'deviceId': await _deviceId(),
          'changes': changes,
        });
        final results = (response.data['data'] as List).cast<Map>();
        await database.transaction(() async {
          for (final item in results) {
            final id = item['id'] as String;
            final status = item['status'] as String;
            final rowVersion = item['rowVersion'] as int;
            if (status == 'applied') {
              applied++;
              await (database.update(database.harvestRecords)
                    ..where((row) => row.id.equals(id)))
                  .write(HarvestRecordsCompanion(
                syncStatus: const Value('SYNCED'),
                baseVersion: Value(rowVersion),
                attemptCount: const Value(0),
                nextRetryAt: const Value(null),
                lastError: const Value(null),
                isDeleted: const Value(false),
              ));
            } else if (status == 'duplicate') {
              duplicate++;
              await (database.update(database.harvestRecords)
                    ..where((row) => row.id.equals(id)))
                  .write(HarvestRecordsCompanion(
                syncStatus: const Value('SYNCED'),
                baseVersion: Value(rowVersion),
                attemptCount: const Value(0),
                lastError: const Value(null),
              ));
            } else if (status == 'conflict') {
              conflict++;
              await (database.update(database.harvestRecords)
                    ..where((row) => row.id.equals(id)))
                  .write(HarvestRecordsCompanion(
                syncStatus: const Value('CONFLICT'),
                conflictServerJson:
                    Value(jsonEncode(item['serverRecord'] ?? {})),
              ));
            } else {
              rejected++;
              final error = item['error'];
              final errorMap = error is Map
                  ? error
                      .map((key, value) =>
                          MapEntry('$key', value))
                      .cast<String, dynamic>()
                  : null;
              final code = errorMap?['code'] as String?;
              final kind = code == 'UNAUTHENTICATED'
                  ? SyncErrorKind.auth
                  : classifySyncError(
                      serverError: errorMap,
                    );
              if (kind == SyncErrorKind.retryable) {
                final local = await (database.select(database.harvestRecords)
                      ..where((row) => row.id.equals(id)))
                    .getSingle();
                final attempt = local.attemptCount + 1;
                if (attempt >= 8) {
                  await (database.update(database.harvestRecords)
                        ..where((row) => row.id.equals(id)))
                      .write(HarvestRecordsCompanion(
                    syncStatus: const Value('FAILED'),
                    attemptCount: Value(attempt),
                    lastError: const Value(
                      'Sync could not finish after multiple retries.',
                    ),
                  ));
                } else {
                  await (database.update(database.harvestRecords)
                        ..where((row) => row.id.equals(id)))
                      .write(HarvestRecordsCompanion(
                    syncStatus: const Value('FAILED'),
                    attemptCount: Value(attempt),
                    nextRetryAt: Value(
                      (clock?.call() ?? DateTime.now())
                          .toUtc()
                          .add(syncBackoff(
                            attempt: attempt,
                            random: random ?? (() => 0.5),
                          )),
                    ),
                    lastError: Value(errorMap?['message'] as String? ??
                        'Temporary sync problem.'),
                  ));
                }
              } else {
                await (database.update(database.harvestRecords)
                      ..where((row) => row.id.equals(id)))
                    .write(HarvestRecordsCompanion(
                  syncStatus: const Value('FAILED'),
                  nextRetryAt: const Value(null),
                  lastError: Value(errorMap?['message'] as String? ??
                      (kind == SyncErrorKind.auth
                          ? 'Connect to refresh your session.'
                          : 'Sync was rejected.')),
                ));
              }
            }
          }
        });
      }

      String? cursor =
          (await (database.select(database.syncMeta)
                ..where((row) => row.key.equals('last_pull_cursor')))
              .getSingleOrNull())
              ?.value;
      var hasMore = true;
      while (hasMore) {
        final response = await dio.get(
          '/api/v1/harvests/changes',
          queryParameters: {
            'limit': 100,
            'cursor': ?cursor,
          },
        );
        final records = (response.data['data'] as List).cast<Map>();
        await database.transaction(() async {
          for (final rawServer in records) {
            final server = rawServer
                .map((key, value) => MapEntry('$key', value))
                .cast<String, dynamic>();
            final id = server['id'] as String;
            final local = await (database.select(database.harvestRecords)
                  ..where((row) => row.id.equals(id)))
                .getSingleOrNull();
            final decision = mergeDecision(
              local: local == null
                  ? null
                  : {
                      'syncStatus': local.syncStatus,
                      'baseVersion': local.baseVersion,
                    },
              server: server,
            );
            final deletedAt = server['deletedAt'] == null
                ? null
                : DateTime.parse(server['deletedAt'] as String);
            if (decision['action'] == 'keepLocal') continue;
            if (decision['action'] == 'conflict' ||
                decision['action'] == 'snapshot') {
              await (database.update(database.harvestRecords)
                    ..where((row) => row.id.equals(id)))
                  .write(HarvestRecordsCompanion(
                syncStatus: const Value('CONFLICT'),
                conflictServerJson: Value(jsonEncode(server)),
              ));
              continue;
            }
            if (deletedAt != null && decision['action'] == 'tombstone') {
              await (database.update(database.harvestRecords)
                    ..where((row) => row.id.equals(id)))
                  .write(HarvestRecordsCompanion(
                syncStatus: const Value('SYNCED'),
                baseVersion: Value(server['rowVersion'] as int),
                deletedAt: Value(deletedAt),
                isDeleted: const Value(true),
              ));
              continue;
            }
            await database.into(database.harvestRecords).insertOnConflictUpdate(
                  HarvestRecordsCompanion.insert(
                    id: id,
                    farmerId: server['farmerId'] as String,
                    cooperativeId: Value(server['cooperativeId'] as String?),
                    cropId: server['cropId'] as String,
                    quantityKg: parseDecimal(server['quantityKg']),
                    enteredQuantity: Value(
                      server['enteredQuantity'] == null
                          ? null
                          : parseDecimal(server['enteredQuantity']),
                    ),
                    enteredUnit: Value(server['enteredUnit'] as String?),
                    harvestedAt:
                        DateTime.parse(server['harvestedAt'] as String),
                    availableFrom: Value(
                      server['availableFrom'] == null
                          ? null
                          : DateTime.parse(server['availableFrom'] as String),
                    ),
                    condition: server['condition'] as String,
                    remarks: Value(server['remarks'] as String?),
                    clientCreatedAt:
                        DateTime.parse(server['clientCreatedAt'] as String),
                    clientUpdatedAt:
                        DateTime.parse(server['clientUpdatedAt'] as String),
                    serverReceivedAt:
                        DateTime.parse(server['serverReceivedAt'] as String),
                    rowVersion: Value(server['rowVersion'] as int),
                    deletedAt: Value(deletedAt),
                    createdBy: Value(server['createdBy'] as String?),
                    updatedAt: DateTime.parse(server['updatedAt'] as String),
                    syncStatus: const Value('SYNCED'),
                    baseVersion: Value(server['rowVersion'] as int),
                    isDeleted: Value(deletedAt != null),
                  ),
                );
          }
        });
        cursor = response.data['nextCursor'] as String?;
        hasMore = response.data['hasMore'] == true;
        if (cursor != null) {
          await database.into(database.syncMeta).insertOnConflictUpdate(
                SyncMetaCompanion.insert(
                  key: 'last_pull_cursor',
                  value: Value(cursor),
                ),
              );
        }
      }

      final cropsUpdatedAt = await (database.select(database.syncMeta)
            ..where((row) => row.key.equals('crops_updated_at')))
          .getSingleOrNull();
      final cropsResponse = await dio.get(
        '/api/v1/crops',
        queryParameters: {
          if (cropsUpdatedAt?.value != null)
            'updatedSince': cropsUpdatedAt!.value,
        },
      );
      await database.transaction(() async {
        for (final crop in (cropsResponse.data['data'] as List).cast<Map>() ) {
          final id = crop['id'] as String;
          await database.into(database.crops).insertOnConflictUpdate(
                CropsCompanion.insert(
                  id: id,
                  nameEn: crop['nameEn'] as String,
                  nameFil: Value(crop['nameFil'] as String?),
                  category: crop['category'] as String,
                  isActive: Value(crop['isActive'] == true),
                  updatedAt: DateTime.parse(crop['updatedAt'] as String),
                ),
              );
          await (database.delete(database.cropUnitConversions)
                ..where((row) => row.cropId.equals(id)))
              .go();
          for (final unit in (crop['units'] as List).cast<Map>()) {
            await database.into(database.cropUnitConversions).insert(
                  CropUnitConversionsCompanion.insert(
                    id: unit['id'] as String,
                    cropId: id,
                    unitName: unit['unitName'] as String,
                    kgPerUnit: parseDecimal(unit['kgPerUnit']),
                  ),
                );
          }
        }
        await database.into(database.syncMeta).insertOnConflictUpdate(
              SyncMetaCompanion.insert(
                key: 'crops_updated_at',
                value: Value(DateTime.now().toUtc().toIso8601String()),
              ),
            );
      });

      final syncLogId = await database.into(database.syncLogs).insert(SyncLogsCompanion.insert(
            startedAt: started,
            itemsSent: itemsSent,
            applied: applied,
            duplicate: duplicate,
            conflict: conflict,
            rejected: rejected,
            failed: failed,
            durationMs: DateTime.now().difference(started).inMilliseconds,
          ));
      return {
        'ok': true,
        'applied': applied,
        'duplicate': duplicate,
        'conflict': conflict,
        'rejected': rejected,
        'syncLogId': syncLogId,
      };
    } on DioException catch (error) {
      final kind = classifySyncError(dioException: error);
      final synchronizing = await (database.select(database.harvestRecords)
            ..where((row) => row.syncStatus.equals('SYNCHRONIZING')))
          .get();
      await database.transaction(() async {
        for (final record in synchronizing) {
          if (kind == SyncErrorKind.permanent) {
            await (database.update(database.harvestRecords)
                  ..where((row) => row.id.equals(record.id)))
                .write(HarvestRecordsCompanion(
              syncStatus: const Value('FAILED'),
              nextRetryAt: const Value(null),
              lastError: Value(
                error.response?.statusCode == 403
                    ? 'Sync denied. The account or harvest cannot be updated.'
                    : error.response?.statusCode == 422
                        ? 'The harvest data was rejected. Check the fields.'
                        : 'The server rejected this sync.',
              ),
            ));
          } else if (kind == SyncErrorKind.auth) {
            await (database.update(database.harvestRecords)
                  ..where((row) => row.id.equals(record.id)))
                .write(HarvestRecordsCompanion(
              syncStatus: const Value('FAILED'),
              nextRetryAt: const Value(null),
              lastError: const Value(
                'Connect to refresh your session.',
              ),
            ));
          } else {
            final attempt = record.attemptCount + 1;
            if (attempt >= 8) {
              await (database.update(database.harvestRecords)
                    ..where((row) => row.id.equals(record.id)))
                  .write(HarvestRecordsCompanion(
                syncStatus: const Value('FAILED'),
                attemptCount: Value(attempt),
                nextRetryAt: const Value(null),
                lastError: const Value(
                  'Sync could not finish after multiple retries.',
                ),
              ));
            } else {
              final retryAfter = retryAfterDuration(error);
              await (database.update(database.harvestRecords)
                    ..where((row) => row.id.equals(record.id)))
                  .write(HarvestRecordsCompanion(
                syncStatus: const Value('FAILED'),
                attemptCount: Value(attempt),
                nextRetryAt: Value(
                  (clock?.call() ?? DateTime.now()).toUtc().add(
                        syncBackoff(
                          attempt: attempt,
                          random: random ?? (() => 0.5),
                          retryAfter: retryAfter,
                        ),
                      ),
                ),
                lastError: Value(
                  retryAfter == null
                      ? 'Temporary sync problem. Will retry automatically.'
                      : 'Server requested a delay before retrying.',
                ),
              ));
            }
          }
        }
      });
      failed = outboxCount(itemsSent);
      final syncLogId = await database.into(database.syncLogs).insert(SyncLogsCompanion.insert(
            startedAt: started,
            itemsSent: itemsSent,
            applied: applied,
            duplicate: duplicate,
            conflict: conflict,
            rejected: rejected,
            failed: failed,
            durationMs: DateTime.now().difference(started).inMilliseconds,
          ));
      return {
        'ok': false,
        'reason': error.message,
        'syncLogId': syncLogId,
      };
    } finally {
      _running = false;
    }
  }

  int outboxCount(int itemsSent) => itemsSent;

  Future<String> _deviceId() async {
    final existing = await (database.select(database.syncMeta)
          ..where((row) => row.key.equals('device_id')))
        .getSingleOrNull();
    if (existing?.value != null) return existing!.value!;
    final value =
        '00000000-0000-4000-8000-${DateTime.now().microsecondsSinceEpoch.toString().padLeft(12, '0').substring(0, 12)}';
    await database.into(database.syncMeta).insert(
          SyncMetaCompanion.insert(key: 'device_id', value: Value(value)),
        );
    return value;
  }
}
