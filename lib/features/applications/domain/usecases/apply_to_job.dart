import '../repositories/applications_repository.dart';

class ApplyToJob {
  final ApplicationsRepository repository;

  ApplyToJob(this.repository);

  Future<void> call({
    required String jobId,
    required String applicantId,
    required String? cvPath,
    String? coverLetter,
  }) {
    return repository.applyToJob(
      jobId: jobId,
      applicantId: applicantId,
      cvPath: cvPath,
      coverLetter: coverLetter,
    );
  }
}