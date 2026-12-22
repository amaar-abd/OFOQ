
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

enum ApplicationsFilter {
  all,
  inProgress,
  completed,
}

class ApplicationsFilterBar extends StatelessWidget {
  final ApplicationsFilter selectedFilter;
  final int allCount;
  final int inProgressCount;
  final int completedCount;
  final ValueChanged<ApplicationsFilter> onFilterChanged;

  const ApplicationsFilterBar({
    super.key,
    required this.selectedFilter,
    required this.allCount,
    required this.inProgressCount,
    required this.completedCount,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(AppDimensions.spaceXS),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(
          color: colors.primary.withValues(alpha: 0.18),
        ),
      ),
      child: Row(
        children: [
          _FilterItem(
            label: 'applications.all'.tr(),
            count: allCount,
            selected: selectedFilter == ApplicationsFilter.all,
            onTap: () => onFilterChanged(ApplicationsFilter.all),
          ),
          _FilterItem(
            label: 'applications.in_progress'.tr(),
            count: inProgressCount,
            selected: selectedFilter == ApplicationsFilter.inProgress,
            onTap: () => onFilterChanged(ApplicationsFilter.inProgress),
          ),
          _FilterItem(
            label: 'applications.completed'.tr(),
            count: completedCount,
            selected: selectedFilter == ApplicationsFilter.completed,
            onTap: () => onFilterChanged(ApplicationsFilter.completed),
          ),
        ],
      ),
    );
  }
}

class _FilterItem extends StatelessWidget {
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  const _FilterItem({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Expanded(
      child: Material(
        color: selected ? colors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: AppDimensions.spaceM,
              horizontal: AppDimensions.spaceXS,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: selected ? colors.onPrimary : colors.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXS),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.spaceS,
                    vertical: AppDimensions.spaceXS,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? colors.onPrimary.withValues(alpha: 0.15)
                        : colors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusM,
                    ),
                  ),
                  child: Text(
                    count.toString(),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: selected
                          ? colors.onPrimary
                          : colors.onSurfaceVariant,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
