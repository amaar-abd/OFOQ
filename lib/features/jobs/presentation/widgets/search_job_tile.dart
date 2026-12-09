
import 'package:flutter/material.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';

class SearchJobTile extends StatelessWidget {
  final Job job;
  final bool isArabic;
  final VoidCallback onTap;

  const SearchJobTile({
    super.key,
    required this.job,
    required this.isArabic,
    required this.onTap,
  });

  String _salaryText() {
    if (job.salaryMin == null && job.salaryMax == null) {
      return isArabic ? 'الراتب غير محدد' : 'Salary not specified';
    }

    String format(double value) {
      return value == value.roundToDouble()
          ? value.toInt().toString()
          : value.toString();
    }

    final min = job.salaryMin == null
        ? null
        : format(job.salaryMin!);

    final max = job.salaryMax == null
        ? null
        : format(job.salaryMax!);

    final currency = job.salaryCurrency ?? '';

    if (min != null && max != null) {
      return '$min - $max $currency';
    }

    if (min != null) {
      return isArabic
          ? 'ابتداءً من $min $currency'
          : 'From $min $currency';
    }

    return isArabic
        ? 'حتى $max $currency'
        : 'Up to $max $currency';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.compactCardPadding),
          child: Row(
            children: [
              Container(
                width: AppDimensions.searchCompanyLogoSize,
                height: AppDimensions.searchCompanyLogoSize,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusCardCompact,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: job.companyLogoPath != null &&
                        job.companyLogoPath!.isNotEmpty
                    ? Image.network(
                        job.companyLogoPath!,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.business_rounded,
                          color: colors.primary,
                        ),
                      )
                    : Icon(
                        Icons.business_rounded,
                        color: colors.primary,
                      ),
              ),

              SizedBox(width: AppDimensions.chipHorizontalPadding),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.titleFor(isArabic ? 'ar' : 'en'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: colors.primary,
                      ),
                    ),

                    SizedBox(height: AppDimensions.spaceMicro),

                    Text(
                      job.companyName ??
                          (isArabic
                              ? 'شركة غير محددة'
                              : 'Unknown company'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),

                    SizedBox(height: AppDimensions.spaceNarrow),

                    Row(
                      children: [
                        if (job.city != null &&
                            job.city!.isNotEmpty) ...[
                          Icon(
                            Icons.location_on_outlined,
                            size: AppDimensions.iconCompact,
                            color: colors.onSurfaceVariant,
                          ),
                          SizedBox(width: AppDimensions.horizontalGapTiny),
                          Flexible(
                            child: Text(
                              job.city!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          SizedBox(width: AppDimensions.horizontalGapCompact),
                        ],

                        Flexible(
                          child: Text(
                            _salaryText(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colors.secondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(width: AppDimensions.horizontalGapSmall),

              Icon(
                isArabic
                    ? Icons.chevron_left_rounded
                    : Icons.chevron_right_rounded,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
