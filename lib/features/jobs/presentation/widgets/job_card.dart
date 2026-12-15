import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/presentation/utils/job_display_formatter.dart';
import 'package:ofoq/features/jobs/presentation/widgets/saved_job_button.dart';

class JobCard extends StatelessWidget {
  final Job job;
  final VoidCallback? onTap;

  const JobCard({super.key, required this.job, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final languageCode = isArabic ? 'ar' : 'en';

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusCardLarge),
        border: Border(
          bottom: BorderSide(
            color: colors.primary,
            width: AppDimensions.borderWidthThin,
          ),
        ),
      ),
      child: Card(
        elevation: 1,
        shadowColor: Colors.black.withValues(alpha: 0.035),
        margin: EdgeInsets.zero,
        color: colors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusCardLarge),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppDimensions.radiusCardLarge),
          child: Padding(
            padding: EdgeInsets.all(AppDimensions.cardPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Company information
                Row(
                  children: [
                    Container(
                      width: AppDimensions.smallCompanyLogoSize,
                      height: AppDimensions.smallCompanyLogoSize,
                      decoration: BoxDecoration(
                        color: colors.primary.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusCardCompact,
                        ),
                      ),
                      child:
                          job.companyLogoPath != null &&
                              job.companyLogoPath!.isNotEmpty
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusCardCompact,
                              ),
                              child: Image.network(
                                job.companyLogoPath!,
                                fit: BoxFit.contain,
                                errorBuilder: (_, _, _) => Icon(
                                  Icons.business_rounded,
                                  color: colors.primary,
                                  size: AppDimensions.iconLarge,
                                ),
                              ),
                            )
                          : Icon(
                              Icons.business_rounded,
                              color: colors.primary,
                              size: AppDimensions.iconLarge,
                            ),
                    ),
                    SizedBox(width: AppDimensions.horizontalGapMedium),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job.companyName ??
                                'jobs_screen.company_unknown'.tr(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: AppDimensions.spaceXS),
                          Text(
                            job.categoryName == null
                                ? 'jobs_screen.unspecified'.tr()
                                : JobDisplayFormatter.categoryName(
                                    job.categoryName!,
                                    isArabic,
                                  ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SavedJobButton(
                      jobId: job.id,
                      iconSize: AppDimensions.iconMedium,
                    ),
                  ],
                ),

                SizedBox(height: AppDimensions.spaceCardTitle),

                // Job title
                Text(
                  job.titleFor(languageCode),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.4,
                    color: colors.primary,
                  ),
                ),

                SizedBox(height: AppDimensions.spaceCard),

                // Job information
                Wrap(
                  spacing: AppDimensions.horizontalGapSmall,
                  runSpacing: AppDimensions.spaceS,
                  children: [
                    if (job.city != null && job.city!.isNotEmpty)
                      _InfoChip(
                        icon: Icons.location_on_outlined,
                        label: job.city!,
                      ),
                    _InfoChip(
                      icon: Icons.work_outline_rounded,
                      label: JobDisplayFormatter.employmentType(
                        job.employmentType,
                      ),
                    ),
                    _InfoChip(
                      icon: Icons.laptop_mac_outlined,
                      label: JobDisplayFormatter.workplaceType(
                        job.workplaceType,
                      ),
                    ),
                    _InfoChip(
                      icon: Icons.trending_up_rounded,
                      label: JobDisplayFormatter.experienceLevel(
                        job.experienceLevel,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: AppDimensions.spaceCardLarge),

                // Salary and publishing date
                Row(
                  children: [
                    Icon(
                      Icons.account_balance_wallet_outlined,
                      size: AppDimensions.iconMediumSmall,
                      color: colors.secondary,
                    ),
                    SizedBox(width: AppDimensions.horizontalGapMicro),
                    Expanded(
                      child: Text(
                        JobDisplayFormatter.salary(job),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: colors.secondary,
                        ),
                      ),
                    ),
                    SizedBox(width: AppDimensions.horizontalGapSmall),
                    Text(
                      JobDisplayFormatter.publishedDate(job.publishedAt),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Job information chip
class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.microHorizontalPadding,
        vertical: AppDimensions.chipVerticalPadding,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.30),
        borderRadius: BorderRadius.circular(AppDimensions.radiusChip),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceTint.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(AppDimensions.radiusChip),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.spaceS),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: AppDimensions.iconCompact,
                color: colors.onSurfaceVariant,
              ),
              SizedBox(width: AppDimensions.spaceTight),
              Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
