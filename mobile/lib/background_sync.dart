import 'package:flutter/widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:workmanager/workmanager.dart';

import 'auth_service.dart';
import 'database.dart';
import 'profile_cache_service.dart';
import 'sync_engine.dart';

const periodicHarvestSyncTask = 'tugmani.periodicHarvestSync';

@pragma('vm:entry-point')
void backgroundSyncDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    if (task != periodicHarvestSyncTask) return false;

    WidgetsFlutterBinding.ensureInitialized();
    final supabaseUrl = const String.fromEnvironment('SUPABASE_URL');
    final publishableKey = const String.fromEnvironment('SUPABASE_ANON_KEY');
    if (supabaseUrl.isEmpty ||
        publishableKey.isEmpty ||
        !isHttpsEndpoint(supabaseUrl) ||
        !isHttpsEndpoint(apiBaseUrl)) {
      return false;
    }

    await Supabase.initialize(url: supabaseUrl, publishableKey: publishableKey);
    final session = Supabase.instance.client.auth.currentSession;
    if (session == null) return true;

    final database = AppDatabase();
    final api = TugmaniApi();
    try {
      await database.resetStaleSynchronizing();
      final result = await SyncEngine(
        database: database,
        baseUrl: apiBaseUrl.replaceFirst('/api/v1', ''),
        accessToken: session.accessToken,
      ).run();
      if (result['ok'] == true) {
        try {
          await refreshProfileCache(
            api: api,
            database: database,
            accessToken: session.accessToken,
          );
        } on Exception catch (error) {
          debugPrint('Could not refresh the profile cache after sync: $error');
        }
      }
      return result['ok'] == true;
    } finally {
      api.close();
      await database.close();
    }
  });
}
