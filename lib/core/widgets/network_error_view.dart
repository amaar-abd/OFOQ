import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/theme/app_colors.dart';
import 'package:ofoq/core/utils/app_images.dart';
import 'package:ofoq/core/widgets/app_button.dart';

class NetworkErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const NetworkErrorView({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.pageHorizontal,
            vertical: AppDimensions.radius(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                Assets.assetsIconsNoInternetIcon,
                width: AppDimensions.networkErrorImageWidth,
                fit: BoxFit.contain,
              ),

              SizedBox(height: AppDimensions.spaceNine),

              Text(
                'network_error.title'.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),

              SizedBox(height: AppDimensions.spaceM),

              Text(
                'network_error.description'.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                  height: 1.6,
                ),
              ),

              SizedBox(height: AppDimensions.spaceCard),

              AppButton(
                height: 50.h,
                text: 'network_error.retry'.tr(),
                onPressed: onRetry,
                icon: Icon(
                  Icons.refresh_rounded,
                  color: AppColors.accent,
                  size: AppDimensions.iconMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
