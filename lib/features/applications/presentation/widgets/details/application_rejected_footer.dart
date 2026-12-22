
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/routes/reouter_path.dart';

class ApplicationRejectedFooter extends StatelessWidget {
  const ApplicationRejectedFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: EdgeInsets.all(AppDimensions.spaceL),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline_rounded,
                color: colors.secondary,
                size: AppDimensions.iconLarge,
              ),
              SizedBox(width: AppDimensions.spaceM),
              Expanded(
                child: Text(
                  'application_details.keep_going'.tr(),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: colors.primary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spaceS),
          Text(
            'application_details.explore_jobs'.tr(),
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          SizedBox(height: AppDimensions.spaceL),
          SizedBox(
            width: double.infinity,
            height: AppDimensions.buttonHeight,
            child: FilledButton.icon(
              onPressed: () {
                context.go(RouterPath.jobsScreen);
              },
              icon: const Icon(Icons.arrow_forward_rounded),
              label: Text(
                'application_details.browse_jobs'.tr(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
