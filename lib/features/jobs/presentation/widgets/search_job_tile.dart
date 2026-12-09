
import 'package:flutter/material.dart';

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
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(14),
                ),
                clipBehavior: Clip.antiAlias,
                child: job.companyLogoPath != null &&
                        job.companyLogoPath!.isNotEmpty
                    ? Image.network(
                        job.companyLogoPath!,
                        fit: BoxFit.cover,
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

              const SizedBox(width: 13),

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

                    const SizedBox(height: 5),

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

                    const SizedBox(height: 7),

                    Row(
                      children: [
                        if (job.city != null &&
                            job.city!.isNotEmpty) ...[
                          Icon(
                            Icons.location_on_outlined,
                            size: 14,
                            color: colors.onSurfaceVariant,
                          ),
                          const SizedBox(width: 3),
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
                          const SizedBox(width: 10),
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

              const SizedBox(width: 8),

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
