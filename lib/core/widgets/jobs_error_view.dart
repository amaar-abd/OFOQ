import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/theme/app_colors.dart';
import 'package:ofoq/core/widgets/app_button.dart';

class JobsErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const JobsErrorView({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          SizedBox(height: AppDimensions.height(50)),
          Icon(
            Icons.error_outline_rounded,
            size: AppDimensions.iconEmptyState,
            color: colors.error,
          ),
          SizedBox(height: AppDimensions.spaceL),
          Center(
            child: Text(
              'jobs_screen.error_title'.tr(),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: colors.primary,
              ),
            ),
          ),
          SizedBox(height: AppDimensions.spaceSection),
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 70.w),
              child: AppButton(
                text: 'jobs_screen.retry'.tr(),
                onPressed: onRetry,
                isExpanded: false,
                height: 50.h,
                horizontalPadding: AppDimensions.spaceL,
                icon: Icon(
                  Icons.refresh_rounded,
                  color: AppColors.accent,
                  size: AppDimensions.iconSmall,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
