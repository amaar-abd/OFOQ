
import 'package:ofoq/features/account/domain/entities/user_profile.dart';

abstract class ProfileRepository {
  Future<UserProfile> getUserProfile();

  Future<UserProfile> updateUserProfile(UserProfile profile);
}
