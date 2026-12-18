import '../repositories/applications_repository.dart';

class WithdrawApplication {
  final ApplicationsRepository repository;

  WithdrawApplication(this.repository);

  Future<void> call(String applicationId) {
    return repository.withdrawApplication(applicationId);
  }
}