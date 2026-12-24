import 'dart:math';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import 'auth_service.dart';
import 'database.dart';
import 'profile_cache_service.dart';
import 'sync_engine.dart';

class SyncMetricsHarnessScreen extends StatefulWidget {
  const SyncMetricsHarnessScreen({
    super.key,
    required this.database,
    required this.accessToken,
    required this.profile,
  });

  final AppDatabase database;
  final String accessToken;
  final AppProfile profile;

  @override
  State<SyncMetricsHarnessScreen> createState() =>
      _SyncMetricsHarnessScreenState();
}

class _SyncMetricsHarnessScreenState extends State<SyncMetricsHarnessScreen> {
  static const _recordCount = 100;
  static const _expectedOperations = 110;

  final _api = TugmaniApi();
  bool _running = false;
  String? _error;
  String? _report;

  Future<void> _runHarness() async {
    if (!kDebugMode || _running) return;
    setState(() {
      _running = true;
      _error = null;
      _report = null;
    });

    String? runId;
    var recordsCreated = false;
    try {
      await _api.checkMetricsHarnessEnabled(widget.accessToken);
      final pendingRecords =
          await (widget.database.select(widget.database.harvestRecords)..where(
                (record) => record.syncStatus.isIn([
                  'PENDING',
                  'FAILED',
                  'SYNCHRONIZING',
                ]),
              ))
              .get();
      if (pendingRecords.isNotEmpty) {
        throw StateError(
          'Sync or resolve the existing ${pendingRecords.length} local '
          'outbox records before starting the metrics run.',
        );
      }

      final crops = await (widget.database.select(
        widget.database.crops,
      )..where((crop) => crop.isActive.equals(true))).get();
      if (crops.isEmpty) {
        throw StateError('Sync the crop catalog before running this harness.');
      }

      final currentRunId = const Uuid().v4();
      runId = currentRunId;
      final ids = List.generate(_recordCount, (_) => const Uuid().v4());
      await _createRecords(ids, crops, currentRunId);
      recordsCreated = true;

      final engine = SyncEngine(
        database: widget.database,
        baseUrl: apiBaseUrl.replaceFirst('/api/v1', ''),
        accessToken: widget.accessToken,
      );
      final logs = <SyncLog>[];
      await _syncUntilSettled(engine, ids, logs);

      final editsAndDeletes = ids.take(8).toList();
      for (var index = 0; index < 5; index++) {
        await _editRecord(
          ids[index],
          (index + 5).toDouble() + 0.5,
          DateTime.now().toUtc().add(Duration(microseconds: index)),
        );
      }
      for (var index = 5; index < 8; index++) {
        await _deleteRecord(
          ids[index],
          DateTime.now().toUtc().add(Duration(microseconds: index)),
        );
      }
      await _syncUntilSettled(engine, editsAndDeletes, logs);

      final conflictIds = ids.skip(8).take(2).toList();
      final bumped = await _api.forceMetricsHarnessConflicts(
        widget.accessToken,
        conflictIds,
      );
      if (bumped != conflictIds.length) {
        throw StateError('The backend did not bump both conflict records.');
      }
      for (var index = 0; index < conflictIds.length; index++) {
        await _editRecord(
          conflictIds[index],
          20 + index.toDouble(),
          DateTime.now().toUtc().add(Duration(seconds: index + 1)),
        );
      }
      final conflictResult = await _runAndRefreshProfileCache(engine);
      logs.add(await _readSyncLog(conflictResult));
      if (conflictResult['ok'] != true ||
          conflictResult['conflict'] != conflictIds.length) {
        throw StateError(
          'The sync engine did not detect both forced conflicts.',
        );
      }

      final counts = await _api.getMetricsHarnessCounts(
        widget.accessToken,
        ids,
      );
      final markdown = _buildReport(currentRunId, counts, logs);
      if (mounted) setState(() => _report = markdown);
    } on StateError catch (error) {
      _showError(error, runId, recordsCreated);
    } on Exception catch (error) {
      _showError(error, runId, recordsCreated);
    } finally {
      if (mounted) setState(() => _running = false);
    }
  }

  void _showError(Object error, String? runId, bool recordsCreated) {
    if (!mounted) return;
    final message = recordsCreated
        ? '$error\nGenerated records are tagged with run ID $runId.'
        : error.toString();
    setState(() => _error = message);
  }

  Future<void> _createRecords(
    List<String> ids,
    List<Crop> crops,
    String runId,
  ) async {
    final random = Random();
    final now = DateTime.now().toUtc();
    await widget.database.transaction(() async {
      for (var index = 0; index < ids.length; index++) {
        final crop = crops[random.nextInt(crops.length)];
        final quantityKg = 1 + random.nextInt(50).toDouble();
        final createdAt = now.add(Duration(microseconds: index));
        await widget.database
            .into(widget.database.harvestRecords)
            .insert(
              HarvestRecordsCompanion.insert(
                id: ids[index],
                farmerId: widget.profile.id,
                cooperativeId: const Value(null),
                cropId: crop.id,
                quantityKg: quantityKg,
                enteredQuantity: Value(quantityKg),
                enteredUnit: const Value('kg'),
                harvestedAt: now.subtract(Duration(days: random.nextInt(366))),
                availableFrom: const Value(null),
                condition: 'GOOD',
                remarks: Value('Phase 2 metrics harness $runId'),
                clientCreatedAt: createdAt,
                clientUpdatedAt: createdAt,
                serverReceivedAt: createdAt,
                rowVersion: const Value(0),
                deletedAt: const Value(null),
                createdBy: Value(widget.profile.id),
                updatedAt: createdAt,
                syncStatus: const Value('PENDING'),
                baseVersion: const Value(0),
                attemptCount: const Value(0),
                nextRetryAt: const Value(null),
                lastError: const Value(null),
                isDeleted: const Value(false),
              ),
            );
      }
    });
  }

  Future<void> _editRecord(
    String id,
    double quantityKg,
    DateTime updatedAt,
  ) async {
    await (widget.database.update(
      widget.database.harvestRecords,
    )..where((record) => record.id.equals(id))).write(
      HarvestRecordsCompanion(
        quantityKg: Value(quantityKg),
        enteredQuantity: Value(quantityKg),
        clientUpdatedAt: Value(updatedAt),
        updatedAt: Value(updatedAt),
        syncStatus: const Value('PENDING'),
        nextRetryAt: const Value(null),
        lastError: const Value(null),
      ),
    );
  }

  Future<void> _deleteRecord(String id, DateTime deletedAt) async {
    await (widget.database.update(
      widget.database.harvestRecords,
    )..where((record) => record.id.equals(id))).write(
      HarvestRecordsCompanion(
        isDeleted: const Value(true),
        deletedAt: Value(deletedAt),
        clientUpdatedAt: Value(deletedAt),
        updatedAt: Value(deletedAt),
        syncStatus: const Value('PENDING'),
        nextRetryAt: const Value(null),
        lastError: const Value(null),
      ),
    );
  }

  Future<void> _syncUntilSettled(
    SyncEngine engine,
    List<String> ids,
    List<SyncLog> logs,
  ) async {
    for (var attempt = 0; attempt < 12; attempt++) {
      final records = await (widget.database.select(
        widget.database.harvestRecords,
      )..where((record) => record.id.isIn(ids))).get();
      if (records.length != ids.length) {
        throw StateError('Some generated local records are missing.');
      }
      if (records.every((record) => record.syncStatus == 'SYNCED')) return;
      final retryable = records
          .where((record) => record.syncStatus == 'FAILED')
          .toList();
      if (retryable.isNotEmpty) {
        if (retryable.any(
          (record) => record.attemptCount >= 8 || record.nextRetryAt == null,
        )) {
          throw StateError(
            'Sync rejected a generated record. Check connectivity and retry.',
          );
        }
        final nextRetryAt = retryable
            .map((record) => record.nextRetryAt!)
            .reduce((a, b) => a.isBefore(b) ? a : b);
        final wait = nextRetryAt.difference(DateTime.now());
        if (wait > const Duration(minutes: 2)) {
          throw StateError(
            'The sync engine scheduled a retry in ${wait.inMinutes} minutes. '
            'Run the harness again when the retry is due.',
          );
        }
        if (wait > Duration.zero) await Future<void>.delayed(wait);
      }

      final result = await _runAndRefreshProfileCache(engine);
      logs.add(await _readSyncLog(result));
      if (result['ok'] != true) {
        final afterFailure = await (widget.database.select(
          widget.database.harvestRecords,
        )..where((record) => record.id.isIn(ids))).get();
        if (!afterFailure.any(
          (record) =>
              record.syncStatus == 'FAILED' &&
              record.nextRetryAt != null &&
              record.attemptCount < 8,
        )) {
          throw StateError(
            'Sync failed: ${result['reason'] ?? 'unknown error'}',
          );
        }
        continue;
      }
      if (result['conflict'] != 0) {
        throw StateError(
          'Unexpected conflict while syncing generated records.',
        );
      }
    }
    throw StateError('The generated records did not all reach SYNCED status.');
  }

  Future<SyncLog> _readSyncLog(Map<String, dynamic> result) async {
    final id = result['syncLogId'];
    if (id is! int) {
      throw StateError('The sync engine did not return its sync_log row ID.');
    }
    return (widget.database.select(
      widget.database.syncLogs,
    )..where((log) => log.id.equals(id))).getSingle();
  }

  Future<Map<String, dynamic>> _runAndRefreshProfileCache(
    SyncEngine engine,
  ) async {
    final result = await engine.run();
    if (result['ok'] == true) {
      try {
        await refreshProfileCache(
          api: _api,
          database: widget.database,
          accessToken: widget.accessToken,
        );
      } on Exception catch (error) {
        debugPrint(
          'Could not refresh the profile cache after metrics sync: $error',
        );
      }
    }
    return result;
  }

  String _buildReport(
    String runId,
    Map<String, dynamic> counts,
    List<SyncLog> logs,
  ) {
    final totalItemsSent = logs.fold<int>(
      0,
      (total, log) => total + log.itemsSent,
    );
    final applied = logs.fold<int>(0, (total, log) => total + log.applied);
    final duplicates = logs.fold<int>(0, (total, log) => total + log.duplicate);
    final conflicts = logs.fold<int>(0, (total, log) => total + log.conflict);
    final successCount = applied + duplicates;
    final successRate = totalItemsSent == 0
        ? 0.0
        : successCount / totalItemsSent * 100;
    final retries = max(0, totalItemsSent - _expectedOperations);
    final durations = logs.map((log) => log.durationMs).toList();
    final averageDuration = durations.isEmpty
        ? 0
        : (durations.reduce((a, b) => a + b) / durations.length).round();
    final maxDuration = durations.isEmpty ? 0 : durations.reduce(max);
    final passesExpectations =
        counts['records'] == _recordCount &&
        counts['duplicateIds'] == 0 &&
        counts['tombstones'] == 3 &&
        duplicates == 0 &&
        conflicts == 2;

    return '''
# Phase 2 Sync Metrics Run

Status: **${passesExpectations ? 'Complete' : 'Review required'}**

- Run ID: `$runId`
- Records created in Drift: $_recordCount
- PostgreSQL records synced: ${counts['records']} / $_recordCount
- Sync operations applied: $applied / $totalItemsSent
- Success rate: ${successRate.toStringAsFixed(2)}%
- Duplicate sync responses: $duplicates
- Duplicate PostgreSQL IDs: ${counts['duplicateIds']}
- Conflicts detected: $conflicts
- Retries used: $retries (additional item submissions beyond the 110 planned operations)
- Average sync duration: ${averageDuration}ms
- Maximum sync duration: ${maxDuration}ms
- PostgreSQL tombstones: ${counts['tombstones']}
- PostgreSQL row-version range: ${counts['minRowVersion']}–${counts['maxRowVersion']}
- Sync log rows: ${logs.length}

Generated: ${DateTime.now().toUtc().toIso8601String()}
''';
  }

  @override
  void dispose() {
    _api.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) {
      return const Scaffold(
        body: Center(child: Text('The sync metrics harness is debug-only.')),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Phase 2 sync metrics')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'This creates 100 harvest records in the configured backend. '
            'Records remain in the database after the run. Use an isolated '
            'development backend with the metrics harness enabled.',
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _running ? null : _runHarness,
            icon: _running
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.speed),
            label: Text(_running ? 'Running sync harness…' : 'Run harness'),
          ),
          if (_error != null) ...[
            const SizedBox(height: 16),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          if (_report != null) ...[
            const SizedBox(height: 24),
            SelectableText(_report!),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: _report!));
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Markdown report copied.')),
                  );
                }
              },
              icon: const Icon(Icons.copy),
              label: const Text('Copy Markdown report'),
            ),
          ],
        ],
      ),
    );
  }
}
