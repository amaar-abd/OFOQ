import 'package:ofoq/features/profile/domain/entities/user_profile.dart';
import 'package:ofoq/features/profile/domain/repositories/profile_repository.dart';

class GetUserProfile {
  final ProfileRepository repository;

  GetUserProfile(this.repository);

  Future<UserProfile> call() {
    return repository.getUserProfile();
  }
}
