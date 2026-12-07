
import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/domain/repositories/jobs_repository.dart';

class GetJobById {
  final JobsRepository repository;

  const GetJobById(this.repository);

  Future<Job?> call(String jobId) {
    return repository.getJobById(jobId);
  }
}
