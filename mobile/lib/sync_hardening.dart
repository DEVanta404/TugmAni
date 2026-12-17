import 'package:dio/dio.dart';

enum SyncErrorKind { retryable, permanent, auth }

typedef SyncClock = DateTime Function();
typedef SyncRandom = double Function();

SyncErrorKind classifySyncError({
  DioException? dioException,
  int? statusCode,
  Map<String, dynamic>? serverError,
}) {
  final code = statusCode ??
      dioException?.response?.statusCode;
  if (code == 401) return SyncErrorKind.auth;
  if (code == 408 || code == 429 || (code != null && code >= 500)) {
    return SyncErrorKind.retryable;
  }
  if (code == 400 ||
      code == 403 ||
      code == 404 ||
      code == 422 ||
      serverError != null) {
    return SyncErrorKind.permanent;
  }
  if (dioException?.type == DioExceptionType.connectionError ||
      dioException?.type == DioExceptionType.connectionTimeout ||
      dioException?.type == DioExceptionType.receiveTimeout ||
      dioException?.type == DioExceptionType.sendTimeout ||
      dioException?.type == DioExceptionType.unknown) {
    return SyncErrorKind.retryable;
  }
  return SyncErrorKind.retryable;
}

Duration syncBackoff({
  required int attempt,
  required SyncRandom random,
  Duration? retryAfter,
}) {
  if (retryAfter != null) return retryAfter;
  const baseSeconds = <int>[30, 120, 600, 3600];
  final index = attempt.clamp(1, baseSeconds.length) - 1;
  final base = Duration(seconds: baseSeconds[index]);
  final jitterRatio = (random().clamp(0.0, 1.0) * 0.2) - 0.1;
  final jitteredSeconds =
      (base.inSeconds * (1 + jitterRatio)).round().clamp(1, 3600);
  return Duration(seconds: jitteredSeconds);
}

bool shouldSelectOutbox({
  required String status,
  required int attemptCount,
  required DateTime? nextRetryAt,
  required DateTime now,
}) {
  if (status == 'PENDING') return true;
  if (status != 'FAILED' || attemptCount >= 8) return false;
  return nextRetryAt == null || !nextRetryAt.isAfter(now);
}

Map<String, dynamic> mergeDecision({
  required Map<String, dynamic>? local,
  required Map<String, dynamic> server,
}) {
  final serverDeleted = server['deletedAt'] != null;
  final serverRowVersion = server['rowVersion'] as int;
  if (local == null) {
    return {
      'action': 'insert',
      'syncStatus': 'SYNCED',
      'serverDeleted': serverDeleted,
    };
  }

  final localStatus = local['syncStatus'] as String;
  if (localStatus == 'SYNCED') {
    return {
      'action': serverDeleted ? 'tombstone' : 'overwrite',
      'syncStatus': 'SYNCED',
      'serverDeleted': serverDeleted,
    };
  }
  if (localStatus == 'PENDING' || localStatus == 'FAILED') {
    final baseVersion = local['baseVersion'] as int;
    if (serverRowVersion == baseVersion) {
      return {'action': 'keepLocal', 'syncStatus': localStatus};
    }
    return {
      'action': 'conflict',
      'syncStatus': 'CONFLICT',
      'serverDeleted': serverDeleted,
    };
  }
  if (localStatus == 'CONFLICT') {
    return {
      'action': 'snapshot',
      'syncStatus': 'CONFLICT',
      'serverDeleted': serverDeleted,
    };
  }
  return {
    'action': 'keepLocal',
    'syncStatus': localStatus,
  };
}

Duration? retryAfterDuration(DioException exception) {
  final value = exception.response?.headers.value('retry-after');
  if (value == null) return null;
  final seconds = int.tryParse(value.trim());
  if (seconds != null) return Duration(seconds: seconds);
  final date = DateTime.tryParse(value);
  if (date != null) {
    return date.difference(DateTime.now().toUtc()).isNegative
        ? Duration.zero
        : date.difference(DateTime.now().toUtc());
  }
  return null;
}
