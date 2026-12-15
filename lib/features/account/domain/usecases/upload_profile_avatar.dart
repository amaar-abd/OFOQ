
import 'dart:typed_data';

import 'package:ofoq/features/account/domain/repositories/profile_repository.dart';

class UploadProfileAvatar {
  final ProfileRepository repository;

  UploadProfileAvatar(this.repository);

  Future<String> call({
    required Uint8List bytes,
    required String extension,
  }) {
    return repository.uploadAvatar(
      bytes: bytes,
      extension: extension,
    );
  }
}
