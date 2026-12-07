
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ofoq/features/profile/data/models/user_profile_model.dart';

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
}
