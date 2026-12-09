import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/jobs/presentation/providers/saved_jobs_provider.dart';

class SavedJobButton extends ConsumerWidget {
  final String jobId;
  final double? iconSize;

  const SavedJobButton({super.key, required this.jobId, this.iconSize});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final savedAsync = ref.watch(savedJobsProvider);

    final isSaved = savedAsync.asData?.value.contains(jobId) ?? false;

    return IconButton(
      tooltip: isSaved ? 'saved_jobs.remove'.tr() : 'saved_jobs.save'.tr(),
      onPressed: savedAsync.isLoading
          ? null
          : savedAsync.hasError
          ? () => ref.invalidate(savedJobsProvider)
          : () async {
              try {
                final saved = await ref
                    .read(savedJobsProvider.notifier)
                    .toggle(jobId);

                if (!context.mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      saved
                          ? 'saved_jobs.saved_success'.tr()
                          : 'saved_jobs.removed_success'.tr(),
                    ),
                  ),
                );
              } catch (_) {
                if (!context.mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('saved_jobs.save_error'.tr())),
                );
              }
            },
      icon: Icon(
        isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
        color: isSaved ? colors.secondary : colors.onSurfaceVariant,
        size: iconSize ?? AppDimensions.iconMedium,
      ),
    );
  }
}
