import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ofoq/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:ofoq/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:ofoq/features/profile/domain/entities/user_profile.dart';
import 'package:ofoq/features/profile/domain/repositories/profile_repository.dart';
import 'package:ofoq/features/profile/domain/usecases/get_user_profile.dart';
import 'package:ofoq/features/profile/domain/usecases/update_user_profile.dart';
import 'package:ofoq/core/providers/supabase_provider.dart';

final profileRemoteDataSourceProvider = Provider<ProfileRemoteDataSource>((
  ref,
) {
  final client = ref.watch(supabaseClientProvider);
  return ProfileRemoteDataSource(client);
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final remoteDataSource = ref.watch(profileRemoteDataSourceProvider);
  return ProfileRepositoryImpl(remoteDataSource);
});

final getUserProfileUseCaseProvider = Provider<GetUserProfile>((ref) {
  return GetUserProfile(ref.watch(profileRepositoryProvider));
});

final updateUserProfileUseCaseProvider = Provider<UpdateUserProfile>((ref) {
  return UpdateUserProfile(ref.watch(profileRepositoryProvider));
});

final profileNotifierProvider =
    AsyncNotifierProvider<ProfileNotifier, UserProfile>(ProfileNotifier.new);



class ProfileNotifier extends AsyncNotifier<UserProfile> {
  @override
  Future<UserProfile> build() async {
    return ref.read(getUserProfileUseCaseProvider)();
  }

  Future<void> updateProfile(UserProfile profile) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() {
      return ref.read(updateUserProfileUseCaseProvider)(profile);
    });
  }

  Future<void> refreshProfile() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() {
      return ref.read(getUserProfileUseCaseProvider)();
    });
  }
}
