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
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  );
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
          other.syncStatus == this.syncStatus);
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
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $HarvestRecordsTable harvestRecords = $HarvestRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [harvestRecords];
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

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$HarvestRecordsTableTableManager get harvestRecords =>
      $$HarvestRecordsTableTableManager(_db, _db.harvestRecords);
}
