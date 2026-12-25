import 'package:drift/drift.dart' hide Column;

import 'auth_service.dart' show parseDecimal;
import 'database.dart';

Future<void> cacheCropCatalog({
  required AppDatabase database,
  required List<Map<String, dynamic>> crops,
}) async {
  final parsedCrops = crops.map(_CachedCrop.fromJson).toList(growable: false);

  await database.transaction(() async {
    await database.delete(database.cropUnitConversions).go();
    await database.delete(database.crops).go();
    for (final crop in parsedCrops) {
      await database.into(database.crops).insert(
            CropsCompanion.insert(
              id: crop.id,
              nameEn: crop.nameEn,
              nameFil: Value(crop.nameFil),
              category: crop.category,
              isActive: Value(crop.isActive),
              updatedAt: crop.updatedAt,
            ),
            mode: InsertMode.insertOrReplace,
          );
      for (final unit in crop.units) {
        await database.into(database.cropUnitConversions).insert(
              CropUnitConversionsCompanion.insert(
                id: unit.id,
                cropId: crop.id,
                unitName: unit.unitName,
                kgPerUnit: unit.kgPerUnit,
              ),
              mode: InsertMode.insertOrReplace,
            );
      }
    }
  });
}

class _CachedCrop {
  const _CachedCrop({
    required this.id,
    required this.nameEn,
    required this.nameFil,
    required this.category,
    required this.isActive,
    required this.updatedAt,
    required this.units,
  });

  final String id;
  final String nameEn;
  final String? nameFil;
  final String category;
  final bool isActive;
  final DateTime updatedAt;
  final List<_CachedCropUnit> units;

  factory _CachedCrop.fromJson(Map<String, dynamic> json) {
    final rawUnits = json['units'];
    final List<dynamic> units;
    if (rawUnits == null) {
      units = const [];
    } else if (rawUnits is List) {
      units = rawUnits;
    } else {
      throw const FormatException('Crop units must be a list.');
    }

    final nameFil = json['nameFil'];
    if (nameFil != null && nameFil is! String) {
      throw const FormatException('Crop nameFil must be a string or null.');
    }

    final updatedAtString = _requiredString(json, 'updatedAt');
    final updatedAt = DateTime.tryParse(updatedAtString);
    if (updatedAt == null) {
      throw const FormatException('Crop updatedAt must be a valid date.');
    }

    return _CachedCrop(
      id: _requiredString(json, 'id'),
      nameEn: _requiredString(json, 'nameEn'),
      nameFil: nameFil as String?,
      category: _requiredString(json, 'category'),
      isActive: json['isActive'] == true,
      updatedAt: updatedAt,
      units: units.map((value) {
        if (value is! Map<String, dynamic>) {
          throw const FormatException('Crop unit must be an object.');
        }
        return _CachedCropUnit.fromJson(value);
      }).toList(growable: false),
    );
  }
}

class _CachedCropUnit {
  const _CachedCropUnit({
    required this.id,
    required this.unitName,
    required this.kgPerUnit,
  });

  final String id;
  final String unitName;
  final double kgPerUnit;

  factory _CachedCropUnit.fromJson(Map<String, dynamic> json) =>
      _CachedCropUnit(
        id: _requiredString(json, 'id'),
        unitName: _requiredString(json, 'unitName'),
        kgPerUnit: parseDecimal(json['kgPerUnit']),
      );
}

String _requiredString(Map<String, dynamic> json, String field) {
  final value = json[field];
  if (value is! String || value.trim().isEmpty) {
    throw FormatException('Crop field "$field" must be a non-empty string.');
  }
  return value;
}
