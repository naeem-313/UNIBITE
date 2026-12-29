import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/bootstrap/supabase_bootstrap.dart';
import '../../domain/models/user_profile.dart';

class ProfileRepository {
  static const _table = 'profiles';
  static const _avatarsBucket = 'avatars';

  bool get isBackendEnabled => SupabaseBootstrap.isReady;

  Future<UserProfile?> fetchProfile(String userId) async {
    if (!isBackendEnabled) return null;

    final row = await SupabaseBootstrap.client
        .from(_table)
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (row == null) return null;
    return _fromRow(row, email: _emailFor(userId));
  }

  Future<UserProfile> ensureProfile(String userId, {String email = ''}) async {
    final existing = await fetchProfile(userId);
    if (existing != null) return existing;

    final profile = UserProfile(id: userId, email: email);
    await upsertProfile(profile);
    return profile;
  }

  Future<void> upsertProfile(UserProfile profile) async {
    if (!isBackendEnabled) return;

    await SupabaseBootstrap.client.from(_table).upsert({
      'id': profile.id,
      'first_name': profile.firstName,
      'last_name': profile.lastName,
      'phone': profile.phone,
      'avatar_url': profile.avatarUrl,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    });
  }

  Future<String> uploadAvatar({
    required String userId,
    required Uint8List bytes,
    required String mimeType,
  }) async {
    if (!isBackendEnabled) {
      throw StateError('Supabase is not configured.');
    }

    final ext = mimeType.contains('png') ? 'png' : 'jpg';
    final path = '$userId/avatar.$ext';

    await SupabaseBootstrap.client.storage
        .from(_avatarsBucket)
        .uploadBinary(
          path,
          bytes,
          fileOptions: FileOptions(contentType: mimeType, upsert: true),
        );

    return SupabaseBootstrap.client.storage
        .from(_avatarsBucket)
        .getPublicUrl(path);
  }

  UserProfile _fromRow(Map<String, dynamic> row, {required String email}) {
    return UserProfile(
      id: row['id'] as String,
      firstName: (row['first_name'] as String?) ?? '',
      lastName: (row['last_name'] as String?) ?? '',
      phone: (row['phone'] as String?) ?? '',
      avatarUrl: row['avatar_url'] as String?,
      email: email,
    );
  }

  String _emailFor(String userId) {
    final user = SupabaseBootstrap.client.auth.currentUser;
    if (user?.id == userId) return user?.email ?? '';
    return '';
  }
}
