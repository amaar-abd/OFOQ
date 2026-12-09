import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/routes/reouter_path.dart';

import 'package:ofoq/features/jobs/presentation/providers/jobs_providers.dart';
import 'package:ofoq/features/jobs/presentation/widgets/job_card.dart';
import 'package:ofoq/features/jobs/presentation/widgets/job_card_skeleton.dart';

class JobsScreen extends ConsumerWidget {
  const JobsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobsAsync = ref.watch(publishedJobsProvider);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'jobs_screen.title'.tr(),
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: colors.primary,
          ),
        ),
        centerTitle: false,
        backgroundColor: colors.surface,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.refresh(publishedJobsProvider.future);
        },
        child: jobsAsync.when(
          loading: () => ListView.separated(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.contentHorizontal,
              vertical: AppDimensions.spaceM,
            ),
            itemCount: 5,
            separatorBuilder: (_, _) =>
                SizedBox(height: AppDimensions.spaceCard),
            itemBuilder: (_, _) => const JobCardSkeleton(),
          ),
          error: (_, _) =>
              _ErrorView(onRetry: () => ref.invalidate(publishedJobsProvider)),
          data: (jobs) {
            if (jobs.isEmpty) {
              return const _EmptyJobsView();
            }

            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppDimensions.contentHorizontal,
                      AppDimensions.spaceCardLarge,
                      AppDimensions.contentHorizontal,
                      AppDimensions.spaceS,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'jobs_screen.intro_title'.tr(),
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w900,
                            height: 1.35,
                            color: colors.primary,
                          ),
                        ),
                        SizedBox(height: AppDimensions.spaceS),
                        Text(
                          'jobs_screen.intro_subtitle'.tr(),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.6,
                          ),
                        ),
                        SizedBox(height: AppDimensions.spaceSection),

                        // Jobs count
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.horizontalGapCard,
                            vertical: AppDimensions.jobsCountVerticalPadding,
                          ),
                          decoration: BoxDecoration(
                            color: colors.surfaceTint.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusIcon,
                            ),
                            border: Border.all(
                              color: colors.surfaceTint.withValues(alpha: 0.12),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.work_outline_rounded,
                                size: AppDimensions.iconSmall,
                                color: colors.primary,
                              ),
                              SizedBox(width: AppDimensions.horizontalGapNine),
                              Text(
                                'jobs_screen.available_count'.tr(
                                  namedArgs: {'count': jobs.length.toString()},
                                ),
                                style: theme.textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: colors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: AppDimensions.spaceCardLarge),
                        Text(
                          'jobs_screen.latest'.tr(),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AppDimensions.fieldHorizontalPadding,
                    AppDimensions.spaceS,
                    AppDimensions.fieldHorizontalPadding,
                    AppDimensions.pageBottom,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final job = jobs[index];

                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: AppDimensions.spaceCard,
                        ),
                        child: JobCard(
                          job: job,
                          onTap: () {
                            context.push('${RouterPath.jobsScreen}/${job.id}');
                          },
                        ),
                      );
                    }, childCount: jobs.length),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _EmptyJobsView extends StatelessWidget {
  const _EmptyJobsView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: AppDimensions.height(130)),
        Icon(
          Icons.work_off_outlined,
          size: AppDimensions.emptyJobsIconSize,
          color: colors.onSurfaceVariant.withValues(alpha: 0.6),
        ),
        SizedBox(height: AppDimensions.spaceSection),
        Center(
          child: Text(
            'jobs_screen.empty_title'.tr(),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        SizedBox(height: AppDimensions.spaceS),
        Center(
          child: Text(
            'jobs_screen.empty_subtitle'.tr(),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.all(AppDimensions.radius(24)),
      children: [
        SizedBox(height: AppDimensions.height(100)),
        Icon(
          Icons.error_outline_rounded,
          size: AppDimensions.iconEmptyState,
          color: colors.error,
        ),
        SizedBox(height: AppDimensions.spaceL),
        Center(
          child: Text(
            'jobs_screen.error_title'.tr(),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        SizedBox(height: AppDimensions.spaceS),
        Text(
          'jobs_screen.error_subtitle'.tr(),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
        SizedBox(height: AppDimensions.spaceSection),
        Center(
          child: FilledButton(
            onPressed: onRetry,
            child: Text('jobs_screen.retry'.tr()),
          ),
        ),
      ],
    );
  }
}
