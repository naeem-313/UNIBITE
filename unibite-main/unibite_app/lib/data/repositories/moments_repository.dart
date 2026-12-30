import 'dart:typed_data';
import 'dart:async';

import 'package:http/http.dart' show ClientException;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/bootstrap/supabase_bootstrap.dart';

class MomentPost {
  const MomentPost({
    required this.id,
    required this.userId,
    required this.authorName,
    required this.caption,
    required this.imageUrl,
    required this.createdAt,
    required this.likeCount,
    required this.likedByMe,
  });

  final String id;
  final String userId;
  final String authorName;
  final String caption;
  final String imageUrl;
  final DateTime createdAt;
  final int likeCount;
  final bool likedByMe;
}

class MomentsRepository {
  SupabaseClient get _client => SupabaseBootstrap.client;

  Future<List<MomentPost>> getPublicPosts() async {
    final userId = _client.auth.currentUser?.id;
    final rows = await _client
        .from('moments')
        .select(
          'id, user_id, author_name, caption, image_path, created_at, '
          'moment_likes(user_id)',
        )
        .eq('is_public', true)
        .order('created_at', ascending: false);

    return rows
        .map((raw) {
          final row = Map<String, dynamic>.from(raw);
          final likes = (row['moment_likes'] as List<dynamic>? ?? const [])
              .map((entry) => Map<String, dynamic>.from(entry as Map))
              .toList();
          return MomentPost(
            id: row['id'] as String,
            userId: row['user_id'] as String,
            authorName: row['author_name'] as String,
            caption: row['caption'] as String,
            imageUrl: _client.storage
                .from('moments')
                .getPublicUrl(row['image_path'] as String),
            createdAt: DateTime.parse(row['created_at'] as String),
            likeCount: likes.length,
            likedByMe:
                userId != null &&
                likes.any((like) => like['user_id'] == userId),
          );
        })
        .toList(growable: false);
  }

  Future<void> createPost({
    required Uint8List image,
    required String fileName,
    required String caption,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) throw const AuthException('Sign in to publish a moment.');
    if (image.isEmpty) throw const AuthException('Choose a photo first.');
    if (image.length > 10 * 1024 * 1024) {
      throw const AuthException('Choose an image smaller than 10 MB.');
    }

    final extension = _extension(fileName);
    final contentType = switch (extension) {
      'png' => 'image/png',
      'webp' => 'image/webp',
      _ => 'image/jpeg',
    };
    final path =
        '${user.id}/${DateTime.now().microsecondsSinceEpoch}.$extension';
    var uploaded = false;
    for (var attempt = 0; attempt < 3 && !uploaded; attempt++) {
      try {
        await _client.storage
            .from('moments')
            .uploadBinary(
              path,
              image,
              fileOptions: FileOptions(contentType: contentType, upsert: true),
            );
        uploaded = true;
      } on ClientException {
        if (attempt == 2) {
          throw const AuthException(
            'Could not reach photo storage. Check your connection and try posting again.',
          );
        }
        await Future<void>.delayed(Duration(milliseconds: 500 * (attempt + 1)));
      }
    }

    final metadata = user.userMetadata ?? const <String, dynamic>{};
    final name = [
      metadata['first_name'],
      metadata['last_name'],
    ].whereType<String>().where((part) => part.trim().isNotEmpty).join(' ');
    final emailName = user.email?.split('@').first;
    try {
      await _client.from('moments').insert({
        'user_id': user.id,
        'author_name': name.isNotEmpty
            ? name
            : (emailName ?? 'UNIbite student'),
        'caption': caption.trim(),
        'image_path': path,
      });
    } catch (_) {
      await _client.storage.from('moments').remove([path]);
      rethrow;
    }
  }

  Future<void> setLiked({required String momentId, required bool liked}) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) throw const AuthException('Sign in to like a moment.');
    if (liked) {
      await _client
          .from('moment_likes')
          .upsert(
            {'moment_id': momentId, 'user_id': userId},
            onConflict: 'moment_id,user_id',
            ignoreDuplicates: true,
          );
    } else {
      await _client
          .from('moment_likes')
          .delete()
          .eq('moment_id', momentId)
          .eq('user_id', userId);
    }
  }

  String _extension(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    return const {'jpg', 'jpeg', 'png', 'webp'}.contains(ext) ? ext : 'jpg';
  }
}
