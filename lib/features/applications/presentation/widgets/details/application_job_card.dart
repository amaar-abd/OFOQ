import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/providers/supabase_provider.dart';
import 'package:ofoq/features/applications/domain/entities/job_application.dart';

class ApplicationJobCard extends ConsumerWidget {
  final JobApplication application;

  const ApplicationJobCard({super.key, required this.application});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final logoPath = application.companyLogoPath;

    final logoUrl = logoPath == null || logoPath.trim().isEmpty
        ? null
        : ref
              .read(supabaseClientProvider)
              .storage
              .from('company-logos')
              .getPublicUrl(logoPath);

    final location = [
      application.city,
      application.country,
    ].whereType<String>().where((value) => value.trim().isNotEmpty).join(', ');
    final companyName = application.companyName ?? '';
    final jobTitle = application.jobTitle ?? '';

    final workType = [
      if (application.employmentType?.isNotEmpty == true)
        'jobs_screen.employment_types.${application.employmentType}'.tr(),
      if (application.workplaceType?.isNotEmpty == true)
        'jobs_screen.workplace_types.${application.workplaceType}'.tr(),
    ].join(' • ');

    final employmentType = application.employmentType == null
        ? null
        : 'jobs_screen.employment_types.${application.employmentType}';

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border(
          top: BorderSide(
            color: colors.secondary,
            width: AppDimensions.borderWidthThin,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.spaceL),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: AppDimensions.iconSmall * 4,
                  height: AppDimensions.iconSmall * 4,
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.08),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.business_rounded,
                    color: colors.primary,
                    size: AppDimensions.iconSmall * 2,
                  ),
                ),
                SizedBox(width: AppDimensions.spaceM),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (companyName?.isNotEmpty == true)
                        Text(
                          companyName!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      SizedBox(height: AppDimensions.spaceXS),
                      Text(
                        jobTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (location.isNotEmpty || workType.isNotEmpty) ...[
              SizedBox(height: AppDimensions.spaceM),
              Row(
                children: [
                  if (location.isNotEmpty) ...[
                    Icon(
                      Icons.location_on_outlined,
                      size: AppDimensions.iconSmall,
                      color: colors.onSurfaceVariant,
                    ),
                    SizedBox(width: AppDimensions.spaceXS),
                    Flexible(
                      child: Text(
                        location,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                  if (location.isNotEmpty && workType.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimensions.spaceS,
                      ),
                      child: Text('•', style: TextStyle(color: colors.outline)),
                    ),
                  if (workType.isNotEmpty)
                    Expanded(
                      child: Text(
                        workType,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetadataItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetadataItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: AppDimensions.iconSmall,
          color: colors.onSurfaceVariant,
        ),
        SizedBox(width: AppDimensions.spaceXS),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
