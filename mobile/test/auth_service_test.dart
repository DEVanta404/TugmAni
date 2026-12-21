import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tugmani_mobile/auth_service.dart';

void main() {
  test('release endpoint validation accepts HTTPS only', () {
    expect(isHttpsEndpoint('https://api.example.test/api/v1'), isTrue);
    expect(isHttpsEndpoint('http://10.0.2.2:4000/api/v1'), isFalse);
    expect(isHttpsEndpoint('/api/v1'), isFalse);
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
