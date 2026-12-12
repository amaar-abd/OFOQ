import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class AccountTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const AccountTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.spaceM),
      child: Card(
        elevation: 1,
        shadowColor: Colors.black.withValues(alpha: 0.035),
        margin: EdgeInsets.zero,
        color: colors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusCardLarge),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(AppDimensions.cardPadding),
            child: Row(
              children: [
                Container(
                  width: AppDimensions.sectionIconContainerSize,
                  height: AppDimensions.sectionIconContainerSize,
                  decoration: BoxDecoration(
                    color: colors.secondary.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusIcon,
                    ),
                    border: Border.all(
                      color: colors.secondary.withValues(alpha: 0.25),
                      width: AppDimensions.borderWidthThin,
                    ),
                  ),
                  child: Icon(
                    icon,
                    size: AppDimensions.iconLarge,
                    color: colors.secondary,
                  ),
                ),
                SizedBox(width: AppDimensions.horizontalGapMedium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.onSurface,
                        ),
                      ),
                      if (subtitle != null) ...[
                        SizedBox(height: AppDimensions.spaceXS),
                        Text(
                          subtitle!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(width: AppDimensions.horizontalGapSmall),
                trailing ??
                    (onTap == null
                        ? const SizedBox.shrink()
                        : Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: AppDimensions.iconCompact,
                            color: colors.onSurfaceVariant,
                          )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
