import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class JobDetailsSkeleton extends StatelessWidget {
  const JobDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: const Color(0xFFF1F3F5),
        highlightColor: const Color(0xFFFAFBFC),
        duration: const Duration(milliseconds: 1500),
      ),
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          AppDimensions.contentHorizontal,
          AppDimensions.spaceM,
          AppDimensions.contentHorizontal,
          AppDimensions.pageBottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppDimensions.headerCardPadding),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F3F5),
                borderRadius: BorderRadius.circular(
                  AppDimensions.radiusDecorative,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Bone.square(
                        size: AppDimensions.largeCompanyLogoSize,
                        borderRadius: BorderRadius.all(
                          Radius.circular(AppDimensions.radiusCard),
                        ),
                      ),
                      SizedBox(width: AppDimensions.horizontalGapCard),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Bone.text(words: 2),
                            SizedBox(height: AppDimensions.spaceCompact),
                            Bone.text(words: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.spaceXXL),
                  Bone(
                    width: double.infinity,
                    height: AppDimensions.height(22),
                  ),
                  SizedBox(height: AppDimensions.spaceCompact),
                  Bone(
                    width: AppDimensions.width(190),
                    height: AppDimensions.height(22),
                  ),
                  SizedBox(height: AppDimensions.spaceSection),
                  Wrap(
                    spacing: AppDimensions.horizontalGapCompact,
                    runSpacing: AppDimensions.spaceCompact,
                    children: [
                      Bone(
                        width: AppDimensions.width(115),
                        height: AppDimensions.height(32),
                        borderRadius: BorderRadius.all(
                          Radius.circular(AppDimensions.radiusPill),
                        ),
                      ),
                      Bone(
                        width: AppDimensions.width(95),
                        height: AppDimensions.height(32),
                        borderRadius: BorderRadius.all(
                          Radius.circular(AppDimensions.radiusPill),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: AppDimensions.spaceSectionMedium),

            // Salary
            Bone(
              width: double.infinity,
              height: AppDimensions.height(88),
              borderRadius: BorderRadius.all(
                Radius.circular(AppDimensions.radiusHomeCard),
              ),
            ),

            SizedBox(height: AppDimensions.spaceM),

            // Quick information
            Row(
              children: [
                Expanded(
                  child: Bone(
                    height: AppDimensions.height(88),
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppDimensions.radiusCard),
                    ),
                  ),
                ),
                SizedBox(width: AppDimensions.horizontalGapMedium),
                Expanded(
                  child: Bone(
                    height: AppDimensions.height(88),
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppDimensions.radiusCard),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: AppDimensions.spaceM),

            Row(
              children: [
                Expanded(
                  child: Bone(
                    height: AppDimensions.height(88),
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppDimensions.radiusCard),
                    ),
                  ),
                ),
                SizedBox(width: AppDimensions.horizontalGapMedium),
                Expanded(
                  child: Bone(
                    height: AppDimensions.height(88),
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppDimensions.radiusCard),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: AppDimensions.spaceSectionLarge),

            // Description sections
            for (int i = 0; i < 4; i++) ...[
              Card(
                elevation: 0,
                margin: EdgeInsets.only(bottom: AppDimensions.spaceCard),
                color: const Color(0xFFF1F3F5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
                ),
                child: Padding(
                  padding: EdgeInsets.all(AppDimensions.spaciousCardPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Bone.square(
                            size: AppDimensions.sectionIconContainerSize,
                            borderRadius: BorderRadius.all(
                              Radius.circular(AppDimensions.radiusIcon),
                            ),
                          ),
                          SizedBox(width: AppDimensions.horizontalGapMedium),
                          Expanded(child: Bone.text(words: 2)),
                        ],
                      ),
                      SizedBox(height: AppDimensions.spaceCardLarge),
                      const Bone.text(words: 9),
                      SizedBox(height: AppDimensions.spaceCompact),
                      const Bone.text(words: 8),
                      SizedBox(height: AppDimensions.spaceCompact),
                      const Bone.text(words: 5),
                    ],
                  ),
                ),
              ),
            ],

            // Skills section
            Card(
              elevation: 0,
              margin: EdgeInsets.zero,
              color: const Color(0xFFF1F3F5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
              ),
              child: Padding(
                padding: EdgeInsets.all(AppDimensions.spaciousCardPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Bone.square(
                          size: AppDimensions.sectionIconContainerSize,
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppDimensions.radiusIcon),
                          ),
                        ),
                        SizedBox(width: AppDimensions.horizontalGapMedium),
                        Bone.text(words: 2),
                      ],
                    ),
                    SizedBox(height: AppDimensions.spaceCardLarge),
                    Wrap(
                      spacing: AppDimensions.horizontalGapSmall,
                      runSpacing: AppDimensions.spaceCompact,
                      children: [
                        Bone(
                          width: AppDimensions.width(85),
                          height: AppDimensions.height(32),
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppDimensions.radiusChip),
                          ),
                        ),
                        Bone(
                          width: AppDimensions.width(100),
                          height: AppDimensions.height(32),
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppDimensions.radiusChip),
                          ),
                        ),
                        Bone(
                          width: AppDimensions.width(75),
                          height: AppDimensions.height(32),
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppDimensions.radiusChip),
                          ),
                        ),
                        Bone(
                          width: AppDimensions.width(95),
                          height: AppDimensions.height(32),
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppDimensions.radiusChip),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
