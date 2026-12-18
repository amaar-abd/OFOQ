
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/theme/app_colors.dart';
import 'package:ofoq/features/applications/domain/entities/job_application.dart';
import 'package:ofoq/features/applications/presentation/widgets/application_status_badge.dart';

class ApplicationCard extends StatelessWidget {
  final JobApplication application;
  final VoidCallback onTap;

  const ApplicationCard({
    super.key,
    required this.application,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final statusColor = _statusColor(colors, application.status);

    final location = [
      application.city,
      application.country,
    ].whereType<String>().where((value) => value.trim().isNotEmpty).join(', ');

    final employmentType = application.employmentType == null
        ? null
        : 'jobs_screen.employment_types.${application.employmentType}'.tr();

    final workplaceType = application.workplaceType == null
        ? null
        : 'jobs_screen.workplace_types.${application.workplaceType}'.tr();

    final metadata = [
      if (location.isNotEmpty) location,
      if (employmentType != null) employmentType,
      if (workplaceType != null) workplaceType,
    ];

    final appliedDate = DateFormat.yMMMd(context.locale.languageCode)
        .format(application.appliedAt.toLocal());

    return Material(
      color: colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        child: Container(
          padding: EdgeInsets.all(AppDimensions.spaceM),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
            border: Border.all(
              color: colors.primary.withValues(alpha: 0.18),
            ),
            boxShadow: [
              BoxShadow(
                color: colors.shadow.withValues(alpha: 0.035),
                blurRadius: AppDimensions.spaceM,
                offset: Offset(0, AppDimensions.spaceXS),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: AppDimensions.iconLarge * 1.5,
                    height: AppDimensions.iconLarge * 1.5,
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusM,
                      ),
                    ),
                    child: Icon(
                      Icons.business_outlined,
                      color: colors.primary,
                      size: AppDimensions.iconMedium,
                    ),
                  ),
                  SizedBox(width: AppDimensions.spaceM),
                  Expanded(
                    child: Text(
                      application.companyName?.trim().isNotEmpty == true
                          ? application.companyName!
                          : 'applications.company_not_available'.tr(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: colors.primary,
                      ),
                    ),
                  ),
                  SizedBox(width: AppDimensions.spaceS),
                  ApplicationStatusBadge(
                    label: 'applications.${application.status}'.tr(),
                    color: statusColor,
                  ),
                ],
              ),

              SizedBox(height: AppDimensions.spaceM),

              Text(
                application.jobTitle?.trim().isNotEmpty == true
                    ? application.jobTitle!
                    : 'applications.job_not_available'.tr(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colors.onSurface,
                  fontWeight: FontWeight.w800,
                  height: 1.35,
                ),
              ),

              if (metadata.isNotEmpty) ...[
                SizedBox(height: AppDimensions.spaceS),
                Wrap(
                  spacing: AppDimensions.spaceS,
                  runSpacing: AppDimensions.spaceXS,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    for (var index = 0; index < metadata.length; index++) ...[
                      if (index > 0)
                        Icon(
                          Icons.circle,
                          size: AppDimensions.spaceXS,
                          color: colors.primary.withValues(alpha: 0.55),
                        ),
                      Text(
                        metadata[index],
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ],

              SizedBox(height: AppDimensions.spaceM),

              Divider(
                height: 1,
                color: colors.primary.withValues(alpha: 0.16),
              ),

              SizedBox(height: AppDimensions.spaceM),

              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: AppDimensions.iconSmall,
                    color: colors.onSurfaceVariant,
                  ),
                  SizedBox(width: AppDimensions.spaceS),
                  Expanded(
                    child: Text(
                      '${'applications.applied_on'.tr()} $appliedDate',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  SizedBox(width: AppDimensions.spaceS),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: AppDimensions.iconSmall,
                    color: colors.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _statusColor(ColorScheme colors, String status) {
    switch (status) {
      case 'applied':
        return AppColors.success;
      case 'under_review':
        return AppColors.statusReview;
      case 'shortlisted':
      case 'interview':
        return AppColors.statusInterview;
      case 'offer':
        return AppColors.statusOffer;
      case 'hired':
        return AppColors.statusHired;
      case 'rejected':
      case 'withdrawn':
        return AppColors.statusRejected;
      default:
        return colors.primary;
    }
  }
}
