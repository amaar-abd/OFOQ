import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/presentation/utils/job_display_formatter.dart';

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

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
      child: Material(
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
                  child:
                      job.companyLogoPath != null &&
                          job.companyLogoPath!.isNotEmpty
                      ? Image.network(
                          job.companyLogoPath!,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.business_rounded,
                            color: colors.primary,
                          ),
                        )
                      : Icon(Icons.business_rounded, color: colors.primary),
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
                        job.companyName ?? 'jobs_screen.company_unknown'.tr(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),

                      SizedBox(height: AppDimensions.spaceNarrow),

                      Row(
                        children: [
                          if (job.city != null && job.city!.isNotEmpty) ...[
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
                              JobDisplayFormatter.salary(job),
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
      ),
    );
  }
}
