
import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/domain/repositories/jobs_repository.dart';

class GetPublishedJobs {
  final JobsRepository repository;

  const GetPublishedJobs(this.repository);

  Future<List<Job>> call() {
    return repository.getPublishedJobs();
  }
}
