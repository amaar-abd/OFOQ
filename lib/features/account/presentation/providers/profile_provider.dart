import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ofoq/core/providers/supabase_provider.dart';
import 'package:ofoq/features/account/data/datasources/profile_remote_data_source.dart';
import 'package:ofoq/features/account/data/repositories/profile_repository_impl.dart';
import 'package:ofoq/features/account/domain/entities/user_profile.dart';
import 'package:ofoq/features/account/domain/repositories/profile_repository.dart';
import 'package:ofoq/features/account/domain/usecases/get_user_profile.dart';
import 'package:ofoq/features/account/domain/usecases/update_user_profile.dart';
import 'package:ofoq/features/account/domain/usecases/upload_profile_avatar.dart';
import 'package:ofoq/features/account/domain/usecases/upload_profile_cv.dart';
import 'package:ofoq/features/account/domain/usecases/get_profile_cv_url.dart';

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

final uploadProfileAvatarUseCaseProvider = Provider<UploadProfileAvatar>((ref) {
  return UploadProfileAvatar(ref.watch(profileRepositoryProvider));
});

final uploadProfileCvUseCaseProvider = Provider<UploadProfileCv>((ref) {
  return UploadProfileCv(ref.watch(profileRepositoryProvider));
});

final getProfileCvUrlUseCaseProvider = Provider<GetProfileCvUrl>((ref) {
  return GetProfileCvUrl(ref.watch(profileRepositoryProvider));
});

final profileNotifierProvider =
    AsyncNotifierProvider<ProfileNotifier, UserProfile>(ProfileNotifier.new);

class ProfileNotifier extends AsyncNotifier<UserProfile> {
  @override
  Future<UserProfile> build() {
    return ref.read(getUserProfileUseCaseProvider)();
  }

  UserProfile _getCurrentProfile() {
    return switch (state) {
      AsyncData(:final value) => value,
      _ => throw StateError('Profile is not loaded.'),
    };
  }

  Future<void> updateProfile(UserProfile profile) async {
    final updatedProfile = await ref.read(updateUserProfileUseCaseProvider)(
      profile,
    );

    state = AsyncData(updatedProfile);
  }

  Future<void> updateAvatar({
    required Uint8List bytes,
    required String extension,
  }) async {
    final currentProfile = _getCurrentProfile();

    final avatarPath = await ref.read(uploadProfileAvatarUseCaseProvider)(
      bytes: bytes,
      extension: extension,
    );

    final updatedProfile = UserProfile(
      id: currentProfile.id,
      fullName: currentProfile.fullName,
      headline: currentProfile.headline,
      summary: currentProfile.summary,
      phone: currentProfile.phone,
      whatsapp: currentProfile.whatsapp,
      country: currentProfile.country,
      city: currentProfile.city,
      avatarPath: avatarPath,
      linkedinUrl: currentProfile.linkedinUrl,
      portfolioUrl: currentProfile.portfolioUrl,
      cvPath: currentProfile.cvPath,
    );

    final result = await ref.read(updateUserProfileUseCaseProvider)(
      updatedProfile,
    );

    state = AsyncData(result);
  }

  Future<void> updateCv({required Uint8List bytes}) async {
    final currentProfile = _getCurrentProfile();

    final cvPath = await ref.read(uploadProfileCvUseCaseProvider)(bytes: bytes);

    final updatedProfile = UserProfile(
      id: currentProfile.id,
      fullName: currentProfile.fullName,
      headline: currentProfile.headline,
      summary: currentProfile.summary,
      phone: currentProfile.phone,
      whatsapp: currentProfile.whatsapp,
      country: currentProfile.country,
      city: currentProfile.city,
      avatarPath: currentProfile.avatarPath,
      linkedinUrl: currentProfile.linkedinUrl,
      portfolioUrl: currentProfile.portfolioUrl,
      cvPath: cvPath,
    );

    final result = await ref.read(updateUserProfileUseCaseProvider)(
      updatedProfile,
    );

    state = AsyncData(result);
  }

  Future<String> getCvSignedUrl(String path) {
    return ref.read(getProfileCvUrlUseCaseProvider)(path);
  }

Future<UserProfile> saveProfileChanges({
    required UserProfile profile,
    Uint8List? avatarBytes,
    String? avatarExtension,
    Uint8List? cvBytes,
  }) async {
    var avatarPath = profile.avatarPath;
    var cvPath = profile.cvPath;

    // Upload avatar only when a new image was selected.
    if (avatarBytes != null) {
      if (avatarExtension == null || avatarExtension.isEmpty) {
        throw ArgumentError('Avatar extension is required.');
      }

      avatarPath = await ref.read(uploadProfileAvatarUseCaseProvider)(
        bytes: avatarBytes,
        extension: avatarExtension,
      );
    }

    // Upload CV only when a new PDF was selected.
    if (cvBytes != null) {
      cvPath = await ref.read(uploadProfileCvUseCaseProvider)(
        bytes: cvBytes,
      );
    }

    // Update the profile once, after all required uploads succeed.
    final finalProfile = UserProfile(
      id: profile.id,
      fullName: profile.fullName,
      headline: profile.headline,
      summary: profile.summary,
      phone: profile.phone,
      whatsapp: profile.whatsapp,
      country: profile.country,
      city: profile.city,
      avatarPath: avatarPath,
      linkedinUrl: profile.linkedinUrl,
      portfolioUrl: profile.portfolioUrl,
      cvPath: cvPath,
    );

    final result =
        await ref.read(updateUserProfileUseCaseProvider)(finalProfile);

    // Publish the new profile only after the database update succeeds.
    state = AsyncData(result);

    return result;
  }
  
  Future<void> refreshProfile() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(
      () => ref.read(getUserProfileUseCaseProvider)(),
    );
  }
}
