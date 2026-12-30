import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../data/repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel({required AuthRepository authRepository})
    : _authRepository = authRepository {
    if (_authRepository.isBackendEnabled) {
      _subscription = _authRepository.authStateChanges.listen((_) {
        notifyListeners();
      });
    }
  }

  final AuthRepository _authRepository;
  StreamSubscription<AuthState>? _subscription;

  bool get isBackendEnabled => _authRepository.isBackendEnabled;

  /// When Supabase is not configured, the app runs in local demo mode (no auth gate).
  bool get isSignedIn =>
      !_authRepository.isBackendEnabled || _authRepository.isSignedIn;

  bool _busy = false;
  bool get busy => _busy;

  String? _error;
  String? get error => _error;

  Future<bool> signIn({required String email, required String password}) async {
    return _run(
      () =>
          _authRepository.signInWithPassword(email: email, password: password),
      friendlyCredentialErrors: true,
    );
  }

  Future<bool> signUp({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
  }) async {
    return _run(
      () => _authRepository.signUp(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      ),
    );
  }

  Future<bool> signInWithGoogle() async {
    if (!_authRepository.isBackendEnabled) {
      _error = 'Supabase is not configured. See docs/SUPABASE_SETUP.md';
      notifyListeners();
      return false;
    }
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      return await _authRepository.signInWithGoogle();
    } on AuthException catch (e) {
      _error = e.message;
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> signOut() => _authRepository.signOut();

  /// Demo-mode login when Supabase credentials are not passed.
  Future<bool> signInDemo() async {
    if (_authRepository.isBackendEnabled) return false;
    notifyListeners();
    return true;
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  Future<bool> _run(
    Future<void> Function() action, {
    bool friendlyCredentialErrors = false,
  }) async {
    if (!_authRepository.isBackendEnabled) {
      _error = 'Supabase is not configured. See docs/SUPABASE_SETUP.md';
      notifyListeners();
      return false;
    }
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      await action();
      return true;
    } on AuthException catch (e) {
      final message = e.message.toLowerCase();
      _error = friendlyCredentialErrors &&
              (message.contains('invalid login credentials') ||
                  message.contains('invalid credentials'))
          ? 'Credential error: the email or password is incorrect.'
          : e.message;
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
