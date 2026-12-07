import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/domain/entities/job_filters.dart';
import 'package:ofoq/features/jobs/domain/repositories/jobs_repository.dart';

class SearchJobs {
  final JobsRepository repository;

  const SearchJobs(this.repository);

  Future<List<Job>> call(JobFilters filters) {
    return repository.searchJobs(filters);
  }
}
