import 'package:flutter/widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:workmanager/workmanager.dart';

import 'auth_service.dart';
import 'database.dart';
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
    try {
      await database.resetStaleSynchronizing();
      final result = await SyncEngine(
        database: database,
        baseUrl: apiBaseUrl.replaceFirst('/api/v1', ''),
        accessToken: session.accessToken,
      ).run();
      return result['ok'] == true;
    } finally {
      await database.close();
    }
  });
}
