
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'applications_providers.dart';

class ApplicationsNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> apply({
    required String jobId,
    required String applicantId,
    required String? cvPath,
    String? coverLetter,
  }) async {
    state = const AsyncLoading();

    try {
      await ref.read(applyToJobProvider)(
        jobId: jobId,
        applicantId: applicantId,
        cvPath: cvPath,
        coverLetter: coverLetter,
      );

      ref.invalidate(hasAppliedProvider(jobId));
      ref.invalidate(myApplicationsProvider);

      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  Future<void> withdraw({
    required String applicationId,
    required String jobId,
  }) async {
    state = const AsyncLoading();

    try {
      await ref.read(withdrawApplicationProvider)(applicationId);
      ref.invalidate(hasAppliedProvider(jobId));

      ref.invalidate(applicationDetailsProvider(applicationId));
      ref.invalidate(applicationHistoryProvider(applicationId));
      ref.invalidate(myApplicationsProvider);
      ref.invalidate(hasAppliedProvider(jobId));

      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  void reset() {
    state = const AsyncData(null);
  }
}

final applicationsNotifierProvider =
    AsyncNotifierProvider<ApplicationsNotifier, void>(
  ApplicationsNotifier.new,
);
