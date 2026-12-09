import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class JobSkillsSection extends StatelessWidget {
  final List<String> skills;
  final bool isArabic;

  const JobSkillsSection({
    super.key,
    required this.skills,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    if (skills.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaciousCardPadding),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.30),
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.sectionIconContainerSize,
                height: AppDimensions.sectionIconContainerSize,
                decoration: BoxDecoration(
                  color: colors.secondary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusIcon),
                ),
                child: Icon(
                  Icons.psychology_outlined,
                  size: AppDimensions.iconSection,
                  color: colors.secondary,
                ),
              ),
              SizedBox(width: AppDimensions.horizontalGapMedium),
              Expanded(
                child: Text(
                  isArabic ? 'المهارات المطلوبة' : 'Required Skills',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: colors.primary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spaceL),
          Wrap(
            spacing: AppDimensions.horizontalGapNine,
            runSpacing: AppDimensions.spaceNine,
            children: skills.map((skill) {
              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.chipHorizontalPadding,
                  vertical: AppDimensions.chipLargeVerticalPadding,
                ),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusChip),
                  border: Border.all(
                    color: colors.secondary.withValues(alpha: 0.22),
                  ),
                ),
                child: Text(
                  skill,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}