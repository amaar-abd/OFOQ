import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ofoq/features/jobs/presentation/providers/jobs_providers.dart';

final savedJobsProvider = AsyncNotifierProvider<SavedJobsNotifier, Set<String>>(
  SavedJobsNotifier.new,
);

class SavedJobsNotifier extends AsyncNotifier<Set<String>> {
  final Set<String> _pendingJobIds = {};

  @override
  Future<Set<String>> build() async {
    final repository = ref.watch(jobsRepositoryProvider);
    return repository.getSavedJobIds();
  }

  Future<bool> toggle(String jobId) async {
    final savedIds = state.asData?.value ?? await future;

    if (!_pendingJobIds.add(jobId)) {
      return savedIds.contains(jobId);
    }

    final repository = ref.read(jobsRepositoryProvider);
    final shouldSave = !savedIds.contains(jobId);

    try {
      if (shouldSave) {
        await repository.saveJob(jobId);
      } else {
        await repository.removeSavedJob(jobId);
      }
      final latestIds = state.asData?.value ?? savedIds;
      final updatedIds = {...latestIds};

      if (shouldSave) {
        updatedIds.add(jobId);
      } else {
        updatedIds.remove(jobId);
      }

      state = AsyncData(updatedIds);
      ref.invalidate(savedJobsListProvider);

      return shouldSave;
    } catch (error, stackTrace) {
      final latestIds = state.asData?.value ?? savedIds;
      state = AsyncData(latestIds);
      Error.throwWithStackTrace(error, stackTrace);
    } finally {
      _pendingJobIds.remove(jobId);
    }
  }
}
