import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/domain/entities/job_category.dart';
import 'package:ofoq/features/jobs/domain/entities/job_filters.dart';

abstract class JobsRepository {
  Future<List<Job>> getPublishedJobs();
  Future<Job?> getJobById(String jobId);
  Future<List<Job>> searchJobs(JobFilters filters);
  Future<List<JobCategory>> getMainCategories();

  Future<Set<String>> getSavedJobIds();
  Future<void> saveJob(String jobId);
  Future<void> removeSavedJob(String jobId);
  Future<List<Job>> getSavedJobs();
}
