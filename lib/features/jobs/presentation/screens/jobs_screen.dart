import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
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
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isArabic ? 'فرص العمل' : 'Career Opportunities',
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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            itemCount: 5,
            separatorBuilder: (_, _) => const SizedBox(height: 14),
            itemBuilder: (_, _) => const JobCardSkeleton(),
          ),
          error: (error, stackTrace) => _ErrorView(
            message: error.toString(),
            isArabic: isArabic,
            onRetry: () => ref.invalidate(publishedJobsProvider),
          ),
          data: (jobs) {
            if (jobs.isEmpty) {
              return _EmptyJobsView(isArabic: isArabic);
            }

            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isArabic
                              ? 'مستقبلك المهني يبدأ من هنا'
                              : 'Your next career move starts here',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w900,
                            height: 1.35,
                            color: colors.primary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isArabic
                              ? 'اكتشف فرصًا جديدة وابحث عن الوظيفة التي تناسب طموحك.'
                              : 'Explore new opportunities and find the job that matches your ambitions.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Jobs count
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                          decoration: BoxDecoration(
                            color: colors.surfaceTint.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: colors.surfaceTint.withValues(alpha: 0.12),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.work_outline_rounded,
                                size: 18,
                                color: colors.primary,
                              ),
                              const SizedBox(width: 9),
                              Text(
                                isArabic
                                    ? '${jobs.length} وظيفة متاحة'
                                    : '${jobs.length} available jobs',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: colors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          isArabic ? 'أحدث الوظائف' : 'Latest Jobs',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final job = jobs[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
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
  final bool isArabic;

  const _EmptyJobsView({required this.isArabic});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        const SizedBox(height: 130),
        Icon(
          Icons.work_off_outlined,
          size: 64,
          color: colors.onSurfaceVariant.withValues(alpha: 0.6),
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(
            isArabic
                ? 'لا توجد وظائف متاحة حاليًا'
                : 'No jobs available right now',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            isArabic
                ? 'ستظهر هنا الفرص الجديدة عند توفرها'
                : 'New opportunities will appear here when available',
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
  final String message;
  final bool isArabic;
  final VoidCallback onRetry;

  const _ErrorView({
    required this.message,
    required this.isArabic,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 100),
        Icon(Icons.error_outline_rounded, size: 56, color: colors.error),
        const SizedBox(height: 16),
        Center(
          child: Text(
            isArabic ? 'حدث خطأ أثناء تحميل الوظائف' : 'Unable to load jobs',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          message,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 20),
        Center(
          child: FilledButton(
            onPressed: onRetry,
            child: Text(isArabic ? 'إعادة المحاولة' : 'Try again'),
          ),
        ),
      ],
    );
  }
}
