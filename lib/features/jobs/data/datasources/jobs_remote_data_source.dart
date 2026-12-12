import 'package:ofoq/features/jobs/data/models/job_category_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ofoq/features/jobs/data/models/job_model.dart';
import 'package:ofoq/features/jobs/domain/entities/job_filters.dart';

class JobsRemoteDataSource {
  final SupabaseClient client;

  const JobsRemoteDataSource(this.client);

  static const String _jobSelection = '''
    *,
    companies (
      name,
      logo_path
    ),
    job_categories (
      name
    ),
    job_skills (
      skills (
        name
      )
    )
  ''';

  Future<List<JobModel>> getPublishedJobs() async {
    final response = await client
        .from('jobs')
        .select(_jobSelection)
        .eq('status', 'published')
        .order('published_at', ascending: false);

    return response.map((json) => JobModel.fromJson(json)).toList();
  }

  Future<JobModel?> getJobById(String jobId) async {
    final response = await client
        .from('jobs')
        .select(_jobSelection)
        .eq('id', jobId)
        .eq('status', 'published')
        .maybeSingle();

    if (response == null) return null;

    return JobModel.fromJson(response);
  }

  Future<List<JobModel>> searchJobs(JobFilters filters) async {
    var query = client
        .from('jobs')
        .select(_jobSelection)
        .eq('status', 'published');

    if (filters.searchQuery != null && filters.searchQuery!.trim().isNotEmpty) {
      query = query.ilike('title', '%${filters.searchQuery!.trim()}%');
    }

    if (filters.city != null && filters.city!.trim().isNotEmpty) {
      query = query.ilike('city', '%${filters.city!.trim()}%');
    }

    if (filters.workplaceType != null) {
      query = query.eq('workplace_type', filters.workplaceType!);
    }

    if (filters.employmentType != null) {
      query = query.eq('employment_type', filters.employmentType!);
    }

    if (filters.experienceLevel != null) {
      query = query.eq('experience_level', filters.experienceLevel!);
    }

    if (filters.categoryId != null) {
      query = query.eq('category_id', filters.categoryId!);
    }

    if (filters.minSalary != null) {
      query = query.gte('salary_max', filters.minSalary!);
    }

    if (filters.maxSalary != null) {
      query = query.lte('salary_min', filters.maxSalary!);
    }

    final from = filters.page * filters.pageSize;
    final to = from + filters.pageSize - 1;

    final response = await query
        .order('published_at', ascending: !filters.newestFirst)
        .range(from, to);

    return response.map((json) => JobModel.fromJson(json)).toList();
  }

  Future<List<JobCategoryModel>> getMainCategories() async {
    final response = await client
        .from('job_categories')
        .select('id, name, slug')
        .isFilter('parent_id', null)
        .eq('is_active', true)
        .order('name');

    return response.map((json) => JobCategoryModel.fromJson(json)).toList();
  }

  Future<Set<String>> getSavedJobIds() async {
    final userId = client.auth.currentUser?.id;

    if (userId == null) return {};

    final response = await client
        .from('saved_jobs')
        .select('job_id')
        .eq('user_id', userId);

    return response.map((row) => row['job_id'] as String).toSet();
  }

  Future<void> saveJob(String jobId) async {
    final userId = client.auth.currentUser?.id;

    if (userId == null) {
      throw Exception('User is not authenticated');
    }

    await client.from('saved_jobs').insert({
      'user_id': userId,
      'job_id': jobId,
    });
  }

  Future<void> removeSavedJob(String jobId) async {
    final userId = client.auth.currentUser?.id;

    if (userId == null) {
      throw Exception('User is not authenticated');
    }

    await client
        .from('saved_jobs')
        .delete()
        .eq('user_id', userId)
        .eq('job_id', jobId);
  }

  Future<List<JobModel>> getSavedJobs() async {
    final userId = client.auth.currentUser?.id;

    if (userId == null) return [];

    final response = await client
        .from('saved_jobs')
        .select('created_at, jobs($_jobSelection)')
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    final jobs = <JobModel>[];

    for (final row in response) {
      final jobJson = row['jobs'];

      if (jobJson == null) continue;

      jobs.add(JobModel.fromJson(Map<String, dynamic>.from(jobJson as Map)));
    }

    return jobs;
  }
}
