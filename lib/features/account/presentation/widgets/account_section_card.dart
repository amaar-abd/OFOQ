
import 'package:flutter/material.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';

class AccountSectionCard extends StatelessWidget {
  final List<Widget> children;

  const AccountSectionCard({
    super.key,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      elevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.035),
      margin: EdgeInsets.zero,
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppDimensions.radiusCardLarge,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              Divider(
                height: 1,
                thickness: AppDimensions.borderWidthThin,
                indent: AppDimensions.cardPadding +
                    AppDimensions.sectionIconContainerSize +
                    AppDimensions.horizontalGapMedium,
                endIndent: AppDimensions.cardPadding,
                color: colors.outlineVariant.withValues(alpha: 0.35),
              ),
          ],
        ],
      ),
    );
  }
}
