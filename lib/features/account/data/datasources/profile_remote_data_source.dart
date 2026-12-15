
import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ofoq/features/account/data/models/user_profile_model.dart';

class ProfileRemoteDataSource {
  final SupabaseClient client;

  ProfileRemoteDataSource(this.client);

  Future<UserProfileModel> getUserProfile() async {
    final userId = client.auth.currentUser?.id;

    if (userId == null) {
      throw const AuthException('User is not authenticated.');
    }

    final response = await client
        .from('profiles')
        .select()
        .eq('id', userId)
        .single();

    return UserProfileModel.fromJson(response);
  }

  Future<UserProfileModel> updateUserProfile(
    Map<String, dynamic> data,
  ) async {
    final userId = client.auth.currentUser?.id;

    if (userId == null) {
      throw const AuthException('User is not authenticated.');
    }

    final response = await client
        .from('profiles')
        .update(data)
        .eq('id', userId)
        .select()
        .single();

    return UserProfileModel.fromJson(response);
  }



  // Upload profile avatar to public storage.
  Future<String> uploadAvatar({
    required Uint8List bytes,
    required String extension,
  }) async {
    final userId = _requireUserId();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final path = '$userId/avatar_$timestamp.$extension';

    await client.storage.from('avatars').uploadBinary(
      path,
      bytes,
      fileOptions: FileOptions(
        contentType: _imageContentType(extension),
        upsert: false,
      ),
    );

    return path;
  }

  // Upload CV to private storage.
  Future<String> uploadCv({
    required Uint8List bytes,
  }) async {
    final userId = _requireUserId();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final path = '$userId/cv_$timestamp.pdf';

    await client.storage.from('cvs').uploadBinary(
      path,
      bytes,
      fileOptions: const FileOptions(
        contentType: 'application/pdf',
        upsert: false,
      ),
    );

    return path;
  }

  // Generate a temporary URL for private CV preview/download.
  Future<String> getCvSignedUrl(String path) async {
    return client.storage.from('cvs').createSignedUrl(
      path,
      600,
    );
  }

  String _requireUserId() {
    final userId = client.auth.currentUser?.id;

    if (userId == null) {
      throw const AuthException('User is not authenticated.');
    }

    return userId;
  }

  String _imageContentType(String extension) {
    switch (extension.toLowerCase()) {
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'gif':
        return 'image/gif';
      default:
        return 'image/jpeg';
    }
  }
}
