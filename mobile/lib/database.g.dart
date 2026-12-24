// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $HarvestRecordsTable extends HarvestRecords
    with TableInfo<$HarvestRecordsTable, HarvestRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HarvestRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _farmerIdMeta = const VerificationMeta(
    'farmerId',
  );
  @override
  late final GeneratedColumn<String> farmerId = GeneratedColumn<String>(
    'farmer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cooperativeIdMeta = const VerificationMeta(
    'cooperativeId',
  );
  @override
  late final GeneratedColumn<String> cooperativeId = GeneratedColumn<String>(
    'cooperative_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<String> cropId = GeneratedColumn<String>(
    'crop_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityKgMeta = const VerificationMeta(
    'quantityKg',
  );
  @override
  late final GeneratedColumn<double> quantityKg = GeneratedColumn<double>(
    'quantity_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enteredQuantityMeta = const VerificationMeta(
    'enteredQuantity',
  );
  @override
  late final GeneratedColumn<double> enteredQuantity = GeneratedColumn<double>(
    'entered_quantity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _enteredUnitMeta = const VerificationMeta(
    'enteredUnit',
  );
  @override
  late final GeneratedColumn<String> enteredUnit = GeneratedColumn<String>(
    'entered_unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _harvestedAtMeta = const VerificationMeta(
    'harvestedAt',
  );
  @override
  late final GeneratedColumn<DateTime> harvestedAt = GeneratedColumn<DateTime>(
    'harvested_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _availableFromMeta = const VerificationMeta(
    'availableFrom',
  );
  @override
  late final GeneratedColumn<DateTime> availableFrom =
      GeneratedColumn<DateTime>(
        'available_from',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientCreatedAtMeta = const VerificationMeta(
    'clientCreatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> clientCreatedAt =
      GeneratedColumn<DateTime>(
        'client_created_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _clientUpdatedAtMeta = const VerificationMeta(
    'clientUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> clientUpdatedAt =
      GeneratedColumn<DateTime>(
        'client_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _serverReceivedAtMeta = const VerificationMeta(
    'serverReceivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> serverReceivedAt =
      GeneratedColumn<DateTime>(
        'server_received_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _rowVersionMeta = const VerificationMeta(
    'rowVersion',
  );
  @override
  late final GeneratedColumn<int> rowVersion = GeneratedColumn<int>(
    'row_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _baseVersionMeta = const VerificationMeta(
    'baseVersion',
  );
  @override
  late final GeneratedColumn<int> baseVersion = GeneratedColumn<int>(
    'base_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _attemptCountMeta = const VerificationMeta(
    'attemptCount',
  );
  @override
  late final GeneratedColumn<int> attemptCount = GeneratedColumn<int>(
    'attempt_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextRetryAtMeta = const VerificationMeta(
    'nextRetryAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextRetryAt = GeneratedColumn<DateTime>(
    'next_retry_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _conflictServerJsonMeta =
      const VerificationMeta('conflictServerJson');
  @override
  late final GeneratedColumn<String> conflictServerJson =
      GeneratedColumn<String>(
        'conflict_server_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    farmerId,
    cooperativeId,
    cropId,
    quantityKg,
    enteredQuantity,
    enteredUnit,
    harvestedAt,
    availableFrom,
    condition,
    remarks,
    clientCreatedAt,
    clientUpdatedAt,
    serverReceivedAt,
    rowVersion,
    deletedAt,
    createdBy,
    updatedAt,
    syncStatus,
    baseVersion,
    attemptCount,
    nextRetryAt,
    lastError,
    isDeleted,
    conflictServerJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'harvest_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<HarvestRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('farmer_id')) {
      context.handle(
        _farmerIdMeta,
        farmerId.isAcceptableOrUnknown(data['farmer_id']!, _farmerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_farmerIdMeta);
    }
    if (data.containsKey('cooperative_id')) {
      context.handle(
        _cooperativeIdMeta,
        cooperativeId.isAcceptableOrUnknown(
          data['cooperative_id']!,
          _cooperativeIdMeta,
        ),
      );
    }
    if (data.containsKey('crop_id')) {
      context.handle(
        _cropIdMeta,
        cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cropIdMeta);
    }
    if (data.containsKey('quantity_kg')) {
      context.handle(
        _quantityKgMeta,
        quantityKg.isAcceptableOrUnknown(data['quantity_kg']!, _quantityKgMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityKgMeta);
    }
    if (data.containsKey('entered_quantity')) {
      context.handle(
        _enteredQuantityMeta,
        enteredQuantity.isAcceptableOrUnknown(
          data['entered_quantity']!,
          _enteredQuantityMeta,
        ),
      );
    }
    if (data.containsKey('entered_unit')) {
      context.handle(
        _enteredUnitMeta,
        enteredUnit.isAcceptableOrUnknown(
          data['entered_unit']!,
          _enteredUnitMeta,
        ),
      );
    }
    if (data.containsKey('harvested_at')) {
      context.handle(
        _harvestedAtMeta,
        harvestedAt.isAcceptableOrUnknown(
          data['harvested_at']!,
          _harvestedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_harvestedAtMeta);
    }
    if (data.containsKey('available_from')) {
      context.handle(
        _availableFromMeta,
        availableFrom.isAcceptableOrUnknown(
          data['available_from']!,
          _availableFromMeta,
        ),
      );
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    } else if (isInserting) {
      context.missing(_conditionMeta);
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    if (data.containsKey('client_created_at')) {
      context.handle(
        _clientCreatedAtMeta,
        clientCreatedAt.isAcceptableOrUnknown(
          data['client_created_at']!,
          _clientCreatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clientCreatedAtMeta);
    }
    if (data.containsKey('client_updated_at')) {
      context.handle(
        _clientUpdatedAtMeta,
        clientUpdatedAt.isAcceptableOrUnknown(
          data['client_updated_at']!,
          _clientUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clientUpdatedAtMeta);
    }
    if (data.containsKey('server_received_at')) {
      context.handle(
        _serverReceivedAtMeta,
        serverReceivedAt.isAcceptableOrUnknown(
          data['server_received_at']!,
          _serverReceivedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serverReceivedAtMeta);
    }
    if (data.containsKey('row_version')) {
      context.handle(
        _rowVersionMeta,
        rowVersion.isAcceptableOrUnknown(data['row_version']!, _rowVersionMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('base_version')) {
      context.handle(
        _baseVersionMeta,
        baseVersion.isAcceptableOrUnknown(
          data['base_version']!,
          _baseVersionMeta,
        ),
      );
    }
    if (data.containsKey('attempt_count')) {
      context.handle(
        _attemptCountMeta,
        attemptCount.isAcceptableOrUnknown(
          data['attempt_count']!,
          _attemptCountMeta,
        ),
      );
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
        _nextRetryAtMeta,
        nextRetryAt.isAcceptableOrUnknown(
          data['next_retry_at']!,
          _nextRetryAtMeta,
        ),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('conflict_server_json')) {
      context.handle(
        _conflictServerJsonMeta,
        conflictServerJson.isAcceptableOrUnknown(
          data['conflict_server_json']!,
          _conflictServerJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HarvestRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HarvestRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      farmerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}farmer_id'],
      )!,
      cooperativeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cooperative_id'],
      ),
      cropId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_id'],
      )!,
      quantityKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity_kg'],
      )!,
      enteredQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}entered_quantity'],
      ),
      enteredUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entered_unit'],
      ),
      harvestedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}harvested_at'],
      )!,
      availableFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}available_from'],
      ),
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      )!,
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
      clientCreatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}client_created_at'],
      )!,
      clientUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}client_updated_at'],
      )!,
      serverReceivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}server_received_at'],
      )!,
      rowVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}row_version'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      baseVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_version'],
      )!,
      attemptCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempt_count'],
      )!,
      nextRetryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_retry_at'],
      ),
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      conflictServerJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conflict_server_json'],
      ),
    );
  }

  @override
  $HarvestRecordsTable createAlias(String alias) {
    return $HarvestRecordsTable(attachedDatabase, alias);
  }
}

class HarvestRecord extends DataClass implements Insertable<HarvestRecord> {
  final String id;
  final String farmerId;
  final String? cooperativeId;
  final String cropId;
  final double quantityKg;
  final double? enteredQuantity;
  final String? enteredUnit;
  final DateTime harvestedAt;
  final DateTime? availableFrom;
  final String condition;
  final String? remarks;
  final DateTime clientCreatedAt;
  final DateTime clientUpdatedAt;
  final DateTime serverReceivedAt;
  final int rowVersion;
  final DateTime? deletedAt;
  final String? createdBy;
  final DateTime updatedAt;
  final String syncStatus;
  final int baseVersion;
  final int attemptCount;
  final DateTime? nextRetryAt;
  final String? lastError;
  final bool isDeleted;
  final String? conflictServerJson;
  const HarvestRecord({
    required this.id,
    required this.farmerId,
    this.cooperativeId,
    required this.cropId,
    required this.quantityKg,
    this.enteredQuantity,
    this.enteredUnit,
    required this.harvestedAt,
    this.availableFrom,
    required this.condition,
    this.remarks,
    required this.clientCreatedAt,
    required this.clientUpdatedAt,
    required this.serverReceivedAt,
    required this.rowVersion,
    this.deletedAt,
    this.createdBy,
    required this.updatedAt,
    required this.syncStatus,
    required this.baseVersion,
    required this.attemptCount,
    this.nextRetryAt,
    this.lastError,
    required this.isDeleted,
    this.conflictServerJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['farmer_id'] = Variable<String>(farmerId);
    if (!nullToAbsent || cooperativeId != null) {
      map['cooperative_id'] = Variable<String>(cooperativeId);
    }
    map['crop_id'] = Variable<String>(cropId);
    map['quantity_kg'] = Variable<double>(quantityKg);
    if (!nullToAbsent || enteredQuantity != null) {
      map['entered_quantity'] = Variable<double>(enteredQuantity);
    }
    if (!nullToAbsent || enteredUnit != null) {
      map['entered_unit'] = Variable<String>(enteredUnit);
    }
    map['harvested_at'] = Variable<DateTime>(harvestedAt);
    if (!nullToAbsent || availableFrom != null) {
      map['available_from'] = Variable<DateTime>(availableFrom);
    }
    map['condition'] = Variable<String>(condition);
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    map['client_created_at'] = Variable<DateTime>(clientCreatedAt);
    map['client_updated_at'] = Variable<DateTime>(clientUpdatedAt);
    map['server_received_at'] = Variable<DateTime>(serverReceivedAt);
    map['row_version'] = Variable<int>(rowVersion);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    map['base_version'] = Variable<int>(baseVersion);
    map['attempt_count'] = Variable<int>(attemptCount);
    if (!nullToAbsent || nextRetryAt != null) {
      map['next_retry_at'] = Variable<DateTime>(nextRetryAt);
    }
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || conflictServerJson != null) {
      map['conflict_server_json'] = Variable<String>(conflictServerJson);
    }
    return map;
  }

  HarvestRecordsCompanion toCompanion(bool nullToAbsent) {
    return HarvestRecordsCompanion(
      id: Value(id),
      farmerId: Value(farmerId),
      cooperativeId: cooperativeId == null && nullToAbsent
          ? const Value.absent()
          : Value(cooperativeId),
      cropId: Value(cropId),
      quantityKg: Value(quantityKg),
      enteredQuantity: enteredQuantity == null && nullToAbsent
          ? const Value.absent()
          : Value(enteredQuantity),
      enteredUnit: enteredUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(enteredUnit),
      harvestedAt: Value(harvestedAt),
      availableFrom: availableFrom == null && nullToAbsent
          ? const Value.absent()
          : Value(availableFrom),
      condition: Value(condition),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      clientCreatedAt: Value(clientCreatedAt),
      clientUpdatedAt: Value(clientUpdatedAt),
      serverReceivedAt: Value(serverReceivedAt),
      rowVersion: Value(rowVersion),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      baseVersion: Value(baseVersion),
      attemptCount: Value(attemptCount),
      nextRetryAt: nextRetryAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRetryAt),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      isDeleted: Value(isDeleted),
      conflictServerJson: conflictServerJson == null && nullToAbsent
          ? const Value.absent()
          : Value(conflictServerJson),
    );
  }

  factory HarvestRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HarvestRecord(
      id: serializer.fromJson<String>(json['id']),
      farmerId: serializer.fromJson<String>(json['farmerId']),
      cooperativeId: serializer.fromJson<String?>(json['cooperativeId']),
      cropId: serializer.fromJson<String>(json['cropId']),
      quantityKg: serializer.fromJson<double>(json['quantityKg']),
      enteredQuantity: serializer.fromJson<double?>(json['enteredQuantity']),
      enteredUnit: serializer.fromJson<String?>(json['enteredUnit']),
      harvestedAt: serializer.fromJson<DateTime>(json['harvestedAt']),
      availableFrom: serializer.fromJson<DateTime?>(json['availableFrom']),
      condition: serializer.fromJson<String>(json['condition']),
      remarks: serializer.fromJson<String?>(json['remarks']),
      clientCreatedAt: serializer.fromJson<DateTime>(json['clientCreatedAt']),
      clientUpdatedAt: serializer.fromJson<DateTime>(json['clientUpdatedAt']),
      serverReceivedAt: serializer.fromJson<DateTime>(json['serverReceivedAt']),
      rowVersion: serializer.fromJson<int>(json['rowVersion']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      baseVersion: serializer.fromJson<int>(json['baseVersion']),
      attemptCount: serializer.fromJson<int>(json['attemptCount']),
      nextRetryAt: serializer.fromJson<DateTime?>(json['nextRetryAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      conflictServerJson: serializer.fromJson<String?>(
        json['conflictServerJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'farmerId': serializer.toJson<String>(farmerId),
      'cooperativeId': serializer.toJson<String?>(cooperativeId),
      'cropId': serializer.toJson<String>(cropId),
      'quantityKg': serializer.toJson<double>(quantityKg),
      'enteredQuantity': serializer.toJson<double?>(enteredQuantity),
      'enteredUnit': serializer.toJson<String?>(enteredUnit),
      'harvestedAt': serializer.toJson<DateTime>(harvestedAt),
      'availableFrom': serializer.toJson<DateTime?>(availableFrom),
      'condition': serializer.toJson<String>(condition),
      'remarks': serializer.toJson<String?>(remarks),
      'clientCreatedAt': serializer.toJson<DateTime>(clientCreatedAt),
      'clientUpdatedAt': serializer.toJson<DateTime>(clientUpdatedAt),
      'serverReceivedAt': serializer.toJson<DateTime>(serverReceivedAt),
      'rowVersion': serializer.toJson<int>(rowVersion),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'baseVersion': serializer.toJson<int>(baseVersion),
      'attemptCount': serializer.toJson<int>(attemptCount),
      'nextRetryAt': serializer.toJson<DateTime?>(nextRetryAt),
      'lastError': serializer.toJson<String?>(lastError),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'conflictServerJson': serializer.toJson<String?>(conflictServerJson),
    };
  }

  HarvestRecord copyWith({
    String? id,
    String? farmerId,
    Value<String?> cooperativeId = const Value.absent(),
    String? cropId,
    double? quantityKg,
    Value<double?> enteredQuantity = const Value.absent(),
    Value<String?> enteredUnit = const Value.absent(),
    DateTime? harvestedAt,
    Value<DateTime?> availableFrom = const Value.absent(),
    String? condition,
    Value<String?> remarks = const Value.absent(),
    DateTime? clientCreatedAt,
    DateTime? clientUpdatedAt,
    DateTime? serverReceivedAt,
    int? rowVersion,
    Value<DateTime?> deletedAt = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? updatedAt,
    String? syncStatus,
    int? baseVersion,
    int? attemptCount,
    Value<DateTime?> nextRetryAt = const Value.absent(),
    Value<String?> lastError = const Value.absent(),
    bool? isDeleted,
    Value<String?> conflictServerJson = const Value.absent(),
  }) => HarvestRecord(
    id: id ?? this.id,
    farmerId: farmerId ?? this.farmerId,
    cooperativeId: cooperativeId.present
        ? cooperativeId.value
        : this.cooperativeId,
    cropId: cropId ?? this.cropId,
    quantityKg: quantityKg ?? this.quantityKg,
    enteredQuantity: enteredQuantity.present
        ? enteredQuantity.value
        : this.enteredQuantity,
    enteredUnit: enteredUnit.present ? enteredUnit.value : this.enteredUnit,
    harvestedAt: harvestedAt ?? this.harvestedAt,
    availableFrom: availableFrom.present
        ? availableFrom.value
        : this.availableFrom,
    condition: condition ?? this.condition,
    remarks: remarks.present ? remarks.value : this.remarks,
    clientCreatedAt: clientCreatedAt ?? this.clientCreatedAt,
    clientUpdatedAt: clientUpdatedAt ?? this.clientUpdatedAt,
    serverReceivedAt: serverReceivedAt ?? this.serverReceivedAt,
    rowVersion: rowVersion ?? this.rowVersion,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    baseVersion: baseVersion ?? this.baseVersion,
    attemptCount: attemptCount ?? this.attemptCount,
    nextRetryAt: nextRetryAt.present ? nextRetryAt.value : this.nextRetryAt,
    lastError: lastError.present ? lastError.value : this.lastError,
    isDeleted: isDeleted ?? this.isDeleted,
    conflictServerJson: conflictServerJson.present
        ? conflictServerJson.value
        : this.conflictServerJson,
  );
  HarvestRecord copyWithCompanion(HarvestRecordsCompanion data) {
    return HarvestRecord(
      id: data.id.present ? data.id.value : this.id,
      farmerId: data.farmerId.present ? data.farmerId.value : this.farmerId,
      cooperativeId: data.cooperativeId.present
          ? data.cooperativeId.value
          : this.cooperativeId,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      quantityKg: data.quantityKg.present
          ? data.quantityKg.value
          : this.quantityKg,
      enteredQuantity: data.enteredQuantity.present
          ? data.enteredQuantity.value
          : this.enteredQuantity,
      enteredUnit: data.enteredUnit.present
          ? data.enteredUnit.value
          : this.enteredUnit,
      harvestedAt: data.harvestedAt.present
          ? data.harvestedAt.value
          : this.harvestedAt,
      availableFrom: data.availableFrom.present
          ? data.availableFrom.value
          : this.availableFrom,
      condition: data.condition.present ? data.condition.value : this.condition,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      clientCreatedAt: data.clientCreatedAt.present
          ? data.clientCreatedAt.value
          : this.clientCreatedAt,
      clientUpdatedAt: data.clientUpdatedAt.present
          ? data.clientUpdatedAt.value
          : this.clientUpdatedAt,
      serverReceivedAt: data.serverReceivedAt.present
          ? data.serverReceivedAt.value
          : this.serverReceivedAt,
      rowVersion: data.rowVersion.present
          ? data.rowVersion.value
          : this.rowVersion,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      baseVersion: data.baseVersion.present
          ? data.baseVersion.value
          : this.baseVersion,
      attemptCount: data.attemptCount.present
          ? data.attemptCount.value
          : this.attemptCount,
      nextRetryAt: data.nextRetryAt.present
          ? data.nextRetryAt.value
          : this.nextRetryAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      conflictServerJson: data.conflictServerJson.present
          ? data.conflictServerJson.value
          : this.conflictServerJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HarvestRecord(')
          ..write('id: $id, ')
          ..write('farmerId: $farmerId, ')
          ..write('cooperativeId: $cooperativeId, ')
          ..write('cropId: $cropId, ')
          ..write('quantityKg: $quantityKg, ')
          ..write('enteredQuantity: $enteredQuantity, ')
          ..write('enteredUnit: $enteredUnit, ')
          ..write('harvestedAt: $harvestedAt, ')
          ..write('availableFrom: $availableFrom, ')
          ..write('condition: $condition, ')
          ..write('remarks: $remarks, ')
          ..write('clientCreatedAt: $clientCreatedAt, ')
          ..write('clientUpdatedAt: $clientUpdatedAt, ')
          ..write('serverReceivedAt: $serverReceivedAt, ')
          ..write('rowVersion: $rowVersion, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('baseVersion: $baseVersion, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('lastError: $lastError, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('conflictServerJson: $conflictServerJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    farmerId,
    cooperativeId,
    cropId,
    quantityKg,
    enteredQuantity,
    enteredUnit,
    harvestedAt,
    availableFrom,
    condition,
    remarks,
    clientCreatedAt,
    clientUpdatedAt,
    serverReceivedAt,
    rowVersion,
    deletedAt,
    createdBy,
    updatedAt,
    syncStatus,
    baseVersion,
    attemptCount,
    nextRetryAt,
    lastError,
    isDeleted,
    conflictServerJson,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HarvestRecord &&
          other.id == this.id &&
          other.farmerId == this.farmerId &&
          other.cooperativeId == this.cooperativeId &&
          other.cropId == this.cropId &&
          other.quantityKg == this.quantityKg &&
          other.enteredQuantity == this.enteredQuantity &&
          other.enteredUnit == this.enteredUnit &&
          other.harvestedAt == this.harvestedAt &&
          other.availableFrom == this.availableFrom &&
          other.condition == this.condition &&
          other.remarks == this.remarks &&
          other.clientCreatedAt == this.clientCreatedAt &&
          other.clientUpdatedAt == this.clientUpdatedAt &&
          other.serverReceivedAt == this.serverReceivedAt &&
          other.rowVersion == this.rowVersion &&
          other.deletedAt == this.deletedAt &&
          other.createdBy == this.createdBy &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.baseVersion == this.baseVersion &&
          other.attemptCount == this.attemptCount &&
          other.nextRetryAt == this.nextRetryAt &&
          other.lastError == this.lastError &&
          other.isDeleted == this.isDeleted &&
          other.conflictServerJson == this.conflictServerJson);
}

class HarvestRecordsCompanion extends UpdateCompanion<HarvestRecord> {
  final Value<String> id;
  final Value<String> farmerId;
  final Value<String?> cooperativeId;
  final Value<String> cropId;
  final Value<double> quantityKg;
  final Value<double?> enteredQuantity;
  final Value<String?> enteredUnit;
  final Value<DateTime> harvestedAt;
  final Value<DateTime?> availableFrom;
  final Value<String> condition;
  final Value<String?> remarks;
  final Value<DateTime> clientCreatedAt;
  final Value<DateTime> clientUpdatedAt;
  final Value<DateTime> serverReceivedAt;
  final Value<int> rowVersion;
  final Value<DateTime?> deletedAt;
  final Value<String?> createdBy;
  final Value<DateTime> updatedAt;
  final Value<String> syncStatus;
  final Value<int> baseVersion;
  final Value<int> attemptCount;
  final Value<DateTime?> nextRetryAt;
  final Value<String?> lastError;
  final Value<bool> isDeleted;
  final Value<String?> conflictServerJson;
  final Value<int> rowid;
  const HarvestRecordsCompanion({
    this.id = const Value.absent(),
    this.farmerId = const Value.absent(),
    this.cooperativeId = const Value.absent(),
    this.cropId = const Value.absent(),
    this.quantityKg = const Value.absent(),
    this.enteredQuantity = const Value.absent(),
    this.enteredUnit = const Value.absent(),
    this.harvestedAt = const Value.absent(),
    this.availableFrom = const Value.absent(),
    this.condition = const Value.absent(),
    this.remarks = const Value.absent(),
    this.clientCreatedAt = const Value.absent(),
    this.clientUpdatedAt = const Value.absent(),
    this.serverReceivedAt = const Value.absent(),
    this.rowVersion = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.baseVersion = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.conflictServerJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HarvestRecordsCompanion.insert({
    required String id,
    required String farmerId,
    this.cooperativeId = const Value.absent(),
    required String cropId,
    required double quantityKg,
    this.enteredQuantity = const Value.absent(),
    this.enteredUnit = const Value.absent(),
    required DateTime harvestedAt,
    this.availableFrom = const Value.absent(),
    required String condition,
    this.remarks = const Value.absent(),
    required DateTime clientCreatedAt,
    required DateTime clientUpdatedAt,
    required DateTime serverReceivedAt,
    this.rowVersion = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.baseVersion = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.conflictServerJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       farmerId = Value(farmerId),
       cropId = Value(cropId),
       quantityKg = Value(quantityKg),
       harvestedAt = Value(harvestedAt),
       condition = Value(condition),
       clientCreatedAt = Value(clientCreatedAt),
       clientUpdatedAt = Value(clientUpdatedAt),
       serverReceivedAt = Value(serverReceivedAt),
       updatedAt = Value(updatedAt);
  static Insertable<HarvestRecord> custom({
    Expression<String>? id,
    Expression<String>? farmerId,
    Expression<String>? cooperativeId,
    Expression<String>? cropId,
    Expression<double>? quantityKg,
    Expression<double>? enteredQuantity,
    Expression<String>? enteredUnit,
    Expression<DateTime>? harvestedAt,
    Expression<DateTime>? availableFrom,
    Expression<String>? condition,
    Expression<String>? remarks,
    Expression<DateTime>? clientCreatedAt,
    Expression<DateTime>? clientUpdatedAt,
    Expression<DateTime>? serverReceivedAt,
    Expression<int>? rowVersion,
    Expression<DateTime>? deletedAt,
    Expression<String>? createdBy,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? baseVersion,
    Expression<int>? attemptCount,
    Expression<DateTime>? nextRetryAt,
    Expression<String>? lastError,
    Expression<bool>? isDeleted,
    Expression<String>? conflictServerJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (farmerId != null) 'farmer_id': farmerId,
      if (cooperativeId != null) 'cooperative_id': cooperativeId,
      if (cropId != null) 'crop_id': cropId,
      if (quantityKg != null) 'quantity_kg': quantityKg,
      if (enteredQuantity != null) 'entered_quantity': enteredQuantity,
      if (enteredUnit != null) 'entered_unit': enteredUnit,
      if (harvestedAt != null) 'harvested_at': harvestedAt,
      if (availableFrom != null) 'available_from': availableFrom,
      if (condition != null) 'condition': condition,
      if (remarks != null) 'remarks': remarks,
      if (clientCreatedAt != null) 'client_created_at': clientCreatedAt,
      if (clientUpdatedAt != null) 'client_updated_at': clientUpdatedAt,
      if (serverReceivedAt != null) 'server_received_at': serverReceivedAt,
      if (rowVersion != null) 'row_version': rowVersion,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (baseVersion != null) 'base_version': baseVersion,
      if (attemptCount != null) 'attempt_count': attemptCount,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
      if (lastError != null) 'last_error': lastError,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (conflictServerJson != null)
        'conflict_server_json': conflictServerJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HarvestRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? farmerId,
    Value<String?>? cooperativeId,
    Value<String>? cropId,
    Value<double>? quantityKg,
    Value<double?>? enteredQuantity,
    Value<String?>? enteredUnit,
    Value<DateTime>? harvestedAt,
    Value<DateTime?>? availableFrom,
    Value<String>? condition,
    Value<String?>? remarks,
    Value<DateTime>? clientCreatedAt,
    Value<DateTime>? clientUpdatedAt,
    Value<DateTime>? serverReceivedAt,
    Value<int>? rowVersion,
    Value<DateTime?>? deletedAt,
    Value<String?>? createdBy,
    Value<DateTime>? updatedAt,
    Value<String>? syncStatus,
    Value<int>? baseVersion,
    Value<int>? attemptCount,
    Value<DateTime?>? nextRetryAt,
    Value<String?>? lastError,
    Value<bool>? isDeleted,
    Value<String?>? conflictServerJson,
    Value<int>? rowid,
  }) {
    return HarvestRecordsCompanion(
      id: id ?? this.id,
      farmerId: farmerId ?? this.farmerId,
      cooperativeId: cooperativeId ?? this.cooperativeId,
      cropId: cropId ?? this.cropId,
      quantityKg: quantityKg ?? this.quantityKg,
      enteredQuantity: enteredQuantity ?? this.enteredQuantity,
      enteredUnit: enteredUnit ?? this.enteredUnit,
      harvestedAt: harvestedAt ?? this.harvestedAt,
      availableFrom: availableFrom ?? this.availableFrom,
      condition: condition ?? this.condition,
      remarks: remarks ?? this.remarks,
      clientCreatedAt: clientCreatedAt ?? this.clientCreatedAt,
      clientUpdatedAt: clientUpdatedAt ?? this.clientUpdatedAt,
      serverReceivedAt: serverReceivedAt ?? this.serverReceivedAt,
      rowVersion: rowVersion ?? this.rowVersion,
      deletedAt: deletedAt ?? this.deletedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      baseVersion: baseVersion ?? this.baseVersion,
      attemptCount: attemptCount ?? this.attemptCount,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      lastError: lastError ?? this.lastError,
      isDeleted: isDeleted ?? this.isDeleted,
      conflictServerJson: conflictServerJson ?? this.conflictServerJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (farmerId.present) {
      map['farmer_id'] = Variable<String>(farmerId.value);
    }
    if (cooperativeId.present) {
      map['cooperative_id'] = Variable<String>(cooperativeId.value);
    }
    if (cropId.present) {
      map['crop_id'] = Variable<String>(cropId.value);
    }
    if (quantityKg.present) {
      map['quantity_kg'] = Variable<double>(quantityKg.value);
    }
    if (enteredQuantity.present) {
      map['entered_quantity'] = Variable<double>(enteredQuantity.value);
    }
    if (enteredUnit.present) {
      map['entered_unit'] = Variable<String>(enteredUnit.value);
    }
    if (harvestedAt.present) {
      map['harvested_at'] = Variable<DateTime>(harvestedAt.value);
    }
    if (availableFrom.present) {
      map['available_from'] = Variable<DateTime>(availableFrom.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (clientCreatedAt.present) {
      map['client_created_at'] = Variable<DateTime>(clientCreatedAt.value);
    }
    if (clientUpdatedAt.present) {
      map['client_updated_at'] = Variable<DateTime>(clientUpdatedAt.value);
    }
    if (serverReceivedAt.present) {
      map['server_received_at'] = Variable<DateTime>(serverReceivedAt.value);
    }
    if (rowVersion.present) {
      map['row_version'] = Variable<int>(rowVersion.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (baseVersion.present) {
      map['base_version'] = Variable<int>(baseVersion.value);
    }
    if (attemptCount.present) {
      map['attempt_count'] = Variable<int>(attemptCount.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<DateTime>(nextRetryAt.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (conflictServerJson.present) {
      map['conflict_server_json'] = Variable<String>(conflictServerJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HarvestRecordsCompanion(')
          ..write('id: $id, ')
          ..write('farmerId: $farmerId, ')
          ..write('cooperativeId: $cooperativeId, ')
          ..write('cropId: $cropId, ')
          ..write('quantityKg: $quantityKg, ')
          ..write('enteredQuantity: $enteredQuantity, ')
          ..write('enteredUnit: $enteredUnit, ')
          ..write('harvestedAt: $harvestedAt, ')
          ..write('availableFrom: $availableFrom, ')
          ..write('condition: $condition, ')
          ..write('remarks: $remarks, ')
          ..write('clientCreatedAt: $clientCreatedAt, ')
          ..write('clientUpdatedAt: $clientUpdatedAt, ')
          ..write('serverReceivedAt: $serverReceivedAt, ')
          ..write('rowVersion: $rowVersion, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('baseVersion: $baseVersion, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('lastError: $lastError, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('conflictServerJson: $conflictServerJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CropsTable extends Crops with TableInfo<$CropsTable, Crop> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameFilMeta = const VerificationMeta(
    'nameFil',
  );
  @override
  late final GeneratedColumn<String> nameFil = GeneratedColumn<String>(
    'name_fil',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameEn,
    nameFil,
    category,
    isActive,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crops';
  @override
  VerificationContext validateIntegrity(
    Insertable<Crop> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('name_fil')) {
      context.handle(
        _nameFilMeta,
        nameFil.isAcceptableOrUnknown(data['name_fil']!, _nameFilMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Crop map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Crop(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      nameFil: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_fil'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CropsTable createAlias(String alias) {
    return $CropsTable(attachedDatabase, alias);
  }
}

class Crop extends DataClass implements Insertable<Crop> {
  final String id;
  final String nameEn;
  final String? nameFil;
  final String category;
  final bool isActive;
  final DateTime updatedAt;
  const Crop({
    required this.id,
    required this.nameEn,
    this.nameFil,
    required this.category,
    required this.isActive,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name_en'] = Variable<String>(nameEn);
    if (!nullToAbsent || nameFil != null) {
      map['name_fil'] = Variable<String>(nameFil);
    }
    map['category'] = Variable<String>(category);
    map['is_active'] = Variable<bool>(isActive);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CropsCompanion toCompanion(bool nullToAbsent) {
    return CropsCompanion(
      id: Value(id),
      nameEn: Value(nameEn),
      nameFil: nameFil == null && nullToAbsent
          ? const Value.absent()
          : Value(nameFil),
      category: Value(category),
      isActive: Value(isActive),
      updatedAt: Value(updatedAt),
    );
  }

  factory Crop.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Crop(
      id: serializer.fromJson<String>(json['id']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      nameFil: serializer.fromJson<String?>(json['nameFil']),
      category: serializer.fromJson<String>(json['category']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nameEn': serializer.toJson<String>(nameEn),
      'nameFil': serializer.toJson<String?>(nameFil),
      'category': serializer.toJson<String>(category),
      'isActive': serializer.toJson<bool>(isActive),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Crop copyWith({
    String? id,
    String? nameEn,
    Value<String?> nameFil = const Value.absent(),
    String? category,
    bool? isActive,
    DateTime? updatedAt,
  }) => Crop(
    id: id ?? this.id,
    nameEn: nameEn ?? this.nameEn,
    nameFil: nameFil.present ? nameFil.value : this.nameFil,
    category: category ?? this.category,
    isActive: isActive ?? this.isActive,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Crop copyWithCompanion(CropsCompanion data) {
    return Crop(
      id: data.id.present ? data.id.value : this.id,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameFil: data.nameFil.present ? data.nameFil.value : this.nameFil,
      category: data.category.present ? data.category.value : this.category,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Crop(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameFil: $nameFil, ')
          ..write('category: $category, ')
          ..write('isActive: $isActive, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nameEn, nameFil, category, isActive, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Crop &&
          other.id == this.id &&
          other.nameEn == this.nameEn &&
          other.nameFil == this.nameFil &&
          other.category == this.category &&
          other.isActive == this.isActive &&
          other.updatedAt == this.updatedAt);
}

class CropsCompanion extends UpdateCompanion<Crop> {
  final Value<String> id;
  final Value<String> nameEn;
  final Value<String?> nameFil;
  final Value<String> category;
  final Value<bool> isActive;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CropsCompanion({
    this.id = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameFil = const Value.absent(),
    this.category = const Value.absent(),
    this.isActive = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CropsCompanion.insert({
    required String id,
    required String nameEn,
    this.nameFil = const Value.absent(),
    required String category,
    this.isActive = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nameEn = Value(nameEn),
       category = Value(category),
       updatedAt = Value(updatedAt);
  static Insertable<Crop> custom({
    Expression<String>? id,
    Expression<String>? nameEn,
    Expression<String>? nameFil,
    Expression<String>? category,
    Expression<bool>? isActive,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameEn != null) 'name_en': nameEn,
      if (nameFil != null) 'name_fil': nameFil,
      if (category != null) 'category': category,
      if (isActive != null) 'is_active': isActive,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CropsCompanion copyWith({
    Value<String>? id,
    Value<String>? nameEn,
    Value<String?>? nameFil,
    Value<String>? category,
    Value<bool>? isActive,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CropsCompanion(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameFil: nameFil ?? this.nameFil,
      category: category ?? this.category,
      isActive: isActive ?? this.isActive,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (nameFil.present) {
      map['name_fil'] = Variable<String>(nameFil.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropsCompanion(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameFil: $nameFil, ')
          ..write('category: $category, ')
          ..write('isActive: $isActive, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CropUnitConversionsTable extends CropUnitConversions
    with TableInfo<$CropUnitConversionsTable, CropUnitConversion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropUnitConversionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<String> cropId = GeneratedColumn<String>(
    'crop_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitNameMeta = const VerificationMeta(
    'unitName',
  );
  @override
  late final GeneratedColumn<String> unitName = GeneratedColumn<String>(
    'unit_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kgPerUnitMeta = const VerificationMeta(
    'kgPerUnit',
  );
  @override
  late final GeneratedColumn<double> kgPerUnit = GeneratedColumn<double>(
    'kg_per_unit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, cropId, unitName, kgPerUnit];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crop_unit_conversions';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropUnitConversion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('crop_id')) {
      context.handle(
        _cropIdMeta,
        cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cropIdMeta);
    }
    if (data.containsKey('unit_name')) {
      context.handle(
        _unitNameMeta,
        unitName.isAcceptableOrUnknown(data['unit_name']!, _unitNameMeta),
      );
    } else if (isInserting) {
      context.missing(_unitNameMeta);
    }
    if (data.containsKey('kg_per_unit')) {
      context.handle(
        _kgPerUnitMeta,
        kgPerUnit.isAcceptableOrUnknown(data['kg_per_unit']!, _kgPerUnitMeta),
      );
    } else if (isInserting) {
      context.missing(_kgPerUnitMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CropUnitConversion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropUnitConversion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cropId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_id'],
      )!,
      unitName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_name'],
      )!,
      kgPerUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kg_per_unit'],
      )!,
    );
  }

  @override
  $CropUnitConversionsTable createAlias(String alias) {
    return $CropUnitConversionsTable(attachedDatabase, alias);
  }
}

class CropUnitConversion extends DataClass
    implements Insertable<CropUnitConversion> {
  final String id;
  final String cropId;
  final String unitName;
  final double kgPerUnit;
  const CropUnitConversion({
    required this.id,
    required this.cropId,
    required this.unitName,
    required this.kgPerUnit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['crop_id'] = Variable<String>(cropId);
    map['unit_name'] = Variable<String>(unitName);
    map['kg_per_unit'] = Variable<double>(kgPerUnit);
    return map;
  }

  CropUnitConversionsCompanion toCompanion(bool nullToAbsent) {
    return CropUnitConversionsCompanion(
      id: Value(id),
      cropId: Value(cropId),
      unitName: Value(unitName),
      kgPerUnit: Value(kgPerUnit),
    );
  }

  factory CropUnitConversion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropUnitConversion(
      id: serializer.fromJson<String>(json['id']),
      cropId: serializer.fromJson<String>(json['cropId']),
      unitName: serializer.fromJson<String>(json['unitName']),
      kgPerUnit: serializer.fromJson<double>(json['kgPerUnit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cropId': serializer.toJson<String>(cropId),
      'unitName': serializer.toJson<String>(unitName),
      'kgPerUnit': serializer.toJson<double>(kgPerUnit),
    };
  }

  CropUnitConversion copyWith({
    String? id,
    String? cropId,
    String? unitName,
    double? kgPerUnit,
  }) => CropUnitConversion(
    id: id ?? this.id,
    cropId: cropId ?? this.cropId,
    unitName: unitName ?? this.unitName,
    kgPerUnit: kgPerUnit ?? this.kgPerUnit,
  );
  CropUnitConversion copyWithCompanion(CropUnitConversionsCompanion data) {
    return CropUnitConversion(
      id: data.id.present ? data.id.value : this.id,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      unitName: data.unitName.present ? data.unitName.value : this.unitName,
      kgPerUnit: data.kgPerUnit.present ? data.kgPerUnit.value : this.kgPerUnit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropUnitConversion(')
          ..write('id: $id, ')
          ..write('cropId: $cropId, ')
          ..write('unitName: $unitName, ')
          ..write('kgPerUnit: $kgPerUnit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, cropId, unitName, kgPerUnit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropUnitConversion &&
          other.id == this.id &&
          other.cropId == this.cropId &&
          other.unitName == this.unitName &&
          other.kgPerUnit == this.kgPerUnit);
}

class CropUnitConversionsCompanion extends UpdateCompanion<CropUnitConversion> {
  final Value<String> id;
  final Value<String> cropId;
  final Value<String> unitName;
  final Value<double> kgPerUnit;
  final Value<int> rowid;
  const CropUnitConversionsCompanion({
    this.id = const Value.absent(),
    this.cropId = const Value.absent(),
    this.unitName = const Value.absent(),
    this.kgPerUnit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CropUnitConversionsCompanion.insert({
    required String id,
    required String cropId,
    required String unitName,
    required double kgPerUnit,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cropId = Value(cropId),
       unitName = Value(unitName),
       kgPerUnit = Value(kgPerUnit);
  static Insertable<CropUnitConversion> custom({
    Expression<String>? id,
    Expression<String>? cropId,
    Expression<String>? unitName,
    Expression<double>? kgPerUnit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cropId != null) 'crop_id': cropId,
      if (unitName != null) 'unit_name': unitName,
      if (kgPerUnit != null) 'kg_per_unit': kgPerUnit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CropUnitConversionsCompanion copyWith({
    Value<String>? id,
    Value<String>? cropId,
    Value<String>? unitName,
    Value<double>? kgPerUnit,
    Value<int>? rowid,
  }) {
    return CropUnitConversionsCompanion(
      id: id ?? this.id,
      cropId: cropId ?? this.cropId,
      unitName: unitName ?? this.unitName,
      kgPerUnit: kgPerUnit ?? this.kgPerUnit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cropId.present) {
      map['crop_id'] = Variable<String>(cropId.value);
    }
    if (unitName.present) {
      map['unit_name'] = Variable<String>(unitName.value);
    }
    if (kgPerUnit.present) {
      map['kg_per_unit'] = Variable<double>(kgPerUnit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropUnitConversionsCompanion(')
          ..write('id: $id, ')
          ..write('cropId: $cropId, ')
          ..write('unitName: $unitName, ')
          ..write('kgPerUnit: $kgPerUnit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncMetaTable extends SyncMeta
    with TableInfo<$SyncMetaTable, SyncMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncMetaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SyncMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncMetaData(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      ),
    );
  }

  @override
  $SyncMetaTable createAlias(String alias) {
    return $SyncMetaTable(attachedDatabase, alias);
  }
}

class SyncMetaData extends DataClass implements Insertable<SyncMetaData> {
  final String key;
  final String? value;
  const SyncMetaData({required this.key, this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<String>(value);
    }
    return map;
  }

  SyncMetaCompanion toCompanion(bool nullToAbsent) {
    return SyncMetaCompanion(
      key: Value(key),
      value: value == null && nullToAbsent
          ? const Value.absent()
          : Value(value),
    );
  }

  factory SyncMetaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncMetaData(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String?>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String?>(value),
    };
  }

  SyncMetaData copyWith({
    String? key,
    Value<String?> value = const Value.absent(),
  }) => SyncMetaData(
    key: key ?? this.key,
    value: value.present ? value.value : this.value,
  );
  SyncMetaData copyWithCompanion(SyncMetaCompanion data) {
    return SyncMetaData(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetaData(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncMetaData &&
          other.key == this.key &&
          other.value == this.value);
}

class SyncMetaCompanion extends UpdateCompanion<SyncMetaData> {
  final Value<String> key;
  final Value<String?> value;
  final Value<int> rowid;
  const SyncMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncMetaCompanion.insert({
    required String key,
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : key = Value(key);
  static Insertable<SyncMetaData> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncMetaCompanion copyWith({
    Value<String>? key,
    Value<String?>? value,
    Value<int>? rowid,
  }) {
    return SyncMetaCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncLogsTable extends SyncLogs with TableInfo<$SyncLogsTable, SyncLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemsSentMeta = const VerificationMeta(
    'itemsSent',
  );
  @override
  late final GeneratedColumn<int> itemsSent = GeneratedColumn<int>(
    'items_sent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appliedMeta = const VerificationMeta(
    'applied',
  );
  @override
  late final GeneratedColumn<int> applied = GeneratedColumn<int>(
    'applied',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _duplicateMeta = const VerificationMeta(
    'duplicate',
  );
  @override
  late final GeneratedColumn<int> duplicate = GeneratedColumn<int>(
    'duplicate',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conflictMeta = const VerificationMeta(
    'conflict',
  );
  @override
  late final GeneratedColumn<int> conflict = GeneratedColumn<int>(
    'conflict',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rejectedMeta = const VerificationMeta(
    'rejected',
  );
  @override
  late final GeneratedColumn<int> rejected = GeneratedColumn<int>(
    'rejected',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _failedMeta = const VerificationMeta('failed');
  @override
  late final GeneratedColumn<int> failed = GeneratedColumn<int>(
    'failed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startedAt,
    itemsSent,
    applied,
    duplicate,
    conflict,
    rejected,
    failed,
    durationMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('items_sent')) {
      context.handle(
        _itemsSentMeta,
        itemsSent.isAcceptableOrUnknown(data['items_sent']!, _itemsSentMeta),
      );
    } else if (isInserting) {
      context.missing(_itemsSentMeta);
    }
    if (data.containsKey('applied')) {
      context.handle(
        _appliedMeta,
        applied.isAcceptableOrUnknown(data['applied']!, _appliedMeta),
      );
    } else if (isInserting) {
      context.missing(_appliedMeta);
    }
    if (data.containsKey('duplicate')) {
      context.handle(
        _duplicateMeta,
        duplicate.isAcceptableOrUnknown(data['duplicate']!, _duplicateMeta),
      );
    } else if (isInserting) {
      context.missing(_duplicateMeta);
    }
    if (data.containsKey('conflict')) {
      context.handle(
        _conflictMeta,
        conflict.isAcceptableOrUnknown(data['conflict']!, _conflictMeta),
      );
    } else if (isInserting) {
      context.missing(_conflictMeta);
    }
    if (data.containsKey('rejected')) {
      context.handle(
        _rejectedMeta,
        rejected.isAcceptableOrUnknown(data['rejected']!, _rejectedMeta),
      );
    } else if (isInserting) {
      context.missing(_rejectedMeta);
    }
    if (data.containsKey('failed')) {
      context.handle(
        _failedMeta,
        failed.isAcceptableOrUnknown(data['failed']!, _failedMeta),
      );
    } else if (isInserting) {
      context.missing(_failedMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      itemsSent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}items_sent'],
      )!,
      applied: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}applied'],
      )!,
      duplicate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duplicate'],
      )!,
      conflict: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conflict'],
      )!,
      rejected: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rejected'],
      )!,
      failed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}failed'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      )!,
    );
  }

  @override
  $SyncLogsTable createAlias(String alias) {
    return $SyncLogsTable(attachedDatabase, alias);
  }
}

class SyncLog extends DataClass implements Insertable<SyncLog> {
  final int id;
  final DateTime startedAt;
  final int itemsSent;
  final int applied;
  final int duplicate;
  final int conflict;
  final int rejected;
  final int failed;
  final int durationMs;
  const SyncLog({
    required this.id,
    required this.startedAt,
    required this.itemsSent,
    required this.applied,
    required this.duplicate,
    required this.conflict,
    required this.rejected,
    required this.failed,
    required this.durationMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['items_sent'] = Variable<int>(itemsSent);
    map['applied'] = Variable<int>(applied);
    map['duplicate'] = Variable<int>(duplicate);
    map['conflict'] = Variable<int>(conflict);
    map['rejected'] = Variable<int>(rejected);
    map['failed'] = Variable<int>(failed);
    map['duration_ms'] = Variable<int>(durationMs);
    return map;
  }

  SyncLogsCompanion toCompanion(bool nullToAbsent) {
    return SyncLogsCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      itemsSent: Value(itemsSent),
      applied: Value(applied),
      duplicate: Value(duplicate),
      conflict: Value(conflict),
      rejected: Value(rejected),
      failed: Value(failed),
      durationMs: Value(durationMs),
    );
  }

  factory SyncLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncLog(
      id: serializer.fromJson<int>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      itemsSent: serializer.fromJson<int>(json['itemsSent']),
      applied: serializer.fromJson<int>(json['applied']),
      duplicate: serializer.fromJson<int>(json['duplicate']),
      conflict: serializer.fromJson<int>(json['conflict']),
      rejected: serializer.fromJson<int>(json['rejected']),
      failed: serializer.fromJson<int>(json['failed']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'itemsSent': serializer.toJson<int>(itemsSent),
      'applied': serializer.toJson<int>(applied),
      'duplicate': serializer.toJson<int>(duplicate),
      'conflict': serializer.toJson<int>(conflict),
      'rejected': serializer.toJson<int>(rejected),
      'failed': serializer.toJson<int>(failed),
      'durationMs': serializer.toJson<int>(durationMs),
    };
  }

  SyncLog copyWith({
    int? id,
    DateTime? startedAt,
    int? itemsSent,
    int? applied,
    int? duplicate,
    int? conflict,
    int? rejected,
    int? failed,
    int? durationMs,
  }) => SyncLog(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    itemsSent: itemsSent ?? this.itemsSent,
    applied: applied ?? this.applied,
    duplicate: duplicate ?? this.duplicate,
    conflict: conflict ?? this.conflict,
    rejected: rejected ?? this.rejected,
    failed: failed ?? this.failed,
    durationMs: durationMs ?? this.durationMs,
  );
  SyncLog copyWithCompanion(SyncLogsCompanion data) {
    return SyncLog(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      itemsSent: data.itemsSent.present ? data.itemsSent.value : this.itemsSent,
      applied: data.applied.present ? data.applied.value : this.applied,
      duplicate: data.duplicate.present ? data.duplicate.value : this.duplicate,
      conflict: data.conflict.present ? data.conflict.value : this.conflict,
      rejected: data.rejected.present ? data.rejected.value : this.rejected,
      failed: data.failed.present ? data.failed.value : this.failed,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncLog(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('itemsSent: $itemsSent, ')
          ..write('applied: $applied, ')
          ..write('duplicate: $duplicate, ')
          ..write('conflict: $conflict, ')
          ..write('rejected: $rejected, ')
          ..write('failed: $failed, ')
          ..write('durationMs: $durationMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startedAt,
    itemsSent,
    applied,
    duplicate,
    conflict,
    rejected,
    failed,
    durationMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncLog &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.itemsSent == this.itemsSent &&
          other.applied == this.applied &&
          other.duplicate == this.duplicate &&
          other.conflict == this.conflict &&
          other.rejected == this.rejected &&
          other.failed == this.failed &&
          other.durationMs == this.durationMs);
}

class SyncLogsCompanion extends UpdateCompanion<SyncLog> {
  final Value<int> id;
  final Value<DateTime> startedAt;
  final Value<int> itemsSent;
  final Value<int> applied;
  final Value<int> duplicate;
  final Value<int> conflict;
  final Value<int> rejected;
  final Value<int> failed;
  final Value<int> durationMs;
  const SyncLogsCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.itemsSent = const Value.absent(),
    this.applied = const Value.absent(),
    this.duplicate = const Value.absent(),
    this.conflict = const Value.absent(),
    this.rejected = const Value.absent(),
    this.failed = const Value.absent(),
    this.durationMs = const Value.absent(),
  });
  SyncLogsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startedAt,
    required int itemsSent,
    required int applied,
    required int duplicate,
    required int conflict,
    required int rejected,
    required int failed,
    required int durationMs,
  }) : startedAt = Value(startedAt),
       itemsSent = Value(itemsSent),
       applied = Value(applied),
       duplicate = Value(duplicate),
       conflict = Value(conflict),
       rejected = Value(rejected),
       failed = Value(failed),
       durationMs = Value(durationMs);
  static Insertable<SyncLog> custom({
    Expression<int>? id,
    Expression<DateTime>? startedAt,
    Expression<int>? itemsSent,
    Expression<int>? applied,
    Expression<int>? duplicate,
    Expression<int>? conflict,
    Expression<int>? rejected,
    Expression<int>? failed,
    Expression<int>? durationMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (itemsSent != null) 'items_sent': itemsSent,
      if (applied != null) 'applied': applied,
      if (duplicate != null) 'duplicate': duplicate,
      if (conflict != null) 'conflict': conflict,
      if (rejected != null) 'rejected': rejected,
      if (failed != null) 'failed': failed,
      if (durationMs != null) 'duration_ms': durationMs,
    });
  }

  SyncLogsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startedAt,
    Value<int>? itemsSent,
    Value<int>? applied,
    Value<int>? duplicate,
    Value<int>? conflict,
    Value<int>? rejected,
    Value<int>? failed,
    Value<int>? durationMs,
  }) {
    return SyncLogsCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      itemsSent: itemsSent ?? this.itemsSent,
      applied: applied ?? this.applied,
      duplicate: duplicate ?? this.duplicate,
      conflict: conflict ?? this.conflict,
      rejected: rejected ?? this.rejected,
      failed: failed ?? this.failed,
      durationMs: durationMs ?? this.durationMs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (itemsSent.present) {
      map['items_sent'] = Variable<int>(itemsSent.value);
    }
    if (applied.present) {
      map['applied'] = Variable<int>(applied.value);
    }
    if (duplicate.present) {
      map['duplicate'] = Variable<int>(duplicate.value);
    }
    if (conflict.present) {
      map['conflict'] = Variable<int>(conflict.value);
    }
    if (rejected.present) {
      map['rejected'] = Variable<int>(rejected.value);
    }
    if (failed.present) {
      map['failed'] = Variable<int>(failed.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncLogsCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('itemsSent: $itemsSent, ')
          ..write('applied: $applied, ')
          ..write('duplicate: $duplicate, ')
          ..write('conflict: $conflict, ')
          ..write('rejected: $rejected, ')
          ..write('failed: $failed, ')
          ..write('durationMs: $durationMs')
          ..write(')'))
        .toString();
  }
}

class $ProfileCacheTable extends ProfileCache
    with TableInfo<$ProfileCacheTable, ProfileCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfileCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _verificationStatusMeta =
      const VerificationMeta('verificationStatus');
  @override
  late final GeneratedColumn<String> verificationStatus =
      GeneratedColumn<String>(
        'verification_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _cachedAtMeta = const VerificationMeta(
    'cachedAt',
  );
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
    'cached_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    fullName,
    role,
    verificationStatus,
    cachedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profile_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfileCacheData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('verification_status')) {
      context.handle(
        _verificationStatusMeta,
        verificationStatus.isAcceptableOrUnknown(
          data['verification_status']!,
          _verificationStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_verificationStatusMeta);
    }
    if (data.containsKey('cached_at')) {
      context.handle(
        _cachedAtMeta,
        cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  ProfileCacheData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileCacheData(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      verificationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verification_status'],
      )!,
      cachedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cached_at'],
      )!,
    );
  }

  @override
  $ProfileCacheTable createAlias(String alias) {
    return $ProfileCacheTable(attachedDatabase, alias);
  }
}

class ProfileCacheData extends DataClass
    implements Insertable<ProfileCacheData> {
  final String userId;
  final String fullName;
  final String role;
  final String verificationStatus;
  final DateTime cachedAt;
  const ProfileCacheData({
    required this.userId,
    required this.fullName,
    required this.role,
    required this.verificationStatus,
    required this.cachedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['full_name'] = Variable<String>(fullName);
    map['role'] = Variable<String>(role);
    map['verification_status'] = Variable<String>(verificationStatus);
    map['cached_at'] = Variable<DateTime>(cachedAt);
    return map;
  }

  ProfileCacheCompanion toCompanion(bool nullToAbsent) {
    return ProfileCacheCompanion(
      userId: Value(userId),
      fullName: Value(fullName),
      role: Value(role),
      verificationStatus: Value(verificationStatus),
      cachedAt: Value(cachedAt),
    );
  }

  factory ProfileCacheData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileCacheData(
      userId: serializer.fromJson<String>(json['userId']),
      fullName: serializer.fromJson<String>(json['fullName']),
      role: serializer.fromJson<String>(json['role']),
      verificationStatus: serializer.fromJson<String>(
        json['verificationStatus'],
      ),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'fullName': serializer.toJson<String>(fullName),
      'role': serializer.toJson<String>(role),
      'verificationStatus': serializer.toJson<String>(verificationStatus),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
    };
  }

  ProfileCacheData copyWith({
    String? userId,
    String? fullName,
    String? role,
    String? verificationStatus,
    DateTime? cachedAt,
  }) => ProfileCacheData(
    userId: userId ?? this.userId,
    fullName: fullName ?? this.fullName,
    role: role ?? this.role,
    verificationStatus: verificationStatus ?? this.verificationStatus,
    cachedAt: cachedAt ?? this.cachedAt,
  );
  ProfileCacheData copyWithCompanion(ProfileCacheCompanion data) {
    return ProfileCacheData(
      userId: data.userId.present ? data.userId.value : this.userId,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      role: data.role.present ? data.role.value : this.role,
      verificationStatus: data.verificationStatus.present
          ? data.verificationStatus.value
          : this.verificationStatus,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileCacheData(')
          ..write('userId: $userId, ')
          ..write('fullName: $fullName, ')
          ..write('role: $role, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(userId, fullName, role, verificationStatus, cachedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileCacheData &&
          other.userId == this.userId &&
          other.fullName == this.fullName &&
          other.role == this.role &&
          other.verificationStatus == this.verificationStatus &&
          other.cachedAt == this.cachedAt);
}

class ProfileCacheCompanion extends UpdateCompanion<ProfileCacheData> {
  final Value<String> userId;
  final Value<String> fullName;
  final Value<String> role;
  final Value<String> verificationStatus;
  final Value<DateTime> cachedAt;
  final Value<int> rowid;
  const ProfileCacheCompanion({
    this.userId = const Value.absent(),
    this.fullName = const Value.absent(),
    this.role = const Value.absent(),
    this.verificationStatus = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfileCacheCompanion.insert({
    required String userId,
    required String fullName,
    required String role,
    required String verificationStatus,
    required DateTime cachedAt,
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       fullName = Value(fullName),
       role = Value(role),
       verificationStatus = Value(verificationStatus),
       cachedAt = Value(cachedAt);
  static Insertable<ProfileCacheData> custom({
    Expression<String>? userId,
    Expression<String>? fullName,
    Expression<String>? role,
    Expression<String>? verificationStatus,
    Expression<DateTime>? cachedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (fullName != null) 'full_name': fullName,
      if (role != null) 'role': role,
      if (verificationStatus != null) 'verification_status': verificationStatus,
      if (cachedAt != null) 'cached_at': cachedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfileCacheCompanion copyWith({
    Value<String>? userId,
    Value<String>? fullName,
    Value<String>? role,
    Value<String>? verificationStatus,
    Value<DateTime>? cachedAt,
    Value<int>? rowid,
  }) {
    return ProfileCacheCompanion(
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      role: role ?? this.role,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      cachedAt: cachedAt ?? this.cachedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (verificationStatus.present) {
      map['verification_status'] = Variable<String>(verificationStatus.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfileCacheCompanion(')
          ..write('userId: $userId, ')
          ..write('fullName: $fullName, ')
          ..write('role: $role, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MembershipCacheTable extends MembershipCache
    with TableInfo<$MembershipCacheTable, MembershipCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MembershipCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cooperativeIdMeta = const VerificationMeta(
    'cooperativeId',
  );
  @override
  late final GeneratedColumn<String> cooperativeId = GeneratedColumn<String>(
    'cooperative_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cooperativeNameMeta = const VerificationMeta(
    'cooperativeName',
  );
  @override
  late final GeneratedColumn<String> cooperativeName = GeneratedColumn<String>(
    'cooperative_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _membershipRoleMeta = const VerificationMeta(
    'membershipRole',
  );
  @override
  late final GeneratedColumn<String> membershipRole = GeneratedColumn<String>(
    'membership_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cachedAtMeta = const VerificationMeta(
    'cachedAt',
  );
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
    'cached_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    cooperativeId,
    cooperativeName,
    membershipRole,
    status,
    cachedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'membership_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<MembershipCacheData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('cooperative_id')) {
      context.handle(
        _cooperativeIdMeta,
        cooperativeId.isAcceptableOrUnknown(
          data['cooperative_id']!,
          _cooperativeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cooperativeIdMeta);
    }
    if (data.containsKey('cooperative_name')) {
      context.handle(
        _cooperativeNameMeta,
        cooperativeName.isAcceptableOrUnknown(
          data['cooperative_name']!,
          _cooperativeNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cooperativeNameMeta);
    }
    if (data.containsKey('membership_role')) {
      context.handle(
        _membershipRoleMeta,
        membershipRole.isAcceptableOrUnknown(
          data['membership_role']!,
          _membershipRoleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_membershipRoleMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('cached_at')) {
      context.handle(
        _cachedAtMeta,
        cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cooperativeId};
  @override
  MembershipCacheData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MembershipCacheData(
      cooperativeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cooperative_id'],
      )!,
      cooperativeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cooperative_name'],
      )!,
      membershipRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}membership_role'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      cachedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cached_at'],
      )!,
    );
  }

  @override
  $MembershipCacheTable createAlias(String alias) {
    return $MembershipCacheTable(attachedDatabase, alias);
  }
}

class MembershipCacheData extends DataClass
    implements Insertable<MembershipCacheData> {
  final String cooperativeId;
  final String cooperativeName;
  final String membershipRole;
  final String status;
  final DateTime cachedAt;
  const MembershipCacheData({
    required this.cooperativeId,
    required this.cooperativeName,
    required this.membershipRole,
    required this.status,
    required this.cachedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['cooperative_id'] = Variable<String>(cooperativeId);
    map['cooperative_name'] = Variable<String>(cooperativeName);
    map['membership_role'] = Variable<String>(membershipRole);
    map['status'] = Variable<String>(status);
    map['cached_at'] = Variable<DateTime>(cachedAt);
    return map;
  }

  MembershipCacheCompanion toCompanion(bool nullToAbsent) {
    return MembershipCacheCompanion(
      cooperativeId: Value(cooperativeId),
      cooperativeName: Value(cooperativeName),
      membershipRole: Value(membershipRole),
      status: Value(status),
      cachedAt: Value(cachedAt),
    );
  }

  factory MembershipCacheData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MembershipCacheData(
      cooperativeId: serializer.fromJson<String>(json['cooperativeId']),
      cooperativeName: serializer.fromJson<String>(json['cooperativeName']),
      membershipRole: serializer.fromJson<String>(json['membershipRole']),
      status: serializer.fromJson<String>(json['status']),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cooperativeId': serializer.toJson<String>(cooperativeId),
      'cooperativeName': serializer.toJson<String>(cooperativeName),
      'membershipRole': serializer.toJson<String>(membershipRole),
      'status': serializer.toJson<String>(status),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
    };
  }

  MembershipCacheData copyWith({
    String? cooperativeId,
    String? cooperativeName,
    String? membershipRole,
    String? status,
    DateTime? cachedAt,
  }) => MembershipCacheData(
    cooperativeId: cooperativeId ?? this.cooperativeId,
    cooperativeName: cooperativeName ?? this.cooperativeName,
    membershipRole: membershipRole ?? this.membershipRole,
    status: status ?? this.status,
    cachedAt: cachedAt ?? this.cachedAt,
  );
  MembershipCacheData copyWithCompanion(MembershipCacheCompanion data) {
    return MembershipCacheData(
      cooperativeId: data.cooperativeId.present
          ? data.cooperativeId.value
          : this.cooperativeId,
      cooperativeName: data.cooperativeName.present
          ? data.cooperativeName.value
          : this.cooperativeName,
      membershipRole: data.membershipRole.present
          ? data.membershipRole.value
          : this.membershipRole,
      status: data.status.present ? data.status.value : this.status,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MembershipCacheData(')
          ..write('cooperativeId: $cooperativeId, ')
          ..write('cooperativeName: $cooperativeName, ')
          ..write('membershipRole: $membershipRole, ')
          ..write('status: $status, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    cooperativeId,
    cooperativeName,
    membershipRole,
    status,
    cachedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MembershipCacheData &&
          other.cooperativeId == this.cooperativeId &&
          other.cooperativeName == this.cooperativeName &&
          other.membershipRole == this.membershipRole &&
          other.status == this.status &&
          other.cachedAt == this.cachedAt);
}

class MembershipCacheCompanion extends UpdateCompanion<MembershipCacheData> {
  final Value<String> cooperativeId;
  final Value<String> cooperativeName;
  final Value<String> membershipRole;
  final Value<String> status;
  final Value<DateTime> cachedAt;
  final Value<int> rowid;
  const MembershipCacheCompanion({
    this.cooperativeId = const Value.absent(),
    this.cooperativeName = const Value.absent(),
    this.membershipRole = const Value.absent(),
    this.status = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MembershipCacheCompanion.insert({
    required String cooperativeId,
    required String cooperativeName,
    required String membershipRole,
    required String status,
    required DateTime cachedAt,
    this.rowid = const Value.absent(),
  }) : cooperativeId = Value(cooperativeId),
       cooperativeName = Value(cooperativeName),
       membershipRole = Value(membershipRole),
       status = Value(status),
       cachedAt = Value(cachedAt);
  static Insertable<MembershipCacheData> custom({
    Expression<String>? cooperativeId,
    Expression<String>? cooperativeName,
    Expression<String>? membershipRole,
    Expression<String>? status,
    Expression<DateTime>? cachedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cooperativeId != null) 'cooperative_id': cooperativeId,
      if (cooperativeName != null) 'cooperative_name': cooperativeName,
      if (membershipRole != null) 'membership_role': membershipRole,
      if (status != null) 'status': status,
      if (cachedAt != null) 'cached_at': cachedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MembershipCacheCompanion copyWith({
    Value<String>? cooperativeId,
    Value<String>? cooperativeName,
    Value<String>? membershipRole,
    Value<String>? status,
    Value<DateTime>? cachedAt,
    Value<int>? rowid,
  }) {
    return MembershipCacheCompanion(
      cooperativeId: cooperativeId ?? this.cooperativeId,
      cooperativeName: cooperativeName ?? this.cooperativeName,
      membershipRole: membershipRole ?? this.membershipRole,
      status: status ?? this.status,
      cachedAt: cachedAt ?? this.cachedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cooperativeId.present) {
      map['cooperative_id'] = Variable<String>(cooperativeId.value);
    }
    if (cooperativeName.present) {
      map['cooperative_name'] = Variable<String>(cooperativeName.value);
    }
    if (membershipRole.present) {
      map['membership_role'] = Variable<String>(membershipRole.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MembershipCacheCompanion(')
          ..write('cooperativeId: $cooperativeId, ')
          ..write('cooperativeName: $cooperativeName, ')
          ..write('membershipRole: $membershipRole, ')
          ..write('status: $status, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $HarvestRecordsTable harvestRecords = $HarvestRecordsTable(this);
  late final $CropsTable crops = $CropsTable(this);
  late final $CropUnitConversionsTable cropUnitConversions =
      $CropUnitConversionsTable(this);
  late final $SyncMetaTable syncMeta = $SyncMetaTable(this);
  late final $SyncLogsTable syncLogs = $SyncLogsTable(this);
  late final $ProfileCacheTable profileCache = $ProfileCacheTable(this);
  late final $MembershipCacheTable membershipCache = $MembershipCacheTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    harvestRecords,
    crops,
    cropUnitConversions,
    syncMeta,
    syncLogs,
    profileCache,
    membershipCache,
  ];
}

typedef $$HarvestRecordsTableCreateCompanionBuilder =
    HarvestRecordsCompanion Function({
      required String id,
      required String farmerId,
      Value<String?> cooperativeId,
      required String cropId,
      required double quantityKg,
      Value<double?> enteredQuantity,
      Value<String?> enteredUnit,
      required DateTime harvestedAt,
      Value<DateTime?> availableFrom,
      required String condition,
      Value<String?> remarks,
      required DateTime clientCreatedAt,
      required DateTime clientUpdatedAt,
      required DateTime serverReceivedAt,
      Value<int> rowVersion,
      Value<DateTime?> deletedAt,
      Value<String?> createdBy,
      required DateTime updatedAt,
      Value<String> syncStatus,
      Value<int> baseVersion,
      Value<int> attemptCount,
      Value<DateTime?> nextRetryAt,
      Value<String?> lastError,
      Value<bool> isDeleted,
      Value<String?> conflictServerJson,
      Value<int> rowid,
    });
typedef $$HarvestRecordsTableUpdateCompanionBuilder =
    HarvestRecordsCompanion Function({
      Value<String> id,
      Value<String> farmerId,
      Value<String?> cooperativeId,
      Value<String> cropId,
      Value<double> quantityKg,
      Value<double?> enteredQuantity,
      Value<String?> enteredUnit,
      Value<DateTime> harvestedAt,
      Value<DateTime?> availableFrom,
      Value<String> condition,
      Value<String?> remarks,
      Value<DateTime> clientCreatedAt,
      Value<DateTime> clientUpdatedAt,
      Value<DateTime> serverReceivedAt,
      Value<int> rowVersion,
      Value<DateTime?> deletedAt,
      Value<String?> createdBy,
      Value<DateTime> updatedAt,
      Value<String> syncStatus,
      Value<int> baseVersion,
      Value<int> attemptCount,
      Value<DateTime?> nextRetryAt,
      Value<String?> lastError,
      Value<bool> isDeleted,
      Value<String?> conflictServerJson,
      Value<int> rowid,
    });

class $$HarvestRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $HarvestRecordsTable> {
  $$HarvestRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get farmerId => $composableBuilder(
    column: $table.farmerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cooperativeId => $composableBuilder(
    column: $table.cooperativeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get enteredQuantity => $composableBuilder(
    column: $table.enteredQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get enteredUnit => $composableBuilder(
    column: $table.enteredUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get harvestedAt => $composableBuilder(
    column: $table.harvestedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get availableFrom => $composableBuilder(
    column: $table.availableFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get clientCreatedAt => $composableBuilder(
    column: $table.clientCreatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get clientUpdatedAt => $composableBuilder(
    column: $table.clientUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get serverReceivedAt => $composableBuilder(
    column: $table.serverReceivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rowVersion => $composableBuilder(
    column: $table.rowVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conflictServerJson => $composableBuilder(
    column: $table.conflictServerJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HarvestRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $HarvestRecordsTable> {
  $$HarvestRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get farmerId => $composableBuilder(
    column: $table.farmerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cooperativeId => $composableBuilder(
    column: $table.cooperativeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get enteredQuantity => $composableBuilder(
    column: $table.enteredQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get enteredUnit => $composableBuilder(
    column: $table.enteredUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get harvestedAt => $composableBuilder(
    column: $table.harvestedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get availableFrom => $composableBuilder(
    column: $table.availableFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get clientCreatedAt => $composableBuilder(
    column: $table.clientCreatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get clientUpdatedAt => $composableBuilder(
    column: $table.clientUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get serverReceivedAt => $composableBuilder(
    column: $table.serverReceivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rowVersion => $composableBuilder(
    column: $table.rowVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conflictServerJson => $composableBuilder(
    column: $table.conflictServerJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HarvestRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HarvestRecordsTable> {
  $$HarvestRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get farmerId =>
      $composableBuilder(column: $table.farmerId, builder: (column) => column);

  GeneratedColumn<String> get cooperativeId => $composableBuilder(
    column: $table.cooperativeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cropId =>
      $composableBuilder(column: $table.cropId, builder: (column) => column);

  GeneratedColumn<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get enteredQuantity => $composableBuilder(
    column: $table.enteredQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get enteredUnit => $composableBuilder(
    column: $table.enteredUnit,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get harvestedAt => $composableBuilder(
    column: $table.harvestedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get availableFrom => $composableBuilder(
    column: $table.availableFrom,
    builder: (column) => column,
  );

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<DateTime> get clientCreatedAt => $composableBuilder(
    column: $table.clientCreatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get clientUpdatedAt => $composableBuilder(
    column: $table.clientUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get serverReceivedAt => $composableBuilder(
    column: $table.serverReceivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rowVersion => $composableBuilder(
    column: $table.rowVersion,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get conflictServerJson => $composableBuilder(
    column: $table.conflictServerJson,
    builder: (column) => column,
  );
}

class $$HarvestRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HarvestRecordsTable,
          HarvestRecord,
          $$HarvestRecordsTableFilterComposer,
          $$HarvestRecordsTableOrderingComposer,
          $$HarvestRecordsTableAnnotationComposer,
          $$HarvestRecordsTableCreateCompanionBuilder,
          $$HarvestRecordsTableUpdateCompanionBuilder,
          (
            HarvestRecord,
            BaseReferences<_$AppDatabase, $HarvestRecordsTable, HarvestRecord>,
          ),
          HarvestRecord,
          PrefetchHooks Function()
        > {
  $$HarvestRecordsTableTableManager(
    _$AppDatabase db,
    $HarvestRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HarvestRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HarvestRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HarvestRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> farmerId = const Value.absent(),
                Value<String?> cooperativeId = const Value.absent(),
                Value<String> cropId = const Value.absent(),
                Value<double> quantityKg = const Value.absent(),
                Value<double?> enteredQuantity = const Value.absent(),
                Value<String?> enteredUnit = const Value.absent(),
                Value<DateTime> harvestedAt = const Value.absent(),
                Value<DateTime?> availableFrom = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> clientCreatedAt = const Value.absent(),
                Value<DateTime> clientUpdatedAt = const Value.absent(),
                Value<DateTime> serverReceivedAt = const Value.absent(),
                Value<int> rowVersion = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> baseVersion = const Value.absent(),
                Value<int> attemptCount = const Value.absent(),
                Value<DateTime?> nextRetryAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> conflictServerJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HarvestRecordsCompanion(
                id: id,
                farmerId: farmerId,
                cooperativeId: cooperativeId,
                cropId: cropId,
                quantityKg: quantityKg,
                enteredQuantity: enteredQuantity,
                enteredUnit: enteredUnit,
                harvestedAt: harvestedAt,
                availableFrom: availableFrom,
                condition: condition,
                remarks: remarks,
                clientCreatedAt: clientCreatedAt,
                clientUpdatedAt: clientUpdatedAt,
                serverReceivedAt: serverReceivedAt,
                rowVersion: rowVersion,
                deletedAt: deletedAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                baseVersion: baseVersion,
                attemptCount: attemptCount,
                nextRetryAt: nextRetryAt,
                lastError: lastError,
                isDeleted: isDeleted,
                conflictServerJson: conflictServerJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String farmerId,
                Value<String?> cooperativeId = const Value.absent(),
                required String cropId,
                required double quantityKg,
                Value<double?> enteredQuantity = const Value.absent(),
                Value<String?> enteredUnit = const Value.absent(),
                required DateTime harvestedAt,
                Value<DateTime?> availableFrom = const Value.absent(),
                required String condition,
                Value<String?> remarks = const Value.absent(),
                required DateTime clientCreatedAt,
                required DateTime clientUpdatedAt,
                required DateTime serverReceivedAt,
                Value<int> rowVersion = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime updatedAt,
                Value<String> syncStatus = const Value.absent(),
                Value<int> baseVersion = const Value.absent(),
                Value<int> attemptCount = const Value.absent(),
                Value<DateTime?> nextRetryAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> conflictServerJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HarvestRecordsCompanion.insert(
                id: id,
                farmerId: farmerId,
                cooperativeId: cooperativeId,
                cropId: cropId,
                quantityKg: quantityKg,
                enteredQuantity: enteredQuantity,
                enteredUnit: enteredUnit,
                harvestedAt: harvestedAt,
                availableFrom: availableFrom,
                condition: condition,
                remarks: remarks,
                clientCreatedAt: clientCreatedAt,
                clientUpdatedAt: clientUpdatedAt,
                serverReceivedAt: serverReceivedAt,
                rowVersion: rowVersion,
                deletedAt: deletedAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                baseVersion: baseVersion,
                attemptCount: attemptCount,
                nextRetryAt: nextRetryAt,
                lastError: lastError,
                isDeleted: isDeleted,
                conflictServerJson: conflictServerJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HarvestRecordsTable, HarvestRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $HarvestRecordsTable,
                    HarvestRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HarvestRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HarvestRecordsTable,
      HarvestRecord,
      $$HarvestRecordsTableFilterComposer,
      $$HarvestRecordsTableOrderingComposer,
      $$HarvestRecordsTableAnnotationComposer,
      $$HarvestRecordsTableCreateCompanionBuilder,
      $$HarvestRecordsTableUpdateCompanionBuilder,
      (
        HarvestRecord,
        BaseReferences<_$AppDatabase, $HarvestRecordsTable, HarvestRecord>,
      ),
      HarvestRecord,
      PrefetchHooks Function()
    >;
typedef $$CropsTableCreateCompanionBuilder =
    CropsCompanion Function({
      required String id,
      required String nameEn,
      Value<String?> nameFil,
      required String category,
      Value<bool> isActive,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$CropsTableUpdateCompanionBuilder =
    CropsCompanion Function({
      Value<String> id,
      Value<String> nameEn,
      Value<String?> nameFil,
      Value<String> category,
      Value<bool> isActive,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$CropsTableFilterComposer extends Composer<_$AppDatabase, $CropsTable> {
  $$CropsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameFil => $composableBuilder(
    column: $table.nameFil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CropsTableOrderingComposer
    extends Composer<_$AppDatabase, $CropsTable> {
  $$CropsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameFil => $composableBuilder(
    column: $table.nameFil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CropsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CropsTable> {
  $$CropsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameFil =>
      $composableBuilder(column: $table.nameFil, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CropsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CropsTable,
          Crop,
          $$CropsTableFilterComposer,
          $$CropsTableOrderingComposer,
          $$CropsTableAnnotationComposer,
          $$CropsTableCreateCompanionBuilder,
          $$CropsTableUpdateCompanionBuilder,
          (Crop, BaseReferences<_$AppDatabase, $CropsTable, Crop>),
          Crop,
          PrefetchHooks Function()
        > {
  $$CropsTableTableManager(_$AppDatabase db, $CropsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CropsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CropsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String?> nameFil = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CropsCompanion(
                id: id,
                nameEn: nameEn,
                nameFil: nameFil,
                category: category,
                isActive: isActive,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nameEn,
                Value<String?> nameFil = const Value.absent(),
                required String category,
                Value<bool> isActive = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CropsCompanion.insert(
                id: id,
                nameEn: nameEn,
                nameFil: nameFil,
                category: category,
                isActive: isActive,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CropsTable, Crop>(table),
                  BaseReferences<_$AppDatabase, $CropsTable, Crop>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CropsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CropsTable,
      Crop,
      $$CropsTableFilterComposer,
      $$CropsTableOrderingComposer,
      $$CropsTableAnnotationComposer,
      $$CropsTableCreateCompanionBuilder,
      $$CropsTableUpdateCompanionBuilder,
      (Crop, BaseReferences<_$AppDatabase, $CropsTable, Crop>),
      Crop,
      PrefetchHooks Function()
    >;
typedef $$CropUnitConversionsTableCreateCompanionBuilder =
    CropUnitConversionsCompanion Function({
      required String id,
      required String cropId,
      required String unitName,
      required double kgPerUnit,
      Value<int> rowid,
    });
typedef $$CropUnitConversionsTableUpdateCompanionBuilder =
    CropUnitConversionsCompanion Function({
      Value<String> id,
      Value<String> cropId,
      Value<String> unitName,
      Value<double> kgPerUnit,
      Value<int> rowid,
    });

class $$CropUnitConversionsTableFilterComposer
    extends Composer<_$AppDatabase, $CropUnitConversionsTable> {
  $$CropUnitConversionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitName => $composableBuilder(
    column: $table.unitName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kgPerUnit => $composableBuilder(
    column: $table.kgPerUnit,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CropUnitConversionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CropUnitConversionsTable> {
  $$CropUnitConversionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitName => $composableBuilder(
    column: $table.unitName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kgPerUnit => $composableBuilder(
    column: $table.kgPerUnit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CropUnitConversionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CropUnitConversionsTable> {
  $$CropUnitConversionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cropId =>
      $composableBuilder(column: $table.cropId, builder: (column) => column);

  GeneratedColumn<String> get unitName =>
      $composableBuilder(column: $table.unitName, builder: (column) => column);

  GeneratedColumn<double> get kgPerUnit =>
      $composableBuilder(column: $table.kgPerUnit, builder: (column) => column);
}

class $$CropUnitConversionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CropUnitConversionsTable,
          CropUnitConversion,
          $$CropUnitConversionsTableFilterComposer,
          $$CropUnitConversionsTableOrderingComposer,
          $$CropUnitConversionsTableAnnotationComposer,
          $$CropUnitConversionsTableCreateCompanionBuilder,
          $$CropUnitConversionsTableUpdateCompanionBuilder,
          (
            CropUnitConversion,
            BaseReferences<
              _$AppDatabase,
              $CropUnitConversionsTable,
              CropUnitConversion
            >,
          ),
          CropUnitConversion,
          PrefetchHooks Function()
        > {
  $$CropUnitConversionsTableTableManager(
    _$AppDatabase db,
    $CropUnitConversionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropUnitConversionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CropUnitConversionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CropUnitConversionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cropId = const Value.absent(),
                Value<String> unitName = const Value.absent(),
                Value<double> kgPerUnit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CropUnitConversionsCompanion(
                id: id,
                cropId: cropId,
                unitName: unitName,
                kgPerUnit: kgPerUnit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cropId,
                required String unitName,
                required double kgPerUnit,
                Value<int> rowid = const Value.absent(),
              }) => CropUnitConversionsCompanion.insert(
                id: id,
                cropId: cropId,
                unitName: unitName,
                kgPerUnit: kgPerUnit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CropUnitConversionsTable, CropUnitConversion>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $CropUnitConversionsTable,
                    CropUnitConversion
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CropUnitConversionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CropUnitConversionsTable,
      CropUnitConversion,
      $$CropUnitConversionsTableFilterComposer,
      $$CropUnitConversionsTableOrderingComposer,
      $$CropUnitConversionsTableAnnotationComposer,
      $$CropUnitConversionsTableCreateCompanionBuilder,
      $$CropUnitConversionsTableUpdateCompanionBuilder,
      (
        CropUnitConversion,
        BaseReferences<
          _$AppDatabase,
          $CropUnitConversionsTable,
          CropUnitConversion
        >,
      ),
      CropUnitConversion,
      PrefetchHooks Function()
    >;
typedef $$SyncMetaTableCreateCompanionBuilder =
    SyncMetaCompanion Function({
      required String key,
      Value<String?> value,
      Value<int> rowid,
    });
typedef $$SyncMetaTableUpdateCompanionBuilder =
    SyncMetaCompanion Function({
      Value<String> key,
      Value<String?> value,
      Value<int> rowid,
    });

class $$SyncMetaTableFilterComposer
    extends Composer<_$AppDatabase, $SyncMetaTable> {
  $$SyncMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncMetaTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncMetaTable> {
  $$SyncMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncMetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncMetaTable> {
  $$SyncMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SyncMetaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncMetaTable,
          SyncMetaData,
          $$SyncMetaTableFilterComposer,
          $$SyncMetaTableOrderingComposer,
          $$SyncMetaTableAnnotationComposer,
          $$SyncMetaTableCreateCompanionBuilder,
          $$SyncMetaTableUpdateCompanionBuilder,
          (
            SyncMetaData,
            BaseReferences<_$AppDatabase, $SyncMetaTable, SyncMetaData>,
          ),
          SyncMetaData,
          PrefetchHooks Function()
        > {
  $$SyncMetaTableTableManager(_$AppDatabase db, $SyncMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String?> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncMetaCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                Value<String?> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncMetaCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncMetaTable, SyncMetaData>(table),
                  BaseReferences<_$AppDatabase, $SyncMetaTable, SyncMetaData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncMetaTable,
      SyncMetaData,
      $$SyncMetaTableFilterComposer,
      $$SyncMetaTableOrderingComposer,
      $$SyncMetaTableAnnotationComposer,
      $$SyncMetaTableCreateCompanionBuilder,
      $$SyncMetaTableUpdateCompanionBuilder,
      (
        SyncMetaData,
        BaseReferences<_$AppDatabase, $SyncMetaTable, SyncMetaData>,
      ),
      SyncMetaData,
      PrefetchHooks Function()
    >;
typedef $$SyncLogsTableCreateCompanionBuilder =
    SyncLogsCompanion Function({
      Value<int> id,
      required DateTime startedAt,
      required int itemsSent,
      required int applied,
      required int duplicate,
      required int conflict,
      required int rejected,
      required int failed,
      required int durationMs,
    });
typedef $$SyncLogsTableUpdateCompanionBuilder =
    SyncLogsCompanion Function({
      Value<int> id,
      Value<DateTime> startedAt,
      Value<int> itemsSent,
      Value<int> applied,
      Value<int> duplicate,
      Value<int> conflict,
      Value<int> rejected,
      Value<int> failed,
      Value<int> durationMs,
    });

class $$SyncLogsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncLogsTable> {
  $$SyncLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemsSent => $composableBuilder(
    column: $table.itemsSent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get applied => $composableBuilder(
    column: $table.applied,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duplicate => $composableBuilder(
    column: $table.duplicate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conflict => $composableBuilder(
    column: $table.conflict,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rejected => $composableBuilder(
    column: $table.rejected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get failed => $composableBuilder(
    column: $table.failed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncLogsTable> {
  $$SyncLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemsSent => $composableBuilder(
    column: $table.itemsSent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get applied => $composableBuilder(
    column: $table.applied,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duplicate => $composableBuilder(
    column: $table.duplicate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conflict => $composableBuilder(
    column: $table.conflict,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rejected => $composableBuilder(
    column: $table.rejected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get failed => $composableBuilder(
    column: $table.failed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncLogsTable> {
  $$SyncLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get itemsSent =>
      $composableBuilder(column: $table.itemsSent, builder: (column) => column);

  GeneratedColumn<int> get applied =>
      $composableBuilder(column: $table.applied, builder: (column) => column);

  GeneratedColumn<int> get duplicate =>
      $composableBuilder(column: $table.duplicate, builder: (column) => column);

  GeneratedColumn<int> get conflict =>
      $composableBuilder(column: $table.conflict, builder: (column) => column);

  GeneratedColumn<int> get rejected =>
      $composableBuilder(column: $table.rejected, builder: (column) => column);

  GeneratedColumn<int> get failed =>
      $composableBuilder(column: $table.failed, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );
}

class $$SyncLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncLogsTable,
          SyncLog,
          $$SyncLogsTableFilterComposer,
          $$SyncLogsTableOrderingComposer,
          $$SyncLogsTableAnnotationComposer,
          $$SyncLogsTableCreateCompanionBuilder,
          $$SyncLogsTableUpdateCompanionBuilder,
          (SyncLog, BaseReferences<_$AppDatabase, $SyncLogsTable, SyncLog>),
          SyncLog,
          PrefetchHooks Function()
        > {
  $$SyncLogsTableTableManager(_$AppDatabase db, $SyncLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<int> itemsSent = const Value.absent(),
                Value<int> applied = const Value.absent(),
                Value<int> duplicate = const Value.absent(),
                Value<int> conflict = const Value.absent(),
                Value<int> rejected = const Value.absent(),
                Value<int> failed = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
              }) => SyncLogsCompanion(
                id: id,
                startedAt: startedAt,
                itemsSent: itemsSent,
                applied: applied,
                duplicate: duplicate,
                conflict: conflict,
                rejected: rejected,
                failed: failed,
                durationMs: durationMs,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startedAt,
                required int itemsSent,
                required int applied,
                required int duplicate,
                required int conflict,
                required int rejected,
                required int failed,
                required int durationMs,
              }) => SyncLogsCompanion.insert(
                id: id,
                startedAt: startedAt,
                itemsSent: itemsSent,
                applied: applied,
                duplicate: duplicate,
                conflict: conflict,
                rejected: rejected,
                failed: failed,
                durationMs: durationMs,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncLogsTable, SyncLog>(table),
                  BaseReferences<_$AppDatabase, $SyncLogsTable, SyncLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncLogsTable,
      SyncLog,
      $$SyncLogsTableFilterComposer,
      $$SyncLogsTableOrderingComposer,
      $$SyncLogsTableAnnotationComposer,
      $$SyncLogsTableCreateCompanionBuilder,
      $$SyncLogsTableUpdateCompanionBuilder,
      (SyncLog, BaseReferences<_$AppDatabase, $SyncLogsTable, SyncLog>),
      SyncLog,
      PrefetchHooks Function()
    >;
typedef $$ProfileCacheTableCreateCompanionBuilder =
    ProfileCacheCompanion Function({
      required String userId,
      required String fullName,
      required String role,
      required String verificationStatus,
      required DateTime cachedAt,
      Value<int> rowid,
    });
typedef $$ProfileCacheTableUpdateCompanionBuilder =
    ProfileCacheCompanion Function({
      Value<String> userId,
      Value<String> fullName,
      Value<String> role,
      Value<String> verificationStatus,
      Value<DateTime> cachedAt,
      Value<int> rowid,
    });

class $$ProfileCacheTableFilterComposer
    extends Composer<_$AppDatabase, $ProfileCacheTable> {
  $$ProfileCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfileCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfileCacheTable> {
  $$ProfileCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfileCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfileCacheTable> {
  $$ProfileCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);
}

class $$ProfileCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfileCacheTable,
          ProfileCacheData,
          $$ProfileCacheTableFilterComposer,
          $$ProfileCacheTableOrderingComposer,
          $$ProfileCacheTableAnnotationComposer,
          $$ProfileCacheTableCreateCompanionBuilder,
          $$ProfileCacheTableUpdateCompanionBuilder,
          (
            ProfileCacheData,
            BaseReferences<_$AppDatabase, $ProfileCacheTable, ProfileCacheData>,
          ),
          ProfileCacheData,
          PrefetchHooks Function()
        > {
  $$ProfileCacheTableTableManager(_$AppDatabase db, $ProfileCacheTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfileCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfileCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfileCacheTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> verificationStatus = const Value.absent(),
                Value<DateTime> cachedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfileCacheCompanion(
                userId: userId,
                fullName: fullName,
                role: role,
                verificationStatus: verificationStatus,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required String fullName,
                required String role,
                required String verificationStatus,
                required DateTime cachedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProfileCacheCompanion.insert(
                userId: userId,
                fullName: fullName,
                role: role,
                verificationStatus: verificationStatus,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfileCacheTable, ProfileCacheData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProfileCacheTable,
                    ProfileCacheData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfileCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfileCacheTable,
      ProfileCacheData,
      $$ProfileCacheTableFilterComposer,
      $$ProfileCacheTableOrderingComposer,
      $$ProfileCacheTableAnnotationComposer,
      $$ProfileCacheTableCreateCompanionBuilder,
      $$ProfileCacheTableUpdateCompanionBuilder,
      (
        ProfileCacheData,
        BaseReferences<_$AppDatabase, $ProfileCacheTable, ProfileCacheData>,
      ),
      ProfileCacheData,
      PrefetchHooks Function()
    >;
typedef $$MembershipCacheTableCreateCompanionBuilder =
    MembershipCacheCompanion Function({
      required String cooperativeId,
      required String cooperativeName,
      required String membershipRole,
      required String status,
      required DateTime cachedAt,
      Value<int> rowid,
    });
typedef $$MembershipCacheTableUpdateCompanionBuilder =
    MembershipCacheCompanion Function({
      Value<String> cooperativeId,
      Value<String> cooperativeName,
      Value<String> membershipRole,
      Value<String> status,
      Value<DateTime> cachedAt,
      Value<int> rowid,
    });

class $$MembershipCacheTableFilterComposer
    extends Composer<_$AppDatabase, $MembershipCacheTable> {
  $$MembershipCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cooperativeId => $composableBuilder(
    column: $table.cooperativeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cooperativeName => $composableBuilder(
    column: $table.cooperativeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get membershipRole => $composableBuilder(
    column: $table.membershipRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MembershipCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $MembershipCacheTable> {
  $$MembershipCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cooperativeId => $composableBuilder(
    column: $table.cooperativeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cooperativeName => $composableBuilder(
    column: $table.cooperativeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get membershipRole => $composableBuilder(
    column: $table.membershipRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MembershipCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $MembershipCacheTable> {
  $$MembershipCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cooperativeId => $composableBuilder(
    column: $table.cooperativeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cooperativeName => $composableBuilder(
    column: $table.cooperativeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get membershipRole => $composableBuilder(
    column: $table.membershipRole,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);
}

class $$MembershipCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MembershipCacheTable,
          MembershipCacheData,
          $$MembershipCacheTableFilterComposer,
          $$MembershipCacheTableOrderingComposer,
          $$MembershipCacheTableAnnotationComposer,
          $$MembershipCacheTableCreateCompanionBuilder,
          $$MembershipCacheTableUpdateCompanionBuilder,
          (
            MembershipCacheData,
            BaseReferences<
              _$AppDatabase,
              $MembershipCacheTable,
              MembershipCacheData
            >,
          ),
          MembershipCacheData,
          PrefetchHooks Function()
        > {
  $$MembershipCacheTableTableManager(
    _$AppDatabase db,
    $MembershipCacheTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MembershipCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MembershipCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MembershipCacheTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> cooperativeId = const Value.absent(),
                Value<String> cooperativeName = const Value.absent(),
                Value<String> membershipRole = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> cachedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MembershipCacheCompanion(
                cooperativeId: cooperativeId,
                cooperativeName: cooperativeName,
                membershipRole: membershipRole,
                status: status,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String cooperativeId,
                required String cooperativeName,
                required String membershipRole,
                required String status,
                required DateTime cachedAt,
                Value<int> rowid = const Value.absent(),
              }) => MembershipCacheCompanion.insert(
                cooperativeId: cooperativeId,
                cooperativeName: cooperativeName,
                membershipRole: membershipRole,
                status: status,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MembershipCacheTable, MembershipCacheData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $MembershipCacheTable,
                    MembershipCacheData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MembershipCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MembershipCacheTable,
      MembershipCacheData,
      $$MembershipCacheTableFilterComposer,
      $$MembershipCacheTableOrderingComposer,
      $$MembershipCacheTableAnnotationComposer,
      $$MembershipCacheTableCreateCompanionBuilder,
      $$MembershipCacheTableUpdateCompanionBuilder,
      (
        MembershipCacheData,
        BaseReferences<
          _$AppDatabase,
          $MembershipCacheTable,
          MembershipCacheData
        >,
      ),
      MembershipCacheData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$HarvestRecordsTableTableManager get harvestRecords =>
      $$HarvestRecordsTableTableManager(_db, _db.harvestRecords);
  $$CropsTableTableManager get crops =>
      $$CropsTableTableManager(_db, _db.crops);
  $$CropUnitConversionsTableTableManager get cropUnitConversions =>
      $$CropUnitConversionsTableTableManager(_db, _db.cropUnitConversions);
  $$SyncMetaTableTableManager get syncMeta =>
      $$SyncMetaTableTableManager(_db, _db.syncMeta);
  $$SyncLogsTableTableManager get syncLogs =>
      $$SyncLogsTableTableManager(_db, _db.syncLogs);
  $$ProfileCacheTableTableManager get profileCache =>
      $$ProfileCacheTableTableManager(_db, _db.profileCache);
  $$MembershipCacheTableTableManager get membershipCache =>
      $$MembershipCacheTableTableManager(_db, _db.membershipCache);
}
