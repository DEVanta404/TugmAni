import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tugmani_mobile/auth_service.dart';

void main() {
  test('parseDecimal accepts JSON decimal representations', () {
    expect(parseDecimal('50.00'), 50.0);
    expect(parseDecimal(50), 50.0);
    expect(parseDecimal(50.5), 50.5);
  });

  test('parseDecimal rejects null and invalid strings with FormatException', () {
    expect(() => parseDecimal(null), throwsA(isA<FormatException>()));
    expect(() => parseDecimal('garbage'), throwsA(isA<FormatException>()));
  });

  test('release endpoint validation accepts HTTPS only', () {
    expect(isHttpsEndpoint('https://api.example.test/api/v1'), isTrue);
    expect(isHttpsEndpoint('http://10.0.2.2:4000/api/v1'), isFalse);
    expect(isHttpsEndpoint('/api/v1'), isFalse);
  });

  test('getCurrentProfile parses the /me response user object', () async {
    final api = TugmaniApi(
      client: MockClient((request) async {
        expect(request.url.path, endsWith('/api/v1/me'));
        return http.Response(
          jsonEncode({
            'data': {
              'user': {
                'id': 'farmer-1',
                'email': 'maya@example.test',
                'fullName': 'Maya Farmer',
                'role': 'FARMER',
                'verificationStatus': 'VERIFIED',
                'farmerProfile': {'farmName': 'Green Farm'},
                'buyerProfile': null,
              },
              'farmerProfile': {'farmName': 'Green Farm'},
              'memberships': [],
            },
          }),
          200,
        );
      }),
    );
    addTearDown(api.close);

    final profile = await api.getCurrentProfile('access-token');

    expect(profile.id, 'farmer-1');
    expect(profile.email, 'maya@example.test');
    expect(profile.fullName, 'Maya Farmer');
    expect(profile.role, 'FARMER');
    expect(profile.verificationStatus, 'VERIFIED');
  });

  test('malformed /me profile data throws a format error, not a cast crash', () async {
    final api = TugmaniApi(
      client: MockClient((_) async => http.Response(
        jsonEncode({
          'data': {
            'user': {
              'id': 'farmer-1',
              'email': 'maya@example.test',
              'fullName': null,
              'role': 'FARMER',
              'verificationStatus': 'VERIFIED',
            },
            'farmerProfile': null,
            'memberships': [],
          },
        }),
        200,
      )),
    );
    addTearDown(api.close);

    await expectLater(
      api.getCurrentProfile('access-token'),
      throwsA(isA<FormatException>()),
    );
  });

  test(
    'getHarvests decodes the API list with one authenticated request',
    () async {
      var requestCount = 0;
      final api = TugmaniApi(
        client: MockClient((request) async {
          requestCount += 1;
          expect(request.method, 'GET');
          expect(request.headers['Authorization'], 'Bearer access-token');
          return http.Response(
            jsonEncode({
              'data': [
                {'id': 'harvest-1', 'quantityKg': '12.50'},
              ],
            }),
            200,
          );
        }),
      );

      final records = await api.getHarvests('access-token');

      expect(requestCount, 1);
      expect(records.single['id'], 'harvest-1');
      expect(records.single['quantityKg'], '12.50');
      api.close();
    },
  );
}
