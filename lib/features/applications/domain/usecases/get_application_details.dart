import '../entities/job_application.dart';
import '../repositories/applications_repository.dart';

class GetApplicationDetails {
  final ApplicationsRepository repository;

  GetApplicationDetails(this.repository);

  Future<JobApplication> call(String applicationId) {
    return repository.getApplicationById(applicationId);
  }
}