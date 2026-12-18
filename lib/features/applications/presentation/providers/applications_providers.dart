import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ofoq/core/providers/supabase_provider.dart';

import '../../data/datasources/applications_remote_data_source.dart';
import '../../data/repositories/applications_repository_impl.dart';
import '../../domain/entities/job_application.dart';
import '../../domain/repositories/applications_repository.dart';
import '../../domain/usecases/apply_to_job.dart';
import '../../domain/usecases/check_application_status.dart';
import '../../domain/usecases/get_application_details.dart';
import '../../domain/usecases/get_application_history.dart';
import '../../domain/usecases/get_my_applications.dart';
import '../../domain/usecases/withdraw_application.dart';

final applicationsRemoteDataSourceProvider =
    Provider<ApplicationsRemoteDataSource>((ref) {
  return ApplicationsRemoteDataSource(
    ref.watch(supabaseClientProvider),
  );
});

final applicationsRepositoryProvider =
    Provider<ApplicationsRepository>((ref) {
  return ApplicationsRepositoryImpl(
    ref.watch(applicationsRemoteDataSourceProvider),
  );
});

// Use Cases

final applyToJobProvider = Provider<ApplyToJob>((ref) {
  return ApplyToJob(
    ref.watch(applicationsRepositoryProvider),
  );
});

final checkApplicationStatusProvider =
    Provider<CheckApplicationStatus>((ref) {
  return CheckApplicationStatus(
    ref.watch(applicationsRepositoryProvider),
  );
});

final getMyApplicationsProvider = Provider<GetMyApplications>((ref) {
  return GetMyApplications(
    ref.watch(applicationsRepositoryProvider),
  );
});

final getApplicationDetailsProvider =
    Provider<GetApplicationDetails>((ref) {
  return GetApplicationDetails(
    ref.watch(applicationsRepositoryProvider),
  );
});

final getApplicationHistoryProvider =
    Provider<GetApplicationHistory>((ref) {
  return GetApplicationHistory(
    ref.watch(applicationsRepositoryProvider),
  );
});

final withdrawApplicationProvider = Provider<WithdrawApplication>((ref) {
  return WithdrawApplication(
    ref.watch(applicationsRepositoryProvider),
  );
});

// State Providers

final hasAppliedProvider =
    FutureProvider.family<bool, String>((ref, jobId) {
  return ref.watch(checkApplicationStatusProvider)(jobId);
});

final myApplicationsProvider =
    FutureProvider<List<JobApplication>>((ref) {
  return ref.watch(getMyApplicationsProvider)();
});

final applicationDetailsProvider =
    FutureProvider.family<JobApplication, String>((ref, applicationId) {
  return ref.watch(getApplicationDetailsProvider)(applicationId);
});

final applicationHistoryProvider =
    FutureProvider.family<List<Map<String, dynamic>>, String>(
  (ref, applicationId) {
    return ref.watch(getApplicationHistoryProvider)(applicationId);
  },
);