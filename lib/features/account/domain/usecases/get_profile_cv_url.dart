
import 'package:ofoq/features/account/domain/repositories/profile_repository.dart';

class GetProfileCvUrl {
  final ProfileRepository repository;

  GetProfileCvUrl(this.repository);

  Future<String> call(String path) {
    return repository.getCvSignedUrl(path);
  }
}
