
import 'dart:typed_data';

import 'package:ofoq/features/account/domain/repositories/profile_repository.dart';

class UploadProfileCv {
  final ProfileRepository repository;

  UploadProfileCv(this.repository);

  Future<String> call({
    required Uint8List bytes,
  }) {
    return repository.uploadCv(bytes: bytes);
  }
}
