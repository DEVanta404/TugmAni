import 'auth_service.dart';
import 'database.dart';

Future<AppProfile> refreshProfileCache({
  required TugmaniApi api,
  required AppDatabase database,
  required String accessToken,
}) async {
  final profile = await api.getCurrentProfile(accessToken);
  final memberships = await api.getMemberships(accessToken);
  await database.cacheProfileAndMemberships(
    userId: profile.id,
    fullName: profile.fullName,
    role: profile.role,
    verificationStatus: profile.verificationStatus,
    memberships: memberships,
    cachedAt: DateTime.now().toUtc(),
  );
  return profile;
}

Future<void> signOutAndClearProfileCache({
  required AppDatabase database,
  required Future<void> Function() signOut,
}) async {
  await signOut();
  await database.clearProfileAndMembershipCache();
}
