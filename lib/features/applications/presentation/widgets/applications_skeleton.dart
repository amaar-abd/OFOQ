import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ApplicationsSkeleton extends StatelessWidget {
  const ApplicationsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: EdgeInsets.fromLTRB(
        AppDimensions.pageHorizontal,
        AppDimensions.spaceM,
        AppDimensions.pageHorizontal,
        AppDimensions.pageBottom,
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
            const Bone.text(words: 9),

            SizedBox(height: AppDimensions.spaceL),

            _buildFiltersSkeleton(),

            SizedBox(height: AppDimensions.spaceL),

            const _ApplicationCardSkeleton(),

            SizedBox(height: AppDimensions.spaceM),

            const _ApplicationCardSkeleton(),

            SizedBox(height: AppDimensions.spaceM),

            const _ApplicationCardSkeleton(),
          ],
        ),
      ),
    );
  }

  Widget _buildFiltersSkeleton() {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spaceXS),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Row(
        children: [
          for (int index = 0; index < 3; index++) ...[
            if (index > 0) SizedBox(width: AppDimensions.spaceXS),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: AppDimensions.spaceM,
                  horizontal: AppDimensions.spaceXS,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                ),
                child: Column(
                  children: [
                    Bone.text(words: 2),
                    SizedBox(height: AppDimensions.spaceXS),
                    Bone(
                      width: AppDimensions.iconLarge,
                      height: AppDimensions.spaceL,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusM,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ApplicationCardSkeleton extends StatelessWidget {
  const _ApplicationCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaceM),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Bone.square(
                size: AppDimensions.iconLarge * 1.5,
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              ),
              SizedBox(width: AppDimensions.spaceM),
              const Expanded(child: Bone.text(words: 2)),
              SizedBox(width: AppDimensions.spaceS),
              Bone(
                width: AppDimensions.iconLarge * 2.5,
                height: AppDimensions.spaceL,
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              ),
            ],
          ),

          SizedBox(height: AppDimensions.spaceM),

          const Bone.text(words: 5),

          SizedBox(height: AppDimensions.spaceS),

          const Bone.text(words: 4),

          SizedBox(height: AppDimensions.spaceM),

          SizedBox(height: AppDimensions.spaceM),

          Row(
            children: [
              Bone.icon(),
              SizedBox(width: AppDimensions.spaceS),
              const Expanded(child: Bone.text(words: 3)),
              Bone.icon(),
            ],
          ),
        ],
      ),
    );
  }
}
