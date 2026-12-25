import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;
import 'package:tugmani_mobile/auth_service.dart';
import 'package:tugmani_mobile/crop_cache_service.dart';
import 'package:tugmani_mobile/database.dart';
import 'package:tugmani_mobile/profile_cache_service.dart';

void main() {
  group('crop cache', () {
    test('caches a /crops payload with string decimal conversions', () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final api = TugmaniApi(
        client: MockClient((request) async {
          expect(request.url.path, endsWith('/api/v1/crops'));
          return http.Response(
            jsonEncode({
              'data': [_cropJson('crop-string-decimal', '50.00')],
            }),
            200,
          );
        }),
      );
      addTearDown(api.close);

      final crops = await api.getCrops('access-token');
      await cacheCropCatalog(database: database, crops: crops);

      final crop = await database.select(database.crops).getSingle();
      final conversion = await database
          .select(database.cropUnitConversions)
          .getSingle();
      expect(crop.id, 'crop-string-decimal');
      expect(conversion.kgPerUnit, 50.0);
    });

    test('invalid crop decimals preserve the existing cache', () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      await cacheCropCatalog(
        database: database,
        crops: [_cropJson('crop-kept', 25)],
      );

      await expectLater(
        cacheCropCatalog(
          database: database,
          crops: [_cropJson('crop-invalid', 'not-a-decimal')],
        ),
        throwsA(isA<FormatException>()),
      );

      expect(
        (await database.select(database.crops).get()).single.id,
        'crop-kept',
      );
      expect(
        (await database.select(database.cropUnitConversions).get())
            .single
            .kgPerUnit,
        25.0,
      );
    });
  });

  group('profile cache', () {
    test('fills profile and membership rows from the API', () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final api = TugmaniApi(client: _successfulClient());
      addTearDown(api.close);

      final profile = await refreshProfileCache(
        api: api,
        database: database,
        accessToken: 'access-token',
      );

      expect(profile.id, 'farmer-1');
      final cachedProfile = await database
          .select(database.profileCache)
          .getSingle();
      expect(cachedProfile.userId, 'farmer-1');
      expect(cachedProfile.fullName, 'Maya Farmer');
      expect(cachedProfile.role, 'FARMER');
      expect(cachedProfile.verificationStatus, 'VERIFIED');
      expect(cachedProfile.cachedAt, isNotNull);

      final membership = await database
          .select(database.membershipCache)
          .getSingle();
      expect(membership.cooperativeId, 'coop-1');
      expect(membership.cooperativeName, 'Green Cooperative');
      expect(membership.membershipRole, 'MEMBER');
      expect(membership.status, 'ACTIVE');
      expect(membership.cachedAt, cachedProfile.cachedAt);
    });

    test('keeps both cached tables when profile refresh fails', () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final api = TugmaniApi(client: _successfulClient());
      addTearDown(api.close);
      await refreshProfileCache(
        api: api,
        database: database,
        accessToken: 'access-token',
      );
      final priorProfile = await database
          .select(database.profileCache)
          .getSingle();
      final priorMembership = await database
          .select(database.membershipCache)
          .getSingle();

      final failedApi = TugmaniApi(
        client: MockClient((request) async {
          expect(request.url.path, endsWith('/api/v1/me'));
          return http.Response(
            jsonEncode({
              'error': {'code': 'UNAVAILABLE', 'message': 'Offline'},
            }),
            503,
          );
        }),
      );
      addTearDown(failedApi.close);

      await expectLater(
        refreshProfileCache(
          api: failedApi,
          database: database,
          accessToken: 'access-token',
        ),
        throwsA(isA<ApiException>()),
      );

      expect(
        await database.select(database.profileCache).getSingle(),
        priorProfile,
      );
      expect(
        await database.select(database.membershipCache).getSingle(),
        priorMembership,
      );
    });

    test('keeps memberships if their refresh fails', () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final initialApi = TugmaniApi(client: _successfulClient());
      addTearDown(initialApi.close);
      await refreshProfileCache(
        api: initialApi,
        database: database,
        accessToken: 'access-token',
      );
      final priorProfile = await database
          .select(database.profileCache)
          .getSingle();
      final priorMembership = await database
          .select(database.membershipCache)
          .getSingle();

      final failedMembershipApi = TugmaniApi(
        client: MockClient((request) async {
          if (request.url.path.endsWith('/api/v1/me')) {
            return http.Response(jsonEncode({'data': _profileJson}), 200);
          }
          return http.Response(
            jsonEncode({
              'error': {'code': 'UNAVAILABLE', 'message': 'Offline'},
            }),
            503,
          );
        }),
      );
      addTearDown(failedMembershipApi.close);

      await expectLater(
        refreshProfileCache(
          api: failedMembershipApi,
          database: database,
          accessToken: 'access-token',
        ),
        throwsA(isA<ApiException>()),
      );

      expect(
        await database.select(database.profileCache).getSingle(),
        priorProfile,
      );
      expect(
        await database.select(database.membershipCache).getSingle(),
        priorMembership,
      );
    });

    test('clears the cache after explicit sign-out', () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      await database.cacheProfile(
        userId: 'farmer-1',
        fullName: 'Maya Farmer',
        role: 'FARMER',
        verificationStatus: 'VERIFIED',
        cachedAt: DateTime.utc(2026, 12, 24),
      );
      await database.cacheMemberships([
        {
          'cooperativeId': 'coop-1',
          'cooperative': {'name': 'Green Cooperative'},
          'membershipRole': 'MEMBER',
          'status': 'ACTIVE',
        },
      ], cachedAt: DateTime.utc(2026, 12, 24));
      var signOutCalled = false;

      await signOutAndClearProfileCache(
        database: database,
        signOut: () async {
          signOutCalled = true;
        },
      );

      expect(signOutCalled, isTrue);
      expect(await database.select(database.profileCache).get(), isEmpty);
      expect(await database.select(database.membershipCache).get(), isEmpty);
    });

    test('v2 migration preserves existing harvest data', () async {
      final directory = await Directory.systemTemp.createTemp(
        'tugmani_profile_cache_migration',
      );
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}/tugmani.sqlite');
      final v2 = sqlite.sqlite3.open(file.path);
      v2.execute('PRAGMA user_version = 2');
      v2.execute(
        'CREATE TABLE harvest_records ('
        'id TEXT PRIMARY KEY NOT NULL, farmer_id TEXT NOT NULL, '
        'cooperative_id TEXT, crop_id TEXT NOT NULL, quantity_kg REAL NOT NULL, '
        'entered_quantity REAL, entered_unit TEXT, harvested_at INTEGER NOT NULL, '
        'available_from INTEGER, condition TEXT NOT NULL, remarks TEXT, '
        'client_created_at INTEGER NOT NULL, client_updated_at INTEGER NOT NULL, '
        'server_received_at INTEGER NOT NULL, row_version INTEGER NOT NULL DEFAULT 1, '
        'deleted_at INTEGER, created_by TEXT, updated_at INTEGER NOT NULL, '
        'sync_status TEXT NOT NULL DEFAULT \'pending\', '
        'base_version INTEGER NOT NULL DEFAULT 0, '
        'attempt_count INTEGER NOT NULL DEFAULT 0, next_retry_at INTEGER, '
        'last_error TEXT, is_deleted INTEGER NOT NULL DEFAULT 0, '
        'conflict_server_json TEXT)',
      );
      v2.execute(
        "INSERT INTO harvest_records "
        "(id, farmer_id, crop_id, quantity_kg, harvested_at, condition, "
        "client_created_at, client_updated_at, server_received_at, updated_at) "
        "VALUES ('kept-record', 'farmer-1', 'crop-1', 8.5, 1, 'GOOD', 1, 1, 1, 1)",
      );
      v2.close();

      final database = AppDatabase(NativeDatabase(file));
      addTearDown(database.close);
      final record = await database.select(database.harvestRecords).getSingle();
      final version = await database
          .customSelect('PRAGMA user_version')
          .getSingle();

      expect(record.id, 'kept-record');
      expect(record.quantityKg, 8.5);
      expect(version.data['user_version'], 3);
      expect(await database.select(database.profileCache).get(), isEmpty);
      expect(await database.select(database.membershipCache).get(), isEmpty);
    });
  });
}

Map<String, dynamic> _cropJson(String id, Object? kgPerUnit) => {
  'id': id,
  'nameEn': 'Rice',
  'nameFil': 'Palay',
  'category': 'GRAIN',
  'isActive': true,
  'updatedAt': '2026-12-26T00:00:00.000Z',
  'units': [
    {'id': '$id-unit', 'unitName': 'sack', 'kgPerUnit': kgPerUnit},
  ],
};

MockClient _successfulClient() => MockClient((request) async {
  if (request.url.path.endsWith('/api/v1/me')) {
    return http.Response(jsonEncode({'data': _profileJson}), 200);
  }
  if (request.url.path.endsWith('/api/v1/memberships')) {
    return http.Response(
      jsonEncode({
        'data': [
          {
            'cooperativeId': 'coop-1',
            'cooperative': {'name': 'Green Cooperative'},
            'membershipRole': 'MEMBER',
            'status': 'ACTIVE',
          },
        ],
      }),
      200,
    );
  }
  throw StateError('Unexpected URL: ${request.url}');
});

const _profileJson = {
  'user': {
    'id': 'farmer-1',
    'email': 'maya@example.test',
    'fullName': 'Maya Farmer',
    'role': 'FARMER',
    'verificationStatus': 'VERIFIED',
  },
  'farmerProfile': {'farmName': 'Green Farm'},
  'memberships': [],
};
