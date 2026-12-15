import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';

class AccountProfileHeader extends StatelessWidget {
  final String displayName;
  final String? headline;
  final String? avatarUrl;

  const AccountProfileHeader({
    super.key,
    required this.displayName,
    this.headline,
    this.avatarUrl,
  });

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
          SizedBox(
            width: AppDimensions.profileDecorationSize,
            height: AppDimensions.profileDecorationSize,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Padding(
                    padding: EdgeInsets.all(3.w),
                    child: ClipOval(
                      child: avatarUrl != null && avatarUrl!.isNotEmpty
                          ? Image.network(
                              avatarUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) =>
                                  _buildInitial(initial, theme, colors),
                            )
                          : _buildInitial(initial, theme, colors),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: colors.primary.withAlpha(200),
                        width: AppDimensions.borderWidthThin,
                      ),
                    ),
                  ),
                ),
              ],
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
          if (headline != null && headline!.trim().isNotEmpty) ...[
            SizedBox(height: AppDimensions.spaceXS),
            Text(
              headline!,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInitial(String initial, ThemeData theme, ColorScheme colors) {
    return Container(
      width: AppDimensions.profileDecorationSize,
      height: AppDimensions.profileDecorationSize,
      alignment: Alignment.center,
      color: colors.primary.withValues(alpha: 0.15),
      child: Text(
        initial,
        style: theme.textTheme.displaySmall?.copyWith(
          fontWeight: FontWeight.w800,
          color: colors.primary,
        ),
      ),
    );
  }
}
