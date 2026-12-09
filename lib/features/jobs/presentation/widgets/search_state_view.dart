import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class SearchStateView extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? image;
  final IconData? icon;

  const SearchStateView({
    super.key,
    required this.title,
    required this.subtitle,
    this.image,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.searchStatePadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (image != null)
              Image.asset(
                image!,
                width: AppDimensions.searchStateImageSize,
                height: AppDimensions.searchStateImageSize,
                fit: BoxFit.contain,
              )
            else
              Icon(
                icon ?? Icons.info_outline_rounded,
                size: AppDimensions.iconEmptyIllustration,
                color: colors.secondary,
              ),

            SizedBox(height: AppDimensions.spaceMicro),

            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: colors.primary,
              ),
            ),

            SizedBox(height: AppDimensions.spaceS),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
