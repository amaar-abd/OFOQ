import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/widgets/app_snack_bar.dart';

import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/presentation/providers/jobs_providers.dart';

import '../utils/job_share_helper.dart';
import '../widgets/job_header.dart';
import '../widgets/job_quick_info.dart';
import '../widgets/job_details_section.dart';
import '../widgets/job_skills_section.dart';
import '../widgets/job_details_error_view.dart';
import '../widgets/job_details_not_found_view.dart';
import '../widgets/job_details_skeleton.dart';

class JobDetailsScreen extends ConsumerWidget {
  final String jobId;

  const JobDetailsScreen({super.key, required this.jobId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobAsync = ref.watch(jobDetailsProvider(jobId));
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return jobAsync.when(
      loading: () => Scaffold(
        appBar: _appBar(context, isArabic),
        body: const JobDetailsSkeleton(),
      ),
      error: (error, stackTrace) => Scaffold(
        appBar: _appBar(context, isArabic),
        body: JobDetailsErrorView(
          isArabic: isArabic,
          onRetry: () => ref.invalidate(jobDetailsProvider(jobId)),
        ),
      ),
      data: (job) {
        if (job == null) {
          return Scaffold(
            appBar: _appBar(context, isArabic),
            body: JobDetailsNotFoundView(isArabic: isArabic),
          );
        }

        return _buildDetailsPage(context, job, isArabic);
      },
    );
  }

  PreferredSizeWidget _appBar(BuildContext context, bool isArabic) {
    final theme = Theme.of(context);

    return AppBar(
      title: Text(
        isArabic ? 'تفاصيل الوظيفة' : 'Job Details',
        style: theme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: theme.colorScheme.primary,
        ),
      ),
      backgroundColor: theme.colorScheme.surface,
      elevation: 0,
    );
  }

  Widget _buildDetailsPage(BuildContext context, Job job, bool isArabic) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final languageCode = isArabic ? 'ar' : 'en';

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: Text(
          isArabic ? 'تفاصيل الوظيفة' : 'Job Details',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: colors.primary,
          ),
        ),
        backgroundColor: colors.surface,
        elevation: 0,
        actions: [
          Builder(
            builder: (buttonContext) {
              return IconButton(
                tooltip: isArabic ? 'مشاركة الوظيفة' : 'Share job',
                onPressed: () => JobShareHelper.share(
                  context: buttonContext,
                  job: job,
                  isArabic: isArabic,
                ),
                icon: const Icon(Icons.share_outlined),
              );
            },
          ),
          IconButton(
            tooltip: isArabic ? 'حفظ الوظيفة' : 'Save job',
            onPressed: () {
              // Work later: Save job feature.
            },
            icon: const Icon(Icons.bookmark_border_rounded),
          ),
          SizedBox(width: AppDimensions.horizontalGapSmall),
        ],
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          AppDimensions.contentHorizontal,
          AppDimensions.spaceM,
          AppDimensions.contentHorizontal,
          AppDimensions.pageBottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            JobHeader(job: job, languageCode: languageCode, isArabic: isArabic),

            SizedBox(height: AppDimensions.spaceSectionXL),

            JobQuickInfo(job: job, isArabic: isArabic),

            SizedBox(height: AppDimensions.spaceSection),

            JobDetailsSection(
              title: isArabic ? 'نبذة عن الوظيفة' : 'About the Job',
              icon: Icons.description_outlined,
              content: job.descriptionFor(languageCode),
            ),

            JobDetailsSection(
              title: isArabic ? 'المسؤوليات' : 'Responsibilities',
              icon: Icons.task_alt_rounded,
              content: job.responsibilitiesFor(languageCode),
            ),

            JobDetailsSection(
              title: isArabic ? 'المتطلبات' : 'Requirements',
              icon: Icons.checklist_rounded,
              content: job.requirementsFor(languageCode),
            ),

            JobDetailsSection(
              title: isArabic ? 'المؤهلات التعليمية' : 'Education',
              icon: Icons.school_outlined,
              content: job.educationRequirementsFor(languageCode),
            ),

            if (job.skills.isNotEmpty) ...[
              SizedBox(height: AppDimensions.spaceS),
              JobSkillsSection(skills: job.skills, isArabic: isArabic),
            ],

            SizedBox(height: AppDimensions.spaceXL),
          ],
        ),
      ),

      // سيتم ربط التقديم بجدول job_applications لاحقًا.
      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.fromLTRB(
          AppDimensions.contentHorizontal,
          AppDimensions.spaceCompact,
          AppDimensions.contentHorizontal,
          AppDimensions.spaceL,
        ),
        child: SizedBox(
          height: AppDimensions.compactButtonHeight,
          child: FilledButton(
            onPressed: () {
              AppSnackBar.show(
                context: context,
                message: isArabic
                    ? 'ميزة التقديم على الوظائف قيد التجهيز'
                    : 'Job applications are coming soon',
                type: SnackBarType.info,
              );
            },
            child: Text(
              isArabic ? 'التقديم على الوظيفة' : 'Apply for this job',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: AppDimensions.textButton,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
