import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:uuid/uuid.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:intl/intl.dart';

import 'auth_service.dart';
import 'database.dart';
import 'profile_cache_service.dart';
import 'sync_engine.dart';
import 'sync_metrics_harness.dart';

class MobileWorkbench extends StatefulWidget {
  const MobileWorkbench({
    super.key,
    required this.profile,
    required this.accessToken,
    required this.onSignOut,
    required this.database,
  });

  final AppProfile profile;
  final String accessToken;
  final Future<void> Function() onSignOut;
  final AppDatabase database;

  @override
  State<MobileWorkbench> createState() => _MobileWorkbenchState();
}

class ConflictScreen extends StatefulWidget {
  const ConflictScreen({
    super.key,
    required this.database,
    required this.records,
    required this.onResolved,
  });

  final AppDatabase database;
  final List<HarvestRecord> records;
  final Future<void> Function() onResolved;

  @override
  State<ConflictScreen> createState() => _ConflictScreenState();
}

class _ConflictScreenState extends State<ConflictScreen> {
  late List<HarvestRecord> _records = List.of(widget.records);

  Future<void> _reload() async {
    final records = await (widget.database.select(widget.database.harvestRecords)
          ..where((row) => row.syncStatus.equals('CONFLICT')))
        .get();
    if (!mounted) return;
    setState(() => _records = records);
  }

  Future<void> _keepMine(HarvestRecord local) async {
    final server = local.conflictServerJson == null
        ? null
        : jsonDecode(local.conflictServerJson!) as Map<String, dynamic>;
    final rowVersion = server?['rowVersion'] as int? ?? local.rowVersion;
    await (widget.database.update(widget.database.harvestRecords)
          ..where((row) => row.id.equals(local.id)))
        .write(HarvestRecordsCompanion(
      baseVersion: Value(rowVersion),
      syncStatus: const Value('PENDING'),
      isDeleted: const Value(false),
      deletedAt: const Value(null),
      conflictServerJson: const Value(null),
      lastError: const Value(null),
    ));
    await widget.onResolved();
    await _reload();
  }

  Future<void> _useServer(HarvestRecord local) async {
    final server = local.conflictServerJson == null
        ? null
        : jsonDecode(local.conflictServerJson!) as Map<String, dynamic>;
    if (server == null) return;
    final deletedAt = server['deletedAt'] == null
        ? null
        : DateTime.parse(server['deletedAt'] as String);
    await (widget.database.update(widget.database.harvestRecords)
          ..where((row) => row.id.equals(local.id)))
        .write(HarvestRecordsCompanion(
      cropId: Value(server['cropId'] as String),
      quantityKg: Value((server['quantityKg'] as num).toDouble()),
      enteredQuantity:
          Value((server['enteredQuantity'] as num?)?.toDouble()),
      enteredUnit: Value(server['enteredUnit'] as String?),
      harvestedAt: Value(DateTime.parse(server['harvestedAt'] as String)),
      availableFrom: Value(
        server['availableFrom'] == null
            ? null
            : DateTime.parse(server['availableFrom'] as String),
      ),
      condition: Value(server['condition'] as String),
      remarks: Value(server['remarks'] as String?),
      rowVersion: Value(server['rowVersion'] as int),
      baseVersion: Value(server['rowVersion'] as int),
      deletedAt: Value(deletedAt),
      isDeleted: Value(deletedAt != null),
      syncStatus: const Value('SYNCED'),
      conflictServerJson: const Value(null),
      lastError: const Value(null),
    ));
    await widget.onResolved();
    await _reload();
  }

  Widget _field({
    required String label,
    required Object? localValue,
    required Object? serverValue,
  }) {
    final differs = localValue?.toString() != serverValue?.toString();
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: differs ? Colors.amber.withValues(alpha: 0.18) : null,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text('Your version: ${localValue ?? '-'}'),
          Text('Server version: ${serverValue ?? '-'}'),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Resolve conflicts')),
        body: _records.isEmpty
            ? const Center(child: Text('No conflicts remain.'))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _records.length,
                itemBuilder: (context, index) {
                  final local = _records[index];
                  final server = local.conflictServerJson == null
                      ? <String, dynamic>{}
                      : jsonDecode(local.conflictServerJson!)
                          as Map<String, dynamic>;
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Harvest ${local.id}',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 12),
                          _field(
                            label: 'Crop',
                            localValue: local.cropId,
                            serverValue: server['cropId'],
                          ),
                          _field(
                            label: 'Quantity',
                            localValue: '${local.quantityKg} kg',
                            serverValue: '${server['quantityKg'] ?? '-'} kg',
                          ),
                          _field(
                            label: 'Harvest date',
                            localValue: local.harvestedAt,
                            serverValue: server['harvestedAt'],
                          ),
                          _field(
                            label: 'Condition',
                            localValue: local.condition,
                            serverValue: server['condition'],
                          ),
                          _field(
                            label: 'Remarks',
                            localValue: local.remarks,
                            serverValue: server['remarks'],
                          ),
                          _field(
                            label: 'Deleted',
                            localValue: local.isDeleted,
                            serverValue: server['deletedAt'] != null,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => unawaited(_keepMine(local)),
                                  child: const Text('Keep mine'),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: FilledButton(
                                  onPressed: () => unawaited(_useServer(local)),
                                  child: const Text('Use server'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      );
}

class _MobileWorkbenchState extends State<MobileWorkbench>
    with WidgetsBindingObserver {
  final _api = TugmaniApi();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  final _quantityController = TextEditingController();
  final _cooperativeNameController = TextEditingController();
  int _index = 0;
  bool _loading = true;
  bool _busy = false;
  bool _syncBusy = false;
  bool _metricsHarnessOpen = false;
  int _developerTitleTaps = 0;
  DateTime? _developerTitleTapStartedAt;
  int _conflictCount = 0;
  int _failedCount = 0;
  ProfileCacheData? _cachedProfile;
  List<MembershipCacheData> _cachedMemberships = [];
  String? _error;
  String? _message;
  String? _selectedCropId;
  String? _selectedCooperativeId;
  List<Map<String, dynamic>> _crops = [];
  List<Map<String, dynamic>> _cooperatives = [];
  List<Map<String, dynamic>> _memberships = [];
  List<Map<String, dynamic>> _harvests = [];
  List<Map<String, dynamic>> _users = [];

  static const _pages = [
    ('Home', Icons.home),
    ('Harvests', Icons.grass),
    ('Cooperatives', Icons.groups),
    ('Verification', Icons.verified_user),
    ('Profile', Icons.person),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_initialLoad());
    _connectivitySubscription =
        Connectivity().onConnectivityChanged.listen((results) {
      if (results.any((result) => result != ConnectivityResult.none)) {
        unawaited(_syncNow());
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_syncNow());
    }
  }

  Future<void> _initialLoad() async {
    try {
      await _loadCachedDashboardProfile();
      await _refresh();
      await _syncNow();
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    }
  }

  Future<void> _cacheCrops(List<Map<String, dynamic>> crops) async {
    await widget.database.delete(widget.database.crops).go();
    await widget.database.delete(widget.database.cropUnitConversions).go();
    await widget.database.transaction(() async {
      for (final crop in crops) {
        final id = crop['id'] as String;
        await widget.database.into(widget.database.crops).insert(
              CropsCompanion.insert(
                id: id,
                nameEn: crop['nameEn'] as String,
                nameFil: Value(crop['nameFil'] as String?),
                category: crop['category'] as String,
                isActive: Value(crop['isActive'] == true),
                updatedAt: DateTime.parse(crop['updatedAt'] as String),
              ),
              mode: InsertMode.insertOrReplace,
            );
        for (final unit in (crop['units'] as List? ?? const [])) {
          final conversion = unit as Map<String, dynamic>;
          await widget.database
              .into(widget.database.cropUnitConversions)
              .insert(
                CropUnitConversionsCompanion.insert(
                  id: conversion['id'] as String,
                  cropId: id,
                  unitName: conversion['unitName'] as String,
                  kgPerUnit:
                      (conversion['kgPerUnit'] as num).toDouble(),
                ),
                mode: InsertMode.insertOrReplace,
              );
        }

      }
    });
  }

  Future<void> _loadCachedDashboardProfile() async {
    final profile = await (widget.database.select(widget.database.profileCache)
          ..where((row) => row.userId.equals(widget.profile.id)))
        .getSingleOrNull();
    final memberships = await widget.database
        .select(widget.database.membershipCache)
        .get();
    if (!mounted) return;
    setState(() {
      _cachedProfile = profile;
      _cachedMemberships = memberships;
    });
  }

  Future<void> _loadCachedCrops() async {
    final cached = await widget.database
        .select(widget.database.crops)
        .get();
    if (!mounted) return;
    setState(() {
      _crops = cached
          .where((crop) => crop.isActive)
          .map((crop) => <String, dynamic>{
                'id': crop.id,
                'nameEn': crop.nameEn,
                'nameFil': crop.nameFil,
                'category': crop.category,
                'isActive': crop.isActive,
                'updatedAt': crop.updatedAt.toIso8601String(),
              })
          .toList();
      _selectedCropId ??= _crops.isEmpty ? null : _crops.first['id'] as String;
    });
  }

  Future<void> _loadCachedHarvests() async {
    final cached = await (widget.database.select(widget.database.harvestRecords)
          ..where((row) => row.isDeleted.equals(false))
          ..orderBy([
            (row) =>
                OrderingTerm(expression: row.harvestedAt, mode: OrderingMode.desc),
          ]))
        .get();
    if (!mounted) return;
    setState(() {
      _conflictCount =
          cached.where((record) => record.syncStatus == 'CONFLICT').length;
      _failedCount =
          cached.where((record) => record.syncStatus == 'FAILED').length;
      _harvests = cached
          .map((record) => <String, dynamic>{
                'id': record.id,
                'quantityKg': record.quantityKg,
                'condition': record.condition,
                'harvestedAt': record.harvestedAt.toUtc().toIso8601String(),
                'rowVersion': record.rowVersion,
                'syncStatus': record.syncStatus,
                'conflictServerJson': record.conflictServerJson,
                'crop': _crops
                    .cast<Map<String, dynamic>?>()
                    .firstWhere(
                      (crop) => crop?['id'] == record.cropId,
                      orElse: () => null,
                    ),
              })
          .toList();
    });
  }

  Future<void> _cacheHarvests(List<Map<String, dynamic>> harvests) async {
    await widget.database.transaction(() async {
      for (final record in harvests) {
        if (record['deletedAt'] != null) continue;
        final id = record['id'] as String;
        final local = await (widget.database.select(widget.database.harvestRecords)
              ..where((row) => row.id.equals(id)))
            .getSingleOrNull();
        if (local != null &&
            (local.syncStatus == 'PENDING' ||
                local.syncStatus == 'SYNCHRONIZING' ||
                local.syncStatus == 'CONFLICT')) {
          continue;
        }
        await widget.database.into(widget.database.harvestRecords).insert(
              HarvestRecordsCompanion.insert(
                id: id,
                farmerId: record['farmerId'] as String? ?? widget.profile.id,
                cooperativeId: Value(record['cooperativeId'] as String?),
                cropId: record['cropId'] as String,
                quantityKg: (record['quantityKg'] as num).toDouble(),
                enteredQuantity:
                    Value((record['enteredQuantity'] as num?)?.toDouble()),
                enteredUnit: Value(record['enteredUnit'] as String?),
                harvestedAt: DateTime.parse(record['harvestedAt'] as String),
                availableFrom: Value(
                  record['availableFrom'] == null
                      ? null
                      : DateTime.parse(record['availableFrom'] as String),
                ),
                condition: record['condition'] as String,
                remarks: Value(record['remarks'] as String?),
                clientCreatedAt: DateTime.parse(
                  record['clientCreatedAt'] as String,
                ),
                clientUpdatedAt: DateTime.parse(
                  record['clientUpdatedAt'] as String,
                ),
                serverReceivedAt: DateTime.parse(
                  record['serverReceivedAt'] as String,
                ),
                rowVersion: Value(record['rowVersion'] as int),
                deletedAt: const Value(null),
                createdBy: Value(record['createdBy'] as String?),
                updatedAt: DateTime.parse(record['updatedAt'] as String),
                syncStatus: const Value('SYNCED'),
                baseVersion: Value(record['rowVersion'] as int),
                isDeleted: const Value(false),
              ),
              mode: InsertMode.insertOrReplace,
            );
      }
    });
  }

  Future<void> _syncNow() async {
    if (_syncBusy || _metricsHarnessOpen) return;
    setState(() => _syncBusy = true);
    try {
      final engine = SyncEngine(
        database: widget.database,
        baseUrl: apiBaseUrl.replaceFirst('/api/v1', ''),
        accessToken: widget.accessToken,
      );
      final result = await engine.run();
      if (result['ok'] == true) {
        try {
          await refreshProfileCache(
            api: _api,
            database: widget.database,
            accessToken: widget.accessToken,
          );
        } on Exception catch (error) {
          debugPrint('Could not refresh the profile cache after sync: $error');
        }
      }
      await _loadCachedDashboardProfile();
      await _loadCachedCrops();
      await _loadCachedHarvests();
    } catch (_) {
      // Network and authentication failures leave the local outbox intact.
    } finally {
      if (mounted) setState(() => _syncBusy = false);
    }
  }

  void _handleDeveloperTitleTap() {
    if (!kDebugMode) return;
    final now = DateTime.now();
    if (_developerTitleTapStartedAt == null ||
        now.difference(_developerTitleTapStartedAt!) >
            const Duration(seconds: 3)) {
      _developerTitleTapStartedAt = now;
      _developerTitleTaps = 0;
    }
    _developerTitleTaps++;
    if (_developerTitleTaps < 7) return;
    _developerTitleTaps = 0;
    _developerTitleTapStartedAt = null;
    unawaited(_openMetricsHarness());
  }

  Future<void> _openMetricsHarness() async {
    if (_syncBusy) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Wait for the current sync to finish.')),
      );
      return;
    }
    _metricsHarnessOpen = true;
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => SyncMetricsHarnessScreen(
            database: widget.database,
            accessToken: widget.accessToken,
            profile: widget.profile,
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _metricsHarnessOpen = false);
    }
  }

  Future<void> _refresh() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      if (widget.profile.role == 'FARMER') {
        List<Map<String, dynamic>> crops = [];
        List<Map<String, dynamic>> cooperatives = [];
        List<Map<String, dynamic>> memberships = [];
        List<Map<String, dynamic>> harvests = [];
        var networkLoaded = false;
        try {
          crops = await _api.getCrops(widget.accessToken);
          await _cacheCrops(crops);
          cooperatives = await _api.getCooperatives(widget.accessToken);
          memberships = await _api.getMemberships(widget.accessToken);
          harvests = await _api.getHarvests(widget.accessToken);
          await _cacheHarvests(harvests);
          await _loadCachedHarvests();
          networkLoaded = true;
        } on Exception {
          await _loadCachedCrops();
          await _loadCachedHarvests();
        }
        if (mounted && networkLoaded) {
          setState(() {
            _crops = crops.where((crop) => crop['isActive'] == true).toList();
            _cooperatives = cooperatives;
            _memberships = memberships;
            _selectedCropId ??= _crops.isEmpty
                ? null
                : _crops.first['id'] as String;
          });
        }
      } else if (widget.profile.role == 'COOP_MANAGER') {
        final cooperatives = await _api.getCooperatives(widget.accessToken);
        final memberships = await _api.getMemberships(widget.accessToken);
        final harvests = await _api.getHarvests(widget.accessToken);
        if (mounted) {
          setState(() {
            _cooperatives = cooperatives;
            _memberships = memberships;
            _harvests = harvests;
          });
        }
      } else if (widget.profile.role == 'ADMIN') {
        final users = await _api.getAdminUsers(widget.accessToken);
        final cooperatives = await _api.getCooperatives(widget.accessToken);
        if (mounted) {
          setState(() {
            _users = users;
            _cooperatives = cooperatives;
          });
        }
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _runAction(
    Future<void> Function() action,
    String successMessage,
  ) async {
    setState(() {
      _busy = true;
      _error = null;
      _message = null;
    });
    try {
      await action();
      await _refresh();
      if (mounted) setState(() => _message = successMessage);
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _createHarvest() async {
    final cropId = _selectedCropId;
    final quantity = double.tryParse(_quantityController.text);
    if (cropId == null || quantity == null || quantity <= 0) {
      setState(
        () => _error = 'Choose a crop and enter a quantity greater than zero.',
      );
      return;
    }
    final now = DateTime.now().toUtc();
    final id = const Uuid().v4();
    await widget.database.into(widget.database.harvestRecords).insert(
          HarvestRecordsCompanion.insert(
            id: id,
            farmerId: widget.profile.id,
            cooperativeId: Value(_selectedCooperativeId),
            cropId: cropId,
            quantityKg: quantity,
            enteredQuantity: Value(quantity),
            enteredUnit: const Value('kg'),
            harvestedAt: now,
            availableFrom: const Value(null),
            condition: 'GOOD',
            remarks: const Value(null),
            clientCreatedAt: now,
            clientUpdatedAt: now,
            serverReceivedAt: now,
            rowVersion: const Value(0),
            deletedAt: const Value(null),
            createdBy: Value(widget.profile.id),
            updatedAt: now,
            syncStatus: const Value('PENDING'),
            baseVersion: const Value(0),
            isDeleted: const Value(false),
          ),
        );
    _quantityController.clear();
    await _loadCachedHarvests();
    if (mounted) setState(() => _message = 'Harvest saved offline.');
    await _syncNow();
  }

  Future<void> _editHarvest(Map<String, dynamic> record) async {
    final controller = TextEditingController(
      text: record['quantityKg'].toString(),
    );
    final value = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update harvest quantity'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Quantity (kg)'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (value == null) return;
    final quantity = double.tryParse(value);
    if (quantity == null || quantity <= 0) {
      if (mounted) {
        setState(() => _error = 'Quantity must be greater than zero.');
      }
      return;
    }
    final id = record['id'] as String;
    final now = DateTime.now().toUtc();
    await (widget.database.update(widget.database.harvestRecords)
          ..where((row) => row.id.equals(id)))
        .write(HarvestRecordsCompanion(
      quantityKg: Value(quantity),
      enteredQuantity: Value(quantity),
      enteredUnit: const Value('kg'),
      clientUpdatedAt: Value(now),
      updatedAt: Value(now),
      syncStatus: const Value('PENDING'),
      isDeleted: const Value(false),
      baseVersion: Value(record['rowVersion'] as int? ?? 0),
      lastError: const Value(null),
    ));
    await _loadCachedHarvests();
    if (mounted) setState(() => _message = 'Harvest updated offline.');
    await _syncNow();
  }

  Future<void> _deleteHarvest(String id) async {
    final record = await (widget.database.select(widget.database.harvestRecords)
          ..where((row) => row.id.equals(id)))
        .getSingleOrNull();
    final now = DateTime.now().toUtc();
    await (widget.database.update(widget.database.harvestRecords)
          ..where((row) => row.id.equals(id)))
        .write(HarvestRecordsCompanion(
      isDeleted: const Value(true),
      deletedAt: Value(now),
      syncStatus: const Value('PENDING'),
      clientUpdatedAt: Value(now),
      updatedAt: Value(now),
      baseVersion: Value(record?.rowVersion ?? 0),
      lastError: const Value(null),
    ));
    await _loadCachedHarvests();
    if (mounted) setState(() => _message = 'Harvest deleted offline.');
    await _syncNow();
  }

  Future<void> _requestMembership(String cooperativeId) async {
    await _runAction(() async {
      await _api.requestMembership(widget.accessToken, cooperativeId);
    }, 'Membership request sent.');
  }

  Future<void> _createCooperative() async {
    final name = _cooperativeNameController.text.trim();
    if (name.length < 2) {
      setState(
        () => _error = 'Enter a cooperative name with at least two characters.',
      );
      return;
    }
    await _runAction(() async {
      await _api.createCooperative(widget.accessToken, name);
      _cooperativeNameController.clear();
    }, 'Cooperative created; it is pending verification.');
  }

  Future<void> _updateMembership(String id, String action) async {
    await _runAction(() async {
      await _api.updateMembership(widget.accessToken, id, action);
    }, action == 'APPROVE' ? 'Membership approved.' : 'Membership removed.');
  }

  Future<void> _verifyUser(String id, String status) async {
    await _runAction(() async {
      await _api.verifyUser(widget.accessToken, id, status);
    }, status == 'VERIFIED' ? 'Account verified.' : 'Account rejected.');
  }

  Future<void> _verifyCooperative(String id, String status) async {
    await _runAction(
      () async {
        await _api.verifyCooperative(widget.accessToken, id, status);
      },
      status == 'VERIFIED' ? 'Cooperative verified.' : 'Cooperative rejected.',
    );
  }

  Future<void> _openConflicts() async {
    final records = await (widget.database.select(widget.database.harvestRecords)
          ..where((row) => row.syncStatus.equals('CONFLICT')))
        .get();
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ConflictScreen(
          database: widget.database,
          records: records,
          onResolved: () async {
            await _loadCachedHarvests();
            await _syncNow();
          },
        ),
      ),
    );
  }

  Widget _homePage() {
    if (widget.profile.role == 'FARMER' && _cachedProfile == null) {
      return const Center(child: Text('Profile cache is unavailable.'));
    }

    final dashboardRole =
        widget.profile.role == 'FARMER' ? _cachedProfile!.role : widget.profile.role;
    final dashboardName =
        widget.profile.role == 'FARMER' ? _cachedProfile!.fullName : widget.profile.fullName;
    final activeMemberships = _cachedMemberships
        .where((membership) => membership.status == 'ACTIVE')
        .toList();

    return ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Text(
        'Welcome, $dashboardName',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 8),
      Text(dashboardRole.replaceAll('_', ' ')),
      if (widget.profile.role == 'FARMER') ...[
        const SizedBox(height: 4),
        Text(
          'Last updated: ${DateFormat.yMMMd().add_jm().format(_cachedProfile!.cachedAt.toLocal())}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
      const SizedBox(height: 20),
      if (dashboardRole == 'FARMER') ...[
        Text('Harvests recorded: ${_harvests.length}'),
        if (_conflictCount > 0)
          FilledButton.icon(
            onPressed: () => unawaited(_openConflicts()),
            icon: const Icon(Icons.warning_amber),
            label: Text('$_conflictCount conflict${_conflictCount == 1 ? '' : 's'}'),
          ),
        if (_failedCount > 0)
          OutlinedButton.icon(
            onPressed: _syncBusy
                ? null
                : () async {
                    await widget.database.manualRetryAll();
                    await _loadCachedHarvests();
                    await _syncNow();
                  },
            icon: const Icon(Icons.refresh),
            label: Text('Retry $_failedCount failed'),
          ),
        if (activeMemberships.isEmpty)
          const Text('Not yet linked to a cooperative')
        else
          ...activeMemberships.map(
            (membership) => Text(
              'Cooperative: ${membership.cooperativeName} · ${membership.membershipRole}',
            ),
          ),
      ] else if (dashboardRole == 'COOP_MANAGER') ...[
        Text('Cooperatives managed: ${_cooperatives.length}'),
        Text(
          'Pending member requests: ${_memberships.where((item) => item['status'] == 'PENDING' && item['membershipRole'] == 'MEMBER').length}',
        ),
      ] else if (dashboardRole == 'ADMIN') ...[
        Text(
          'Pending accounts: ${_users.where((item) => item['verificationStatus'] == 'PENDING').length}',
        ),
        Text(
          'Pending cooperatives: ${_cooperatives.where((item) => item['verificationStatus'] == 'PENDING').length}',
        ),
      ] else
        const Text(
          'Marketplace and buyer inquiry workflows are not included in this phase.',
        ),
    ],
  );
  }

  Widget _harvestPage() {
    if (widget.profile.role != 'FARMER' &&
        widget.profile.role != 'COOP_MANAGER' &&
        widget.profile.role != 'ADMIN') {
      return const Center(
        child: Text('Harvest access is not available for this role.'),
      );
    }
    final isFarmer = widget.profile.role == 'FARMER';
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (isFarmer) ...[
          Text('Record harvest', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          if (_crops.isEmpty)
            const Text('No active crops are available.')
          else
            DropdownButtonFormField<String>(
              initialValue: _selectedCropId,
              decoration: const InputDecoration(labelText: 'Crop'),
              items: _crops
                  .map(
                    (crop) => DropdownMenuItem<String>(
                      value: crop['id'] as String,
                      child: Text(crop['nameEn'] as String),
                    ),
                  )
                  .toList(),
              onChanged: _busy
                  ? null
                  : (value) => setState(() => _selectedCropId = value),
            ),
          const SizedBox(height: 12),
          TextField(
            controller: _quantityController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Quantity (kg)'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _selectedCooperativeId,
            decoration: const InputDecoration(
              labelText: 'Cooperative (optional)',
            ),
            items: [
              const DropdownMenuItem<String>(value: null, child: Text('None')),
              ..._memberships.where((item) => item['status'] == 'ACTIVE').map((
                item,
              ) {
                final cooperative = item['cooperative'] as Map<String, dynamic>;
                return DropdownMenuItem<String>(
                  value: item['cooperativeId'] as String,
                  child: Text(cooperative['name'] as String),
                );
              }),
            ],
            onChanged: _busy
                ? null
                : (value) => setState(() => _selectedCooperativeId = value),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _busy ? null : _createHarvest,
            child: const Text('Save harvest'),
          ),
          const Divider(height: 32),
        ],
        Text('Harvest records', style: Theme.of(context).textTheme.titleLarge),
        if (_harvests.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 12),
            child: Text('No harvest records yet.'),
          ),
        ..._harvests.map((record) {
          final crop = record['crop'] as Map<String, dynamic>?;
          final title = crop?['nameEn'] as String? ?? 'Harvest';
          return Card(
            child: ListTile(
              title: Text('$title · ${record['quantityKg']} kg'),
              subtitle: Text(
                '${record['condition']} · ${record['harvestedAt']} · ${record['syncStatus']}',
              ),
              onTap: record['syncStatus'] == 'CONFLICT'
                  ? () => unawaited(_openConflicts())
                  : null,
              trailing: isFarmer
                  ? PopupMenuButton<String>(
                      enabled: !_busy,
                      onSelected: (action) {
                        if (action == 'edit') {
                          unawaited(_editHarvest(record));
                        } else {
                          unawaited(_deleteHarvest(record['id'] as String));
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(value: 'edit', child: Text('Edit')),
                        PopupMenuItem(value: 'delete', child: Text('Delete')),
                      ],
                    )
                  : null,
            ),
          );
        }),
      ],
    );
  }

  Widget _cooperativePage() {
    if (widget.profile.role == 'FARMER') {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Verified cooperatives',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          ..._cooperatives.map((cooperative) {
            final id = cooperative['id'] as String;
            final existing = _memberships
                .cast<Map<String, dynamic>?>()
                .firstWhere(
                  (membership) => membership?['cooperativeId'] == id,
                  orElse: () => null,
                );
            final status = existing?['status'] as String?;
            return Card(
              child: ListTile(
                title: Text(cooperative['name'] as String),
                subtitle: Text(status ?? 'Verified cooperative'),
                trailing: status == null || status == 'REMOVED'
                    ? TextButton(
                        onPressed: _busy
                            ? null
                            : () => unawaited(_requestMembership(id)),
                        child: Text(
                          status == 'REMOVED' ? 'Request again' : 'Request',
                        ),
                      )
                    : null,
              ),
            );
          }),
          if (_cooperatives.isEmpty)
            const Text('No verified cooperatives are available.'),
        ],
      );
    }

    if (widget.profile.role == 'COOP_MANAGER') {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Create cooperative',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _cooperativeNameController,
            decoration: const InputDecoration(labelText: 'Cooperative name'),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _busy ? null : _createCooperative,
            child: const Text('Create'),
          ),
          const Divider(height: 32),
          Text(
            'Membership requests',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          ..._memberships
              .where((item) => item['membershipRole'] == 'MEMBER')
              .map((membership) {
                final user = membership['user'] as Map<String, dynamic>?;
                final cooperative =
                    membership['cooperative'] as Map<String, dynamic>;
                final status = membership['status'] as String;
                return Card(
                  child: ListTile(
                    title: Text(user?['fullName'] as String? ?? 'Farmer'),
                    subtitle: Text('${cooperative['name']} · $status'),
                    trailing: status == 'PENDING'
                        ? TextButton(
                            onPressed: _busy
                                ? null
                                : () => unawaited(
                                    _updateMembership(
                                      membership['id'] as String,
                                      'APPROVE',
                                    ),
                                  ),
                            child: const Text('Approve'),
                          )
                        : status == 'ACTIVE'
                        ? TextButton(
                            onPressed: _busy
                                ? null
                                : () => unawaited(
                                    _updateMembership(
                                      membership['id'] as String,
                                      'REMOVE',
                                    ),
                                  ),
                            child: const Text('Remove'),
                          )
                        : null,
                  ),
                );
              }),
        ],
      );
    }

    return const Center(
      child: Text('Cooperative management is not available for this role.'),
    );
  }

  Widget _verificationPage() {
    if (widget.profile.role != 'ADMIN') {
      return const Center(
        child: Text('Administrator verification tools only.'),
      );
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Pending accounts', style: Theme.of(context).textTheme.titleLarge),
        ..._users
            .where((user) => user['verificationStatus'] == 'PENDING')
            .map(
              (user) => Card(
                child: ListTile(
                  title: Text(user['fullName'] as String),
                  subtitle: Text('${user['email']} · ${user['role']}'),
                  trailing: PopupMenuButton<String>(
                    enabled: !_busy,
                    onSelected: (status) =>
                        unawaited(_verifyUser(user['id'] as String, status)),
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'VERIFIED', child: Text('Verify')),
                      PopupMenuItem(value: 'REJECTED', child: Text('Reject')),
                    ],
                  ),
                ),
              ),
            ),
        if (_users.every((user) => user['verificationStatus'] != 'PENDING'))
          const Text('No pending accounts.'),
        const Divider(height: 32),
        Text(
          'Pending cooperatives',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        ..._cooperatives
            .where(
              (cooperative) => cooperative['verificationStatus'] == 'PENDING',
            )
            .map(
              (cooperative) => Card(
                child: ListTile(
                  title: Text(cooperative['name'] as String),
                  trailing: PopupMenuButton<String>(
                    enabled: !_busy,
                    onSelected: (status) => unawaited(
                      _verifyCooperative(cooperative['id'] as String, status),
                    ),
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'VERIFIED', child: Text('Verify')),
                      PopupMenuItem(value: 'REJECTED', child: Text('Reject')),
                    ],
                  ),
                ),
              ),
            ),
      ],
    );
  }

  Widget _body() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => unawaited(_initialLoad()),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }
    switch (_index) {
      case 0:
        return _homePage();
      case 1:
        return _harvestPage();
      case 2:
        return _cooperativePage();
      case 3:
        return _verificationPage();
      default:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person, size: 48),
              const SizedBox(height: 16),
              Text(widget.profile.fullName),
              Text(widget.profile.email),
              Text(widget.profile.role.replaceAll('_', ' ')),
            ],
          ),
        );
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _connectivitySubscription?.cancel();
    _api.close();
    _quantityController.dispose();
    _cooperativeNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: kDebugMode
          ? GestureDetector(
              onTap: _handleDeveloperTitleTap,
              child: Text(_pages[_index].$1),
            )
          : Text(_pages[_index].$1),
      actions: [
        IconButton(
          tooltip: 'Log out',
          onPressed: () => unawaited(widget.onSignOut()),
          icon: const Icon(Icons.logout),
        ),
        IconButton(
          tooltip: 'Refresh',
          onPressed: _busy || _syncBusy
              ? null
              : () => unawaited(_syncNow()),
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
    body: Column(
      children: [
        if (_busy) const LinearProgressIndicator(),
        if (_message != null)
          MaterialBanner(
            content: Text(_message!),
            actions: [
              TextButton(
                onPressed: () => setState(() => _message = null),
                child: const Text('Dismiss'),
              ),
            ],
          ),
        Expanded(child: _body()),
      ],
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _index,
      onDestinationSelected: (value) => setState(() => _index = value),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.grass), label: 'Harvests'),
        NavigationDestination(icon: Icon(Icons.groups), label: 'Cooperatives'),
        NavigationDestination(icon: Icon(Icons.verified_user), label: 'Review'),
        NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
      ],
    ),
  );
}
