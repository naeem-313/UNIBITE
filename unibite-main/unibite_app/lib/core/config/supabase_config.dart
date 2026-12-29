/// Supabase project credentials via `--dart-define` at run/build time.
///
/// ```bash
/// flutter run \
///   --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
///   --dart-define=SUPABASE_ANON_KEY=your_anon_key
/// ```
class SupabaseConfig {
  // Defaults point at the UNIbite project; override with --dart-define if needed.
  // The publishable/anon key is safe to ship in a client app (RLS protects data).
  static const _defaultUrl = 'https://stnuktujcpxyrqowjdcv.supabase.co';
  static const _defaultAnonKey =
      'sb_publishable_SbWbRZHK5s29_KRjPsm63A_KbFYT94N';

  static const url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: _defaultUrl,
  );
  static const anonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: _defaultAnonKey,
  );

  /// Deep link for OAuth (Google) on mobile. Add the same URL in Supabase → Auth → URL Configuration.
  static const oauthRedirect = 'io.supabase.unibite://login-callback/';

  /// Google **Web** OAuth client ID (used as serverClientId for native sign-in).
  /// Same value registered under Supabase → Auth → Google → Client IDs.
  static const googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue:
        '231838937330-ii3aodc9rvcmipd5ul82nqu18jj9v6c9.apps.googleusercontent.com',
  );

  /// Google **iOS** OAuth client ID (leave empty until an iOS client is created).
  static const googleIosClientId = String.fromEnvironment(
    'GOOGLE_IOS_CLIENT_ID',
    defaultValue: '',
  );

  static bool get isConfigured => url.isNotEmpty && anonKey.isNotEmpty;
}
