import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class JobDetailsErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const JobDetailsErrorView({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.spaceXL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: AppDimensions.iconEmptyState,
              color: colors.error,
            ),
            SizedBox(height: AppDimensions.spaceL),
            Text(
              'job_details.error'.tr(),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: AppDimensions.spaceSection),
            FilledButton(
              onPressed: onRetry,
              child: Text('job_details.retry'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
