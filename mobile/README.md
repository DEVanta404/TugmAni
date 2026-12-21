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

The app uses Supabase Auth for sessions and the Express API for profiles, harvests, cooperative membership, and administrator review. Configure `tugmani://reset-password` in the Supabase Auth redirect URL allow-list. Farmer harvest records and crop metadata are stored in Drift; harvest create, edit, and delete operations can be queued offline and synchronized when the app resumes, connectivity returns, or Android's network-constrained periodic task runs. Background execution is best-effort and is controlled by the operating system; it is not guaranteed delivery. Cooperative and membership workflows still require a network connection.

Release builds require a dedicated Android upload keystore; debug signing is never used for release. Supply the following Gradle properties or environment variables when building an Android release:

```text
TUGMANI_RELEASE_STORE_FILE
TUGMANI_RELEASE_STORE_PASSWORD
TUGMANI_RELEASE_KEY_ALIAS
TUGMANI_RELEASE_KEY_PASSWORD
```

Keep the keystore and passwords outside the repository. Release builds also require HTTPS `SUPABASE_URL` and `API_BASE_URL` values; the HTTP emulator URL shown above is for debug development only.
