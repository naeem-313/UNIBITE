import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../data/repositories/auth_repository.dart';
import '../../../../data/repositories/profile_repository.dart';
import '../../../../domain/models/user_profile.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel({
    required AuthRepository authRepository,
    required ProfileRepository profileRepository,
  }) : _authRepository = authRepository,
       _profileRepository = profileRepository;

  final AuthRepository _authRepository;
  final ProfileRepository _profileRepository;
  final _picker = ImagePicker();

  UserProfile? _profile;
  UserProfile? get profile => _profile;

  bool _loading = false;
  bool get loading => _loading;

  bool _saving = false;
  bool get saving => _saving;

  String? _error;
  String? get error => _error;

  String? _message;
  String? get message => _message;

  bool get isBackendEnabled => _profileRepository.isBackendEnabled;

  Future<void> load() async {
    final user = _authRepository.currentUser;
    if (user == null) {
      _profile = null;
      notifyListeners();
      return;
    }

    _loading = true;
    _error = null;
    notifyListeners();

    try {
      _profile = await _profileRepository.ensureProfile(
        user.id,
        email: user.email ?? '',
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<bool> save({
    required String firstName,
    required String lastName,
    required String phone,
  }) async {
    final current = _profile;
    if (current == null) return false;

    _saving = true;
    _error = null;
    _message = null;
    notifyListeners();

    try {
      final updated = current.copyWith(
        firstName: firstName.trim(),
        lastName: lastName.trim(),
        phone: phone.trim(),
      );
      await _profileRepository.upsertProfile(updated);
      _profile = updated;
      _message = 'Profile saved';
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _saving = false;
      notifyListeners();
    }
  }

  Future<void> pickAndUploadAvatar() async {
    final current = _profile;
    if (current == null) return;

    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    if (picked == null) return;

    _saving = true;
    _error = null;
    notifyListeners();

    try {
      final bytes = await picked.readAsBytes();
      final mime = picked.mimeType ?? 'image/jpeg';
      final url = await _profileRepository.uploadAvatar(
        userId: current.id,
        bytes: bytes,
        mimeType: mime,
      );
      final updated = current.copyWith(avatarUrl: url);
      await _profileRepository.upsertProfile(updated);
      _profile = updated;
      _message = 'Photo updated';
    } catch (e) {
      _error = e.toString();
    } finally {
      _saving = false;
      notifyListeners();
    }
  }

  void clearFeedback() {
    _error = null;
    _message = null;
    notifyListeners();
  }
}
