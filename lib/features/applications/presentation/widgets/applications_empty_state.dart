
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class ApplicationsEmptyState extends StatelessWidget {
  final bool isAll;

  const ApplicationsEmptyState({
    super.key,
    required this.isAll,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppDimensions.spaceXXL,
        horizontal: AppDimensions.spaceM,
      ),
      child: Column(
        children: [
          Container(
            width: AppDimensions.iconLarge * 2.5,
            height: AppDimensions.iconLarge * 2.5,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isAll
                  ? Icons.work_outline_rounded
                  : Icons.filter_list_off_rounded,
              size: AppDimensions.iconLarge,
              color: colors.primary,
            ),
          ),
          SizedBox(height: AppDimensions.spaceL),
          Text(
            isAll
                ? 'applications.empty_title'.tr()
                : 'applications.filter_empty_title'.tr(),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: colors.primary,
            ),
          ),
          SizedBox(height: AppDimensions.spaceS),
          Text(
            isAll
                ? 'applications.empty_description'.tr()
                : 'applications.filter_empty_description'.tr(),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
