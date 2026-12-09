import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/presentation/utils/job_display_formatter.dart';

class JobQuickInfo extends StatelessWidget {
  final Job job;

  const JobQuickInfo({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SalaryCard(
          value: JobDisplayFormatter.salary(
            job,
            unspecifiedKey: 'job_details.salary',
          ),
          title: 'job_details.salary'.tr(),
        ),
        SizedBox(height: AppDimensions.spaceM),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _InfoCard(
                  icon: Icons.work_outline_rounded,
                  title: 'job_details.employment'.tr(),
                  value: JobDisplayFormatter.employmentType(job.employmentType),
                ),
              ),
              SizedBox(width: AppDimensions.horizontalGapMedium),
              Expanded(
                child: _InfoCard(
                  icon: Icons.laptop_mac_outlined,
                  title: 'job_details.workplace'.tr(),
                  value: JobDisplayFormatter.workplaceType(job.workplaceType),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppDimensions.spaceM),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _InfoCard(
                  icon: Icons.trending_up_rounded,
                  title: 'job_details.experience'.tr(),
                  value: JobDisplayFormatter.experienceLevel(
                    job.experienceLevel,
                  ),
                ),
              ),
              SizedBox(width: AppDimensions.horizontalGapMedium),
              Expanded(
                child: _InfoCard(
                  icon: Icons.people_outline_rounded,
                  title: 'job_details.vacancies'.tr(),
                  value: JobDisplayFormatter.vacancies(job.vacanciesCount),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SalaryCard extends StatelessWidget {
  final String title;
  final String value;

  const _SalaryCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.cardPadding),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.30),
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.16),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.infoIconContainerSize,
            height: AppDimensions.infoIconContainerSize,
            decoration: BoxDecoration(
              color: colors.secondary,
              borderRadius: BorderRadius.circular(
                AppDimensions.radiusCategoryIcon,
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.secondary.withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Icon(
              Icons.account_balance_wallet_rounded,
              color: Colors.white,
              size: AppDimensions.toolbarIconSize,
            ),
          ),
          SizedBox(width: AppDimensions.horizontalGapCard),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXS),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: EdgeInsets.all(AppDimensions.spaceM),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.30),
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.16),
        ),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.infoIconContainerSize,
            height: AppDimensions.infoIconContainerSize,
            decoration: BoxDecoration(
              color: colors.secondary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppDimensions.radiusIcon),
            ),
            child: Icon(
              icon,
              size: AppDimensions.iconSection,
              color: colors.secondary,
            ),
          ),
          SizedBox(width: AppDimensions.horizontalGapCompact),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceTiny),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
