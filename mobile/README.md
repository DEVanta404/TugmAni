# TugmAni Mobile

## Local development

1. Copy `.env.example` values from Supabase into the Dart define arguments below. Use the project's public publishable key only; never use the service-role key in the app.
2. Start the backend API.
3. Run:

```sh
flutter pub get
dart run build_runner build
flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_PUBLIC_PUBLISHABLE_KEY \
  --dart-define=API_BASE_URL=http://10.0.2.2:4000/api/v1
```

For an iOS simulator or physical device, set `API_BASE_URL` to an address reachable from that device instead of the Android emulator host.

The app uses Supabase Auth for sessions and the Express API for profiles, harvests, cooperative membership, and administrator review. Configure `tugmani://reset-password` in the Supabase Auth redirect URL allow-list. Harvest operations currently require a network connection; the Drift database is not yet an offline sync queue.
