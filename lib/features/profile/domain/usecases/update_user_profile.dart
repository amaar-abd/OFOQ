import 'package:ofoq/features/profile/domain/entities/user_profile.dart';
import 'package:ofoq/features/profile/domain/repositories/profile_repository.dart';

class UpdateUserProfile {
  final ProfileRepository repository;

  UpdateUserProfile(this.repository);

  Future<UserProfile> call(UserProfile profile) {
    return repository.updateUserProfile(profile);
  }
}
