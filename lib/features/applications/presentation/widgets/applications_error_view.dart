
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class ApplicationsErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const ApplicationsErrorView({
    super.key,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.pageHorizontal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: AppDimensions.iconLarge * 2,
              color: colors.error,
            ),
            SizedBox(height: AppDimensions.spaceM),
            Text(
              'errors.unknown'.tr(),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            SizedBox(height: AppDimensions.spaceL),
            FilledButton(
              onPressed: onRetry,
              child: Text('applications.retry'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
