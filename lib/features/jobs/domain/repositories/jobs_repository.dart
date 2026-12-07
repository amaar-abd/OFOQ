import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/domain/entities/job_category.dart';
import 'package:ofoq/features/jobs/domain/entities/job_filters.dart';

abstract class JobsRepository {
  Future<List<Job>> getPublishedJobs();
  Future<Job?> getJobById(String jobId);
  Future<List<Job>> searchJobs(JobFilters filters);
  Future<List<JobCategory>> getMainCategories();
}
