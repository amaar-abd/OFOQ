import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/jobs/presentation/widgets/job_card_skeleton.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: EdgeInsets.fromLTRB(
        AppDimensions.contentHorizontal,
        AppDimensions.spaceM,
        AppDimensions.contentHorizontal,
        AppDimensions.homePageBottom,
      ),
      child: Skeletonizer(
        enabled: true,
        effect: ShimmerEffect(
          baseColor: const Color(0xFFF1F3F5),
          highlightColor: const Color(0xFFFAFBFC),
          duration: const Duration(milliseconds: 1500),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: AppDimensions.homeSearchHeight,
              padding: EdgeInsets.all(AppDimensions.spaceXS),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
              ),
              child: Bone(
                width: double.infinity,
                height: double.infinity,
                borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
              ),
            ),

            SizedBox(height: AppDimensions.spaceSection),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppDimensions.homeCardPadding),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(
                  AppDimensions.radiusHomeCard,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Bone.square(
                        size: AppDimensions.homeIconContainerSize,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusHomeIcon,
                        ),
                      ),
                      SizedBox(width: AppDimensions.horizontalGapMedium),
                      Expanded(child: Bone.text(words: 3)),
                      Bone.icon(),
                    ],
                  ),
                  SizedBox(height: AppDimensions.spaceCardInner),
                  const Bone.text(words: 9),
                  SizedBox(height: AppDimensions.spaceCardInner),
                  Bone.text(words: 3),
                ],
              ),
            ),

            SizedBox(height: AppDimensions.spaceSectionXL),

            _buildSectionHeader(),

            SizedBox(height: AppDimensions.spaceL),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 6,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: AppDimensions.horizontalGapCompact,
                mainAxisSpacing: AppDimensions.spaceCompact,
                childAspectRatio: 0.90,
              ),
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusCardCompact,
                    ),
                    border: Border.all(color: const Color(0xFFF1F3F5)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Bone.square(
                        size: AppDimensions.categoryIconContainerSize,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusCategoryIcon,
                        ),
                      ),
                      SizedBox(height: AppDimensions.spaceCompact),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.spaceS,
                        ),
                        child: Bone.text(words: 1),
                      ),
                    ],
                  ),
                );
              },
            ),

            SizedBox(height: AppDimensions.spaceSectionLarge),

            _buildSectionHeader(),

            SizedBox(height: AppDimensions.spaceCard),

            const JobCardSkeleton(),
            SizedBox(height: AppDimensions.spaceCard),
            const JobCardSkeleton(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Bone.text(words: 3),
        SizedBox(height: AppDimensions.spaceXS),
        Bone.text(words: 5),
      ],
    );
  }
}
