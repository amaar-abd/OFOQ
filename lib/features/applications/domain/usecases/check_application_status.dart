import '../repositories/applications_repository.dart';

class CheckApplicationStatus {
  final ApplicationsRepository repository;

  CheckApplicationStatus(this.repository);

  Future<bool> call(String jobId) {
    return repository.hasApplied(jobId);
  }
}