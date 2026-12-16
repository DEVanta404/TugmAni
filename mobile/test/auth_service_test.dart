import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tugmani_mobile/auth_service.dart';

void main() {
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
