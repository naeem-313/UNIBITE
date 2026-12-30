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

    // Web sign-in uses Supabase's redirect flow and returns to the current app origin.
    if (kIsWeb) {
      await SupabaseBootstrap.client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: '${Uri.base.origin}/home',
      );
      return true;
    }

    if (SupabaseConfig.googleWebClientId.isEmpty) {
      throw const AuthException(
        'Google sign-in is missing GOOGLE_WEB_CLIENT_ID.',
      );
    }
    if (defaultTargetPlatform == TargetPlatform.iOS &&
        SupabaseConfig.googleIosClientId.isEmpty) {
      throw const AuthException(
        'Google sign-in on iOS needs GOOGLE_IOS_CLIENT_ID and its reversed URL scheme in Info.plist.',
      );
    }

    final googleSignIn = GoogleSignIn(
      scopes: const ['email', 'profile'],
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
    final accessToken = auth.accessToken;
    if (accessToken == null) {
      throw const AuthException('Google sign-in failed: missing access token.');
    }

    await SupabaseBootstrap.client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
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
