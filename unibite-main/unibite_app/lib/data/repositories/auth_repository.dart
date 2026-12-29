import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/bootstrap/supabase_bootstrap.dart';
import '../../core/config/supabase_config.dart';

class AuthRepository {
  bool get isBackendEnabled => SupabaseBootstrap.isReady;

  User? get currentUser =>
      isBackendEnabled ? SupabaseBootstrap.client.auth.currentUser : null;

  bool get isSignedIn => currentUser != null;

  Stream<AuthState> get authStateChanges =>
      SupabaseBootstrap.client.auth.onAuthStateChange;

  Future<void> signUp({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
  }) async {
    _requireBackend();
    await SupabaseBootstrap.client.auth.signUp(
      email: email.trim(),
      password: password,
      data: {
        if (firstName != null && firstName.isNotEmpty) 'first_name': firstName,
        if (lastName != null && lastName.isNotEmpty) 'last_name': lastName,
      },
    );
  }

  Future<void> signInWithPassword({
    required String email,
    required String password,
  }) async {
    _requireBackend();
    await SupabaseBootstrap.client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
  }

  /// Returns false when the user dismisses the Google account picker.
  Future<bool> signInWithGoogle() async {
    _requireBackend();

    // Web has no native picker — fall back to the redirect-based OAuth flow.
    if (kIsWeb) {
      await SupabaseBootstrap.client.auth.signInWithOAuth(OAuthProvider.google);
      return true;
    }

    final googleSignIn = GoogleSignIn(
      serverClientId: SupabaseConfig.googleWebClientId,
      clientId: SupabaseConfig.googleIosClientId.isEmpty
          ? null
          : SupabaseConfig.googleIosClientId,
    );

    final account = await googleSignIn.signIn();
    if (account == null) return false;

    final auth = await account.authentication;
    final idToken = auth.idToken;
    if (idToken == null) {
      throw const AuthException('Google sign-in failed: missing ID token.');
    }

    await SupabaseBootstrap.client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: auth.accessToken,
    );
    return true;
  }

  Future<void> signOut() async {
    if (!isBackendEnabled) return;
    await SupabaseBootstrap.client.auth.signOut();
  }

  void _requireBackend() {
    if (!isBackendEnabled) {
      throw StateError(
        'Supabase is not configured. Run with SUPABASE_URL and SUPABASE_ANON_KEY.',
      );
    }
  }
}
