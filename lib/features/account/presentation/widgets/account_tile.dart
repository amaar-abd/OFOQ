import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class AccountTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? accentColor;
  final Color? iconBackgroundColor;
  final Color? titleColor;

  const AccountTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.accentColor,
    this.iconBackgroundColor,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final effectiveAccentColor = accentColor ?? colors.secondary;
    final effectiveIconBackground =
        iconBackgroundColor ??
        colors.secondary.withValues(alpha: 0.12);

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
                    color: effectiveIconBackground,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusIcon,
                    ),
                  ),
                  child: Icon(
                    icon,
                    size: AppDimensions.iconLarge,
                    color: effectiveAccentColor,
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
                          color: titleColor ?? colors.onSurface,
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