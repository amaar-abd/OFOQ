import 'package:supabase_flutter/supabase_flutter.dart';

class ApplicationsRemoteDataSource {
  final SupabaseClient supabase;

  ApplicationsRemoteDataSource(this.supabase);

  Future<void> applyToJob({
    required String jobId,
    required String applicantId,
    required String? cvPath,
    String? coverLetter,
  }) async {
    await supabase.from('job_applications').insert({
      'job_id': jobId,
      'applicant_id': applicantId,
      'cv_path': cvPath,
      'cover_letter': coverLetter?.trim().isEmpty == true
          ? null
          : coverLetter?.trim(),
      'status': 'applied',
      'applied_at': DateTime.now().toUtc().toIso8601String(),
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    });
  }

  Future<bool> hasApplied(String jobId) async {
    final userId = supabase.auth.currentUser?.id;

    if (userId == null) {
      throw const AuthException('User is not authenticated');
    }

    final result = await supabase
        .from('job_applications')
        .select('id')
        .eq('job_id', jobId)
        .eq('applicant_id', userId)
        .maybeSingle();

    return result != null;
  }

  Future<List<Map<String, dynamic>>> getMyApplications() async {
    final userId = supabase.auth.currentUser?.id;

    if (userId == null) {
      throw const AuthException('User is not authenticated');
    }

    final result = await supabase
        .from('job_applications')
        .select('''
          *,
          jobs (
            title_ar,
            title_en,
            country,
            city,
            employment_type,
            workplace_type,
            companies (
              name,
              logo_path
            )
          )
        ''')
        .eq('applicant_id', userId)
        .order('applied_at', ascending: false);

    return List<Map<String, dynamic>>.from(result);
  }

  Future<Map<String, dynamic>> getApplicationById(
    String applicationId,
  ) async {
    final result = await supabase
        .from('job_applications')
        .select('''
          *,
          jobs (
            *,
            companies (
              name,
              logo_path
            )
          )
        ''')
        .eq('id', applicationId)
        .single();

    return Map<String, dynamic>.from(result);
  }

  Future<List<Map<String, dynamic>>> getApplicationHistory(
    String applicationId,
  ) async {
    final result = await supabase
        .from('application_status_history')
        .select()
        .eq('application_id', applicationId)
        .order('created_at', ascending: true);

    return List<Map<String, dynamic>>.from(result);
  }

  Future<void> withdrawApplication(String applicationId) async {
    await supabase.rpc(
      'withdraw_application',
      params: {
        'p_application_id': applicationId,
      },
    );
  }
}