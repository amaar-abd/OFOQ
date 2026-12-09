import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';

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

    return Card(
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
                              errorBuilder: (_, __, ___) => Icon(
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
                              (isArabic ? 'شركة غير محددة' : 'Unknown company'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: AppDimensions.spaceXS),
                        Text(
                          job.categoryName ??
                              (isArabic ? 'غير محدد' : 'Unspecified'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.bookmark_border_rounded,
                    color: colors.onSurfaceVariant,
                    size: AppDimensions.iconMedium,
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
                    label: _employmentType(job.employmentType, isArabic),
                  ),
                  _InfoChip(
                    icon: Icons.laptop_mac_outlined,
                    label: _workplaceType(job.workplaceType, isArabic),
                  ),
                  _InfoChip(
                    icon: Icons.trending_up_rounded,
                    label: _experienceLevel(job.experienceLevel, isArabic),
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
                      _salaryText(isArabic),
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
                    _publishedDate(isArabic),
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
    );
  }

  // Employment type translation
  String _employmentType(String value, bool isArabic) {
    const translations = {
      'full_time': ['دوام كامل', 'Full-time'],
      'part_time': ['دوام جزئي', 'Part-time'],
      'contract': ['عقد', 'Contract'],
    };

    return translations[value]?[isArabic ? 0 : 1] ?? value;
  }

  // Workplace type translation
  String _workplaceType(String value, bool isArabic) {
    const translations = {
      'remote': ['عن بُعد', 'Remote'],
      'on_site': ['من مقر الشركة', 'On-site'],
      'hybrid': ['هجين', 'Hybrid'],
    };

    return translations[value]?[isArabic ? 0 : 1] ?? value;
  }

  // Experience level translation
  String _experienceLevel(String value, bool isArabic) {
    const translations = {
      'no_experience': ['بدون خبرة', 'No experience'],
      'junior': ['مبتدئ', 'Junior'],
      'mid_level': ['متوسط الخبرة', 'Mid-level'],
      'senior': ['خبير', 'Senior'],
    };

    return translations[value]?[isArabic ? 0 : 1] ?? value;
  }

  // Salary formatting
  String _formatNumber(double value) {
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toString();
  }

  String _salaryText(bool isArabic) {
    if (job.salaryMin == null && job.salaryMax == null) {
      return isArabic ? 'الراتب غير محدد' : 'Salary not specified';
    }

    final currency = job.salaryCurrency ?? '';

    final min = job.salaryMin == null ? null : _formatNumber(job.salaryMin!);

    final max = job.salaryMax == null ? null : _formatNumber(job.salaryMax!);

    if (min != null && max != null) {
      return '$min - $max $currency';
    }

    if (min != null) {
      return isArabic ? 'ابتداءً من $min $currency' : 'From $min $currency';
    }

    return isArabic ? 'حتى $max $currency' : 'Up to $max $currency';
  }

  // Publishing date
  String _publishedDate(bool isArabic) {
    if (job.publishedAt == null) return '';

    final difference = DateTime.now().difference(job.publishedAt!);

    if (difference.inDays == 0) {
      return isArabic ? 'اليوم' : 'Today';
    }

    if (difference.inDays == 1) {
      return isArabic ? 'أمس' : 'Yesterday';
    }

    if (difference.inDays < 7) {
      return isArabic
          ? 'منذ ${difference.inDays} أيام'
          : '${difference.inDays} days ago';
    }

    final weeks = difference.inDays ~/ 7;

    return isArabic ? 'منذ $weeks أسابيع' : '$weeks weeks ago';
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
