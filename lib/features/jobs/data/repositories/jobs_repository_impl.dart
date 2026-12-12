import 'package:ofoq/features/jobs/data/datasources/jobs_remote_data_source.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/domain/entities/job_category.dart';
import 'package:ofoq/features/jobs/domain/entities/job_filters.dart';
import 'package:ofoq/features/jobs/domain/repositories/jobs_repository.dart';

class JobsRepositoryImpl implements JobsRepository {
  final JobsRemoteDataSource remoteDataSource;

  const JobsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Job>> getPublishedJobs() async {
    return await remoteDataSource.getPublishedJobs();
  }

  @override
  Future<Job?> getJobById(String jobId) async {
    return remoteDataSource.getJobById(jobId);
  }

  @override
  Future<List<Job>> searchJobs(JobFilters filters) async {
    return remoteDataSource.searchJobs(filters);
  }

  @override
  Future<List<JobCategory>> getMainCategories() async {
    return remoteDataSource.getMainCategories();
  }

  @override
  Future<Set<String>> getSavedJobIds() {
    return remoteDataSource.getSavedJobIds();
  }

  @override
  Future<void> saveJob(String jobId) {
    return remoteDataSource.saveJob(jobId);
  }

  @override
  Future<void> removeSavedJob(String jobId) {
    return remoteDataSource.removeSavedJob(jobId);
  }

  @override
  Future<List<Job>> getSavedJobs() {
    return remoteDataSource.getSavedJobs();
  }
}
