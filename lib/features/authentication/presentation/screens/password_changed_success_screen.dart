import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/widgets/app_button.dart';

class PasswordChangedSuccessScreen extends StatelessWidget {
  const PasswordChangedSuccessScreen({super.key, this.onContinue});

  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.pageHorizontal,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: AppDimensions.successIllustrationSize,
                height: AppDimensions.successIllustrationSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  size: AppDimensions.successIllustrationIconSize,
                  color: colors.primary,
                ),
              ),

              SizedBox(height: AppDimensions.spaceXXXL),

              Text(
                'password_changed_title'.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),

              SizedBox(height: AppDimensions.spaceM),

              Text(
                'password_changed_description'.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                  height: 1.7,
                ),
              ),

              SizedBox(height: AppDimensions.spaceXXXL),

              AppButton(
                text: 'back_to_login'.tr(),
                onPressed: onContinue,
                icon: const Icon(Icons.arrow_forward_rounded),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
