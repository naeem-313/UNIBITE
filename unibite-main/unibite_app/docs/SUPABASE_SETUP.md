# Supabase backend for UNIbite

Auth (email + Google), user profiles, and profile photo upload.

## 1. Create a Supabase project

1. Go to [supabase.com](https://supabase.com) → **New project**.
2. Copy **Project URL** and **anon public** key (Settings → API).

## 2. Run the database schema

1. Dashboard → **SQL** → **New query**.
2. Paste and run `supabase/schema.sql` from this repo.
3. Confirm **Table Editor** shows `profiles` and **Storage** shows bucket `avatars`.

## 3. Enable Google sign-in

1. **Authentication** → **Providers** → enable **Google** (follow Supabase docs to add OAuth client IDs).
2. **Authentication** → **URL Configuration** → add redirect URL:
   - `io.supabase.unibite://login-callback/`

## 4. Email auth (optional)

- **Authentication** → **Providers** → **Email** enabled (default).
- For FYP testing, you may disable “Confirm email” under email settings.

## 5. Run the Flutter app with credentials

```bash
cd unibite_app
flutter pub get
flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your_anon_key_here
```

Without these flags the app stays in **demo mode** (login skips Supabase; profile save is disabled).

## 6. App flows

| Screen | Route | Behavior |
|--------|-------|----------|
| Login | `/login` | Email/password or Google |
| Sign up | `/signup` | Create account + optional name |
| Profile | `/profile` | View/edit name & phone, upload avatar |
| Logout | Account → Logout | Clears Supabase session |

## 7. Security notes

- Only the **anon** key belongs in the mobile app.
- Row Level Security on `profiles` and `avatars` restricts users to their own data.
- Do not commit real keys; use `--dart-define` or CI secrets.

## Troubleshooting

- **Google login returns to app but stays logged out:** check redirect URL matches exactly.
- **Profile empty after sign-up:** ensure `schema.sql` trigger `on_auth_user_created` ran.
- **Avatar upload fails:** confirm `avatars` bucket exists and storage policies were created.
