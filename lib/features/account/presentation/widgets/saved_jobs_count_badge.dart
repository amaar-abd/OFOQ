
import 'package:flutter/material.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';

class SavedJobsCountBadge extends StatelessWidget {
  final int count;

  const SavedJobsCountBadge({
    super.key,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      constraints: BoxConstraints(
        minWidth: AppDimensions.width(28),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(10),
        vertical: AppDimensions.height(4),
      ),
      decoration: BoxDecoration(
        color: colors.secondary.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(
          AppDimensions.radiusPill,
        ),
      ),
      child: Text(
        '$count',
        textAlign: TextAlign.center,
        style: theme.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: colors.secondary,
        ),
      ),
    );
  }
}
