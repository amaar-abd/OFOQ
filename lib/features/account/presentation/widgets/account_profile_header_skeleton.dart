import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class AccountProfileHeaderSkeleton extends StatelessWidget {
  const AccountProfileHeaderSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.spaceL),
      child: Column(
        children: [
          SizedBox(
            width: AppDimensions.profileDecorationSize,
            height: AppDimensions.profileDecorationSize,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFF1F3F5),
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary,
                  width: AppDimensions.borderWidthThin,
                ),
              ),
              child: Icon(
                Icons.person_rounded,
                size: AppDimensions.profileDecorationSize * 0.48,
                color: Theme.of(context).colorScheme.primary
                    .withValues(alpha: 0.35),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
