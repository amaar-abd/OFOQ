import 'package:flutter/material.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';

class AccountProfileHeader extends StatelessWidget {
  final String displayName;

  const AccountProfileHeader({super.key, required this.displayName});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final initial = displayName.isNotEmpty
        ? displayName.characters.first.toUpperCase()
        : '?';

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.spaceL),
      child: Column(
        children: [
          Container(
            width: AppDimensions.profileDecorationSize,
            height: AppDimensions.profileDecorationSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.primary.withValues(alpha: 0.90),
                width: AppDimensions.borderWidthThin,
              ),
            ),
            child: Text(
              initial,
              style: theme.textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: colors.primary,
              ),
            ),
          ),
          SizedBox(height: AppDimensions.spaceM),
          Text(
            displayName,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: colors.primary,
            ),
          ),
        
        ],
      ),
    );
  }
}
