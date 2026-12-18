import '../repositories/applications_repository.dart';

class GetApplicationHistory {
  final ApplicationsRepository repository;

  GetApplicationHistory(this.repository);

  Future<List<Map<String, dynamic>>> call(String applicationId) {
    return repository.getApplicationHistory(applicationId);
  }
}