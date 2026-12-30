# Supabase backend for UNIbite

The backend stores student profiles, the food and vendor catalog, favorites, and budget/location preferences. Profile photos use Supabase Storage. The app reads the remote catalog when Supabase is available and falls back to its bundled catalog offline.

## Database schema

The schema contains:

- `profiles`: one profile per Supabase Auth user.
- `vendors`: vendor name and map coordinates.
- `food_items`: the 40 bundled menu items, prices, image asset paths, tags, ratings, price bands, and categories.
- `favorites`: each user's saved food items.
- `user_preferences`: each user's budget range, distance limit, and preferred tags.
- Storage bucket `avatars`: public image reads and owner-only uploads/updates/deletes.

The schema is versioned in `supabase/migrations/`. To apply pending migrations to the linked project:

```powershell
supabase login
supabase link --project-ref lfzuzruoklfzdfibgqaw
supabase db push
```

For a fresh project using the dashboard, run `supabase/schema.sql` in **SQL Editor**. That SQL creates the same database tables and seeds the bundled food catalog. The dev-only login seed under `supabase/dev/` is intentionally excluded.

All application tables have row-level security. The food catalog and active vendors can be read publicly; favorites and user preferences are limited to the signed-in owner.

## Google authentication setup

The app uses Google's native account picker on Android/iOS and Supabase's OAuth redirect flow on web. Configure credentials before enabling the Google button in production.

1. In Google Cloud, configure the OAuth consent screen and create a Web OAuth client plus platform clients.
2. Add the Supabase callback URI to the Web client?s authorized redirect URIs:
   - `https://lfzuzruoklfzdfibgqaw.supabase.co/auth/v1/callback`
3. In Supabase **Authentication -> Providers -> Google**, enable Google, enter the Web client ID and client secret, and add the Android/iOS client IDs to the allowed Client IDs list.
4. In Supabase **Authentication -> URL Configuration**, allow `io.supabase.unibite://login-callback/` and the app?s web origin with the `/home` path. For the local preview, allow `http://localhost:8081/**`.
5. Android OAuth client: use package ID `com.aqilwasim.unibite_app` and the SHA-1 from `cd android; .\gradlew.bat signingReport`.
6. iOS OAuth client: use bundle ID `com.aqilwasim.unibiteApp`. Set `GOOGLE_IOS_CLIENT_ID` with `--dart-define` and add that client?s reversed ID to `ios/Runner/Info.plist` under `CFBundleURLTypes`.

Keep the Google client secret in Supabase only. Do not add it to Flutter code or `--dart-define`.

## Public Moments

The `public.moments` table stores public food posts and `public.moment_likes` stores one like per user and post. Public image files live in the public `moments` Storage bucket. Row-level security allows anyone to read public moments and likes; signed-in users can publish, like, and remove their own likes. The migration is `20261230030000_public_moments.sql`.

Email/password authentication remains available through Supabase Auth. For FYP testing, email confirmation can be disabled in the Email provider settings.

## Run the Flutter app

```powershell
cd unibite_app
flutter pub get
flutter run
```

The app has the UNIbite project URL and publishable key as defaults. You can override them with `--dart-define=SUPABASE_URL=...` and `--dart-define=SUPABASE_ANON_KEY=...`.

## Security notes

- Only the publishable/anon key belongs in the mobile app. Never use a secret or service-role key there.
- Row-level security protects profiles, favorites, and preferences. Server-side catalog changes should use a trusted admin path.
- Do not commit database passwords or personal access tokens.

## Troubleshooting

- **Login returns to the app but stays logged out:** check that the OAuth redirect URL matches exactly.
- **Profile is not created on sign-up:** confirm the `handle_new_user` trigger exists from the first migration.
- **Avatar upload fails:** confirm the `avatars` bucket and its storage policies exist.
- **Food list falls back to bundled data:** check the app's Supabase project URL, publishable key, and the `food_items`/`vendors` read policies.
