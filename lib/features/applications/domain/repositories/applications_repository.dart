import '../entities/job_application.dart';

abstract class ApplicationsRepository {
  Future<void> applyToJob({
    required String jobId,
    required String applicantId,
    required String? cvPath,
    String? coverLetter,
  });

  Future<bool> hasApplied(String jobId);

  Future<List<JobApplication>> getMyApplications();

  Future<JobApplication> getApplicationById(String applicationId);

  Future<List<Map<String, dynamic>>> getApplicationHistory(
    String applicationId,
  );

  Future<void> withdrawApplication(String applicationId);
}