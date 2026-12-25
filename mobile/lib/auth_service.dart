import 'dart:convert';

import 'package:http/http.dart' as http;

const apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:4000/api/v1',
);

bool isHttpsEndpoint(String value) {
  final uri = Uri.tryParse(value);
  return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
}

double parseDecimal(Object? value) {
  if (value is num) {
    final parsed = value.toDouble();
    if (parsed.isFinite) return parsed;
  } else if (value is String) {
    final parsed = double.tryParse(value.trim());
    if (parsed != null && parsed.isFinite) return parsed;
  }
  throw const FormatException('Expected a finite decimal value.');
}

class RegistrationPayload {
  const RegistrationPayload({
    required this.fullName,
    required this.role,
    required this.consent,
    this.phone,
    this.profile,
  });

  final String fullName;
  final String role;
  final bool consent;
  final String? phone;
  final Map<String, Object?>? profile;

  Map<String, Object?> toJson() => {
    'fullName': fullName,
    if (phone != null && phone!.isNotEmpty) 'phone': phone,
    'role': role,
    'consent': consent,
    if (profile != null) 'profile': profile,
  };
}

class AppProfile {
  const AppProfile({
    required this.id,
    required this.email,
    required this.fullName,
    required this.role,
    required this.verificationStatus,
  });

  final String id;
  final String email;
  final String fullName;
  final String role;
  final String verificationStatus;

  factory AppProfile.fromJson(Map<String, dynamic> json) {
    String requiredString(String field) {
      final value = json[field];
      if (value is! String || value.trim().isEmpty) {
        throw FormatException('Profile response is missing "$field".');
      }
      return value;
    }

    return AppProfile(
      id: requiredString('id'),
      email: requiredString('email'),
      fullName: requiredString('fullName'),
      role: requiredString('role'),
      verificationStatus: requiredString('verificationStatus'),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'fullName': fullName,
        'role': role,
        'verificationStatus': verificationStatus,
      };
}

class ApiException implements Exception {
  const ApiException(this.status, this.code, this.message);

  final int status;
  final String code;
  final String message;

  @override
  String toString() => message;
}

class TugmaniApi {
  TugmaniApi({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  void close() => _client.close();

  Future<AppProfile> getCurrentProfile(String accessToken) async {
    final data = await _requestData('GET', '/me', accessToken);
    final user = data['user'];
    if (user is! Map<String, dynamic>) {
      throw const FormatException('Profile response is missing its user object.');
    }
    return AppProfile.fromJson(user);
  }

  Future<AppProfile> registerProfile(
    String accessToken,
    RegistrationPayload payload,
  ) async {
    final data = await _requestData(
      'POST',
      '/auth/register-profile',
      accessToken,
      payload.toJson(),
    );
    return AppProfile.fromJson(data);
  }

  Future<List<Map<String, dynamic>>> getCrops(String accessToken) =>
      _requestList('GET', '/crops', accessToken);

  Future<List<Map<String, dynamic>>> getHarvests(String accessToken) =>
      _requestList('GET', '/harvests', accessToken);

  Future<Map<String, dynamic>> createHarvest(
    String accessToken,
    Map<String, Object?> payload,
  ) => _requestData('POST', '/harvests', accessToken, payload);

  Future<Map<String, dynamic>> updateHarvest(
    String accessToken,
    String id,
    Map<String, Object?> payload,
  ) => _requestData('PATCH', '/harvests/$id', accessToken, payload);

  Future<void> deleteHarvest(String accessToken, String id) async {
    final response = await _send('DELETE', '/harvests/$id', accessToken);
    if (response.statusCode == 204) return;
    _parseData(response);
    throw ApiException(
      response.statusCode,
      'INVALID_RESPONSE',
      'The API returned an unexpected response.',
    );
  }

  Future<List<Map<String, dynamic>>> getCooperatives(String accessToken) =>
      _requestList('GET', '/cooperatives', accessToken);

  Future<Map<String, dynamic>> createCooperative(
    String accessToken,
    String name,
  ) => _requestData('POST', '/cooperatives', accessToken, {'name': name});

  Future<List<Map<String, dynamic>>> getMemberships(String accessToken) =>
      _requestList('GET', '/memberships', accessToken);

  Future<int> forceMetricsHarnessConflicts(
    String accessToken,
    List<String> ids,
  ) async {
    final data = await _requestData(
      'POST',
      '/harvests/metrics-harness/force-conflict',
      accessToken,
      {'ids': ids},
    );
    return data['bumped'] as int;
  }

  Future<void> checkMetricsHarnessEnabled(String accessToken) async {
    await _requestData(
      'GET',
      '/harvests/metrics-harness/status',
      accessToken,
    );
  }

  Future<Map<String, dynamic>> getMetricsHarnessCounts(
    String accessToken,
    List<String> ids,
  ) =>
      _requestData(
        'POST',
        '/harvests/metrics-harness/counts',
        accessToken,
        {'ids': ids},
      );

  Future<Map<String, dynamic>> requestMembership(
    String accessToken,
    String cooperativeId,
  ) => _requestData('POST', '/memberships', accessToken, {
    'cooperativeId': cooperativeId,
  });

  Future<Map<String, dynamic>> updateMembership(
    String accessToken,
    String id,
    String action,
  ) => _requestData('PATCH', '/memberships/$id', accessToken, {
    'action': action,
  });

  Future<List<Map<String, dynamic>>> getAdminUsers(String accessToken) =>
      _requestList('GET', '/admin/users', accessToken);

  Future<Map<String, dynamic>> verifyUser(
    String accessToken,
    String id,
    String verificationStatus,
  ) => _requestData('PATCH', '/admin/users/$id/verification', accessToken, {
    'verificationStatus': verificationStatus,
  });

  Future<Map<String, dynamic>> verifyCooperative(
    String accessToken,
    String id,
    String verificationStatus,
  ) => _requestData(
    'PATCH',
    '/admin/cooperatives/$id/verification',
    accessToken,
    {'verificationStatus': verificationStatus},
  );

  Future<List<Map<String, dynamic>>> _requestList(
    String method,
    String path,
    String accessToken,
  ) async {
    final response = await _send(method, path, accessToken);
    final bodyData = _parseData(response);
    if (bodyData is! List) {
      throw ApiException(
        response.statusCode,
        'INVALID_RESPONSE',
        'The API response did not contain a list.',
      );
    }
    return bodyData.map((item) {
      if (item is! Map<String, dynamic>) {
        throw ApiException(
          response.statusCode,
          'INVALID_RESPONSE',
          'The API returned an invalid list item.',
        );
      }
      return item;
    }).toList();
  }

  Future<Map<String, dynamic>> _requestData(
    String method,
    String path,
    String accessToken, [
    Map<String, Object?>? payload,
  ]) async {
    final response = await _send(method, path, accessToken, payload);
    final data = _parseData(response);
    if (data is! Map<String, dynamic>) {
      throw ApiException(
        response.statusCode,
        'INVALID_RESPONSE',
        'The API response did not contain an object.',
      );
    }
    return data;
  }

  Future<http.Response> _send(
    String method,
    String path,
    String accessToken, [
    Map<String, Object?>? payload,
  ]) async {
    final request = http.Request(method, Uri.parse('$apiBaseUrl$path'))
      ..headers['Authorization'] = 'Bearer $accessToken';
    if (payload != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(payload);
    }
    return http.Response.fromStream(await _client.send(request));
  }

  Object? _parseData(http.Response response) {
    final Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } on FormatException {
      throw ApiException(
        response.statusCode,
        'INVALID_RESPONSE',
        'The API returned an invalid response.',
      );
    } on TypeError {
      throw ApiException(
        response.statusCode,
        'INVALID_RESPONSE',
        'The API returned an invalid response.',
      );
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final error = body['error'];
      if (error is Map<String, dynamic>) {
        throw ApiException(
          response.statusCode,
          error['code'] as String? ?? 'API_ERROR',
          error['message'] as String? ?? 'The API request failed.',
        );
      }
      throw ApiException(
        response.statusCode,
        'API_ERROR',
        'The API request failed.',
      );
    }
    final data = body['data'];
    if (data == null) {
      throw ApiException(
        response.statusCode,
        'INVALID_RESPONSE',
        'The API response did not contain data.',
      );
    }
    return data;
  }
}
