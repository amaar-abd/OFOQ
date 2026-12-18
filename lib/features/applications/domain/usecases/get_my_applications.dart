import '../entities/job_application.dart';
import '../repositories/applications_repository.dart';

class GetMyApplications {
  final ApplicationsRepository repository;

  GetMyApplications(this.repository);

  Future<List<JobApplication>> call() {
    return repository.getMyApplications();
  }
}