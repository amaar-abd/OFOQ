import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/routes/reouter_path.dart';
import 'package:ofoq/core/utils/app_images.dart';

class ApplicationSuccessScreen extends StatelessWidget {
  final String jobId;

  const ApplicationSuccessScreen({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.pageHorizontal,
            vertical: AppDimensions.spaceXXL,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(Assets.assetsIconsApplicationsuccessful),
              SizedBox(height: AppDimensions.spaceXXL),
              Text(
                'apply.success_title'.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
              SizedBox(height: AppDimensions.spaceM),
              Text(
                'apply.success_description'.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              SizedBox(height: AppDimensions.spaceXXXL),
              SizedBox(
                width: double.infinity,
                height: AppDimensions.buttonHeight,
                child: FilledButton(
                  onPressed: () {
                    context.go(RouterPath.applicationsScreen);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('apply.view_applications'.tr()),
                      SizedBox(width: AppDimensions.spaceS),
                      Icon(
                        Icons.arrow_forward,
                        color: theme.colorScheme.secondary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
