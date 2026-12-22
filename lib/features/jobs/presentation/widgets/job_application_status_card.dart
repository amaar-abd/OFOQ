import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/routes/reouter_path.dart';
import 'package:ofoq/features/applications/presentation/providers/applications_providers.dart';

class JobApplicationStatusCard extends ConsumerWidget {
  final String jobId;

  const JobApplicationStatusCard({super.key, required this.jobId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final applicationsAsync = ref.watch(myApplicationsProvider);

    return applicationsAsync.when(
      data: (applications) {
        final application = applications
            .where((item) => item.jobId == jobId && item.status != 'withdrawn')
            .firstOrNull;

        if (application != null) {
          return AlreadyAppliedCard(appliedAt: application.appliedAt);
        }

        return ApplyJobButton(jobId: jobId);
      },
      loading: () => SizedBox(height: AppDimensions.compactButtonHeight),
      error: (_, _) => ApplyJobButton(jobId: jobId),
    );
  }
}

class ApplyJobButton extends StatelessWidget {
  final String jobId;

  const ApplyJobButton({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppDimensions.compactButtonHeight,
      width: double.infinity,
      child: FilledButton(
        onPressed: () {
          context.push(
            RouterPath.applicationReviewScreen.replaceFirst(':jobId', jobId),
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('job_details.apply_job'.tr()),
            SizedBox(width: AppDimensions.spaceS),
            Icon(
              Icons.arrow_forward_rounded,
              color: Theme.of(context).colorScheme.secondary,
              size: AppDimensions.iconSmall,
            ),
          ],
        ),
      ),
    );
  }
}

class AlreadyAppliedCard extends StatelessWidget {
  final DateTime appliedAt;

  const AlreadyAppliedCard({super.key, required this.appliedAt});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const successColor = Color(0xFF16834A);

    final dateText = DateFormat.yMMMd(
      Localizations.localeOf(context).languageCode,
    ).format(appliedAt.toLocal());

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.spaceM,
        vertical: AppDimensions.spaceS,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F7EF),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(color: const Color(0xFFB8E8CC)),
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.iconLarge,
            height: AppDimensions.iconLarge,
            decoration: const BoxDecoration(
              color: successColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_rounded,
              color: Colors.white,
              size: AppDimensions.iconMedium,
            ),
          ),
          SizedBox(width: AppDimensions.spaceM),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'job_details.already_applied'.tr(),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: successColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXS),
                Text(
                  'job_details.applied_on'.tr(namedArgs: {'date': dateText}),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: successColor,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: AppDimensions.spaceS),
          Icon(
            Icons.north_east_rounded,
            color: successColor,
            size: AppDimensions.iconMedium,
          ),
        ],
      ),
    );
  }
}
