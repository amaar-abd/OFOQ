import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ofoq/core/providers/supabase_provider.dart';

import 'package:ofoq/features/jobs/data/datasources/jobs_remote_data_source.dart';
import 'package:ofoq/features/jobs/data/repositories/jobs_repository_impl.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/domain/entities/job_category.dart';
import 'package:ofoq/features/jobs/domain/entities/job_filters.dart';
import 'package:ofoq/features/jobs/domain/repositories/jobs_repository.dart';
import 'package:ofoq/features/jobs/domain/usecases/get_job_by_id.dart';
import 'package:ofoq/features/jobs/domain/usecases/get_main_categories.dart';
import 'package:ofoq/features/jobs/domain/usecases/get_published_jobs.dart';
import 'package:ofoq/features/jobs/domain/usecases/search_jobs.dart';

final jobsRemoteDataSourceProvider = Provider<JobsRemoteDataSource>((ref) {
  final client = ref.watch(supabaseClientProvider);

  return JobsRemoteDataSource(client);
});

final jobsRepositoryProvider = Provider<JobsRepository>((ref) {
  final remoteDataSource = ref.watch(jobsRemoteDataSourceProvider);

  return JobsRepositoryImpl(remoteDataSource);
});

final getPublishedJobsProvider = Provider<GetPublishedJobs>((ref) {
  final repository = ref.watch(jobsRepositoryProvider);

  return GetPublishedJobs(repository);
});

final getJobByIdProvider = Provider<GetJobById>((ref) {
  final repository = ref.watch(jobsRepositoryProvider);

  return GetJobById(repository);
});

final publishedJobsProvider = FutureProvider<List<Job>>((ref) async {
  final getPublishedJobs = ref.watch(getPublishedJobsProvider);

  return getPublishedJobs();
});

final jobDetailsProvider = FutureProvider.family<Job?, String>((
  ref,
  jobId,
) async {
  final getJobById = ref.watch(getJobByIdProvider);

  return getJobById(jobId);
});

final searchJobsProvider = Provider<SearchJobs>((ref) {
  final repository = ref.watch(jobsRepositoryProvider);
  return SearchJobs(repository);
});

final filteredJobsProvider = FutureProvider.family<List<Job>, JobFilters>((
  ref,
  filters,
) async {
  final searchJobs = ref.watch(searchJobsProvider);
  return searchJobs(filters);
});

final getMainCategoriesProvider = Provider<GetMainCategories>((ref) {
  final repository = ref.watch(jobsRepositoryProvider);
  return GetMainCategories(repository);
});

final mainCategoriesProvider = FutureProvider<List<JobCategory>>((ref) async {
  final getMainCategories = ref.watch(getMainCategoriesProvider);
  return getMainCategories();
});


final savedJobsListProvider = FutureProvider<List<Job>>((ref) async {
  final repository = ref.watch(jobsRepositoryProvider);
  return repository.getSavedJobs();
});