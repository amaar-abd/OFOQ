import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class JobCardSkeleton extends StatelessWidget {
  const JobCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: const Color(0xFFF1F3F5),
        highlightColor: const Color(0xFFFAFBFC),
        duration: const Duration(milliseconds: 1500),
      ),
      child: Card(
        elevation: 1,
        margin: EdgeInsets.zero,
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusCardLarge),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.cardPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Bone.square(
                    size: AppDimensions.smallCompanyLogoSize,
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppDimensions.radiusCardCompact),
                    ),
                  ),
                  SizedBox(width: AppDimensions.horizontalGapMedium),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Bone.text(words: 2),
                        SizedBox(height: AppDimensions.spaceS),
                        Bone.text(words: 2),
                      ],
                    ),
                  ),
                  Bone.icon(),
                ],
              ),
              SizedBox(height: AppDimensions.spaceCardTitle),
              const Bone.text(words: 3),
              SizedBox(height: AppDimensions.spaceCard),
              Wrap(
                spacing: AppDimensions.horizontalGapSmall,
                runSpacing: AppDimensions.spaceS,
                children: [
                  Bone(
                    width: AppDimensions.width(85),
                    height: AppDimensions.height(30),
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppDimensions.radiusChip),
                    ),
                  ),
                  Bone(
                    width: AppDimensions.width(95),
                    height: AppDimensions.height(30),
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppDimensions.radiusChip),
                    ),
                  ),
                  Bone(
                    width: AppDimensions.width(80),
                    height: AppDimensions.height(30),
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppDimensions.radiusChip),
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppDimensions.spaceCardLarge),
              Row(
                children: [
                  Bone.icon(size: AppDimensions.iconMediumSmall),
                  SizedBox(width: AppDimensions.horizontalGapMicro),
                  Expanded(child: Bone.text(words: 2)),
                  SizedBox(width: AppDimensions.horizontalGapSmall),
                  Bone.text(words: 2),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
