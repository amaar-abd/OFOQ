import 'dart:typed_data';

import 'package:ofoq/core/errors/app_exception.dart';
import 'package:ofoq/core/errors/supabase_exception_mapper.dart';
import 'package:ofoq/features/account/data/datasources/profile_remote_data_source.dart';
import 'package:ofoq/features/account/data/models/user_profile_model.dart';
import 'package:ofoq/features/account/domain/entities/user_profile.dart';
import 'package:ofoq/features/account/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  Future<T> _execute<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on AppException {
      rethrow;
    } catch (error) {
      throw SupabaseExceptionMapper.map(error);
    }
  }

  @override
  Future<UserProfile> getUserProfile() {
    return _execute(() async {
      return await remoteDataSource.getUserProfile();
    });
  }

  @override
  Future<UserProfile> updateUserProfile(UserProfile profile) {
    return _execute(() async {
      final model = UserProfileModel(
        id: profile.id,
        fullName: profile.fullName,
        headline: profile.headline,
        summary: profile.summary,
        phone: profile.phone,
        whatsapp: profile.whatsapp,
        country: profile.country,
        city: profile.city,
        avatarPath: profile.avatarPath,
        linkedinUrl: profile.linkedinUrl,
        portfolioUrl: profile.portfolioUrl,
      );

      return await remoteDataSource.updateUserProfile(model.toJson());
    });
  }


  @override
  Future<String> uploadAvatar({
    required Uint8List bytes,
    required String extension,
  }) {
    return _execute(() {
      return remoteDataSource.uploadAvatar(
        bytes: bytes,
        extension: extension,
      );
    });
  }

  @override
  Future<String> uploadCv({
    required Uint8List bytes,
  }) {
    return _execute(() {
      return remoteDataSource.uploadCv(bytes: bytes);
    });
  }

  @override
  Future<String> getCvSignedUrl(String path) {
    return _execute(() {
      return remoteDataSource.getCvSignedUrl(path);
    });
  }
}
