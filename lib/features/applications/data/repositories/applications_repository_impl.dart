import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/job_application.dart';
import '../../domain/repositories/applications_repository.dart';
import '../datasources/applications_remote_data_source.dart';
import '../models/job_application_model.dart';

class ApplicationsRepositoryImpl implements ApplicationsRepository {
  final ApplicationsRemoteDataSource remoteDataSource;

  ApplicationsRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> applyToJob({
    required String jobId,
    required String applicantId,
    required String? cvPath,
    String? coverLetter,
  }) async {
    try {
      await remoteDataSource.applyToJob(
        jobId: jobId,
        applicantId: applicantId,
        cvPath: cvPath,
        coverLetter: coverLetter,
      );
    } on PostgrestException catch (error) {
      if (error.code == '23505') {
        throw const ApplicationAlreadyExistsException();
      }
      rethrow;
    }
  }

  @override
  Future<bool> hasApplied(String jobId) {
    return remoteDataSource.hasApplied(jobId);
  }

  @override
  Future<List<JobApplication>> getMyApplications() async {
    final result = await remoteDataSource.getMyApplications();

    return result.map(JobApplicationModel.fromJson).toList();
  }

  @override
  Future<JobApplication> getApplicationById(String applicationId) async {
    final result =
        await remoteDataSource.getApplicationById(applicationId);

    return JobApplicationModel.fromJson(result);
  }

  @override
  Future<List<Map<String, dynamic>>> getApplicationHistory(
    String applicationId,
  ) {
    return remoteDataSource.getApplicationHistory(applicationId);
  }

  @override
  Future<void> withdrawApplication(String applicationId) {
    return remoteDataSource.withdrawApplication(applicationId);
  }
}

class ApplicationAlreadyExistsException implements Exception {
  const ApplicationAlreadyExistsException();
}