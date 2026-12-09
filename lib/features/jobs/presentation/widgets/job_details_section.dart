import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class JobDetailsSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final String? content;

  const JobDetailsSection({
    super.key,
    required this.title,
    required this.icon,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    if (content == null || content!.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: AppDimensions.spaceCard),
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
                  icon,
                  size: AppDimensions.iconSection,
                  color: colors.secondary,
                ),
              ),
              SizedBox(width: AppDimensions.horizontalGapMedium),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: colors.primary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spaceCardInner),
          Text(
            content!,
            style: theme.textTheme.bodyMedium?.copyWith(
              height: 1.9,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}