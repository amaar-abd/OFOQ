import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/jobs/presentation/providers/jobs_providers.dart';
import 'package:ofoq/features/jobs/presentation/widgets/job_card.dart';
import 'package:ofoq/core/routes/reouter_path.dart';
import 'package:ofoq/features/jobs/presentation/widgets/job_card_skeleton.dart';

class SavedJobsScreen extends ConsumerWidget {
  const SavedJobsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobsAsync = ref.watch(savedJobsListProvider);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: Text(
          'saved_jobs.title'.tr(),
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: colors.primary,
          ),
        ),
        backgroundColor: colors.surface,
        elevation: 0,
      ),
      body: jobsAsync.when(
        loading: () => ListView.separated(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.contentHorizontal,
            vertical: AppDimensions.spaceM,
          ),
          itemCount: 5,
          separatorBuilder: (_, _) => SizedBox(height: AppDimensions.spaceCard),
          itemBuilder: (_, _) => const JobCardSkeleton(),
        ),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: EdgeInsets.all(AppDimensions.pageHorizontal),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  size: AppDimensions.iconEmptyState,
                  color: colors.error,
                ),
                SizedBox(height: AppDimensions.spaceM),
                Text(
                  'saved_jobs.load_error'.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
                SizedBox(height: AppDimensions.spaceM),
                FilledButton(
                  onPressed: () => ref.invalidate(savedJobsListProvider),
                  child: Text('common.retry'.tr()),
                ),
              ],
            ),
          ),
        ),
        data: (jobs) {
          if (jobs.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(AppDimensions.pageHorizontal),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.bookmark_border_rounded,
                      size: AppDimensions.iconEmptyIllustration,
                      color: colors.onSurfaceVariant,
                    ),
                    SizedBox(height: AppDimensions.spaceL),
                    Text(
                      'saved_jobs.empty_title'.tr(),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: AppDimensions.spaceS),
                    Text(
                      'saved_jobs.empty_subtitle'.tr(),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(savedJobsListProvider);
              await ref.read(savedJobsListProvider.future);
            },
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                AppDimensions.contentHorizontal,
                AppDimensions.spaceM,
                AppDimensions.contentHorizontal,
                AppDimensions.pageBottom,
              ),
              itemCount: jobs.length,
              separatorBuilder: (_, _) =>
                  SizedBox(height: AppDimensions.spaceCard),
              itemBuilder: (context, index) {
                final job = jobs[index];

                return JobCard(
                  job: job,
                  onTap: () {
                    context.push('${RouterPath.jobsScreen}/${job.id}');
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
