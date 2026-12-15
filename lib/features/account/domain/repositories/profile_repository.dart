
import 'dart:typed_data';

import 'package:ofoq/features/account/domain/entities/user_profile.dart';

abstract class ProfileRepository {
  Future<UserProfile> getUserProfile();

  Future<UserProfile> updateUserProfile(UserProfile profile);


  Future<String> uploadAvatar({
    required Uint8List bytes,
    required String extension,
  });

  Future<String> uploadCv({
    required Uint8List bytes,
  });

  Future<String> getCvSignedUrl(String path);
}
