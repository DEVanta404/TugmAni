import 'dart:convert';

import 'package:http/http.dart' as http;

const apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:4000/api/v1',
);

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

  factory AppProfile.fromJson(Map<String, dynamic> json) => AppProfile(
    id: json['id'] as String,
    email: json['email'] as String,
    fullName: json['fullName'] as String,
    role: json['role'] as String,
    verificationStatus: json['verificationStatus'] as String,
  );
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
    final response = await _client.get(
      Uri.parse('$apiBaseUrl/auth/me'),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
    return _parseProfile(response);
  }

  Future<AppProfile> registerProfile(
    String accessToken,
    RegistrationPayload payload,
  ) async {
    final response = await _client.post(
      Uri.parse('$apiBaseUrl/auth/register-profile'),
      headers: {
        'Authorization': 'Bearer $accessToken',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(payload.toJson()),
    );
    return _parseProfile(response);
  }

  AppProfile _parseProfile(http.Response response) {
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
    if (data is! Map<String, dynamic>) {
      throw ApiException(
        response.statusCode,
        'INVALID_RESPONSE',
        'The API response did not contain a profile.',
      );
    }
    return AppProfile.fromJson(data);
  }
}
