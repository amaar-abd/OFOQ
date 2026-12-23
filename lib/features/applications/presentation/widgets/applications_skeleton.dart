import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ApplicationsSkeleton extends StatelessWidget {
  const ApplicationsSkeleton({super.key});

  ShimmerEffect _buildShimmerEffect({int duration = 1500}) {
    return ShimmerEffect(
      baseColor: const Color(0xFFF1F3F5),
      highlightColor: const Color(0xFFFAFBFC),
      duration: Duration(milliseconds: duration),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: EdgeInsets.fromLTRB(
        AppDimensions.contentHorizontal,
        AppDimensions.spaceCardLarge,
        AppDimensions.contentHorizontal,
        AppDimensions.spaceS,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Subtitle
          Skeletonizer(
            enabled: true,
            effect: _buildShimmerEffect(),
            child: const Bone.text(words: 8),
          ),

          SizedBox(height: AppDimensions.spaceL),

          // Filters
          Skeletonizer(
            enabled: true,
            effect: _buildShimmerEffect(),
            child: const _FiltersSkeleton(),
          ),

          SizedBox(height: AppDimensions.spaceL),

          // Separate application cards
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 4,
            separatorBuilder: (_, _) => SizedBox(height: AppDimensions.spaceM),
            itemBuilder: (context, index) {
              return Skeletonizer(
                enabled: true,
                effect: _buildShimmerEffect(duration: 1300 + (index * 180)),
                child: Card(
                  elevation: 1,
                  margin: EdgeInsets.zero,
                  color: Theme.of(context).colorScheme.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusCardLarge,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(AppDimensions.cardPadding),
                    child: const _ApplicationCardSkeleton(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FiltersSkeleton extends StatelessWidget {
  const _FiltersSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spaceS),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCardLarge),
      ),
      child: Card(
        elevation: 1,
        margin: EdgeInsets.zero,
        color: Theme.of(context).colorScheme.surface,
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.spaceS),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Bone.square(
                      size: AppDimensions.smallCompanyLogoSize,
                      borderRadius: BorderRadius.all(
                        Radius.circular(AppDimensions.radiusCardCompact),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Bone.square(
                      size: AppDimensions.smallCompanyLogoSize,
                      borderRadius: BorderRadius.all(
                        Radius.circular(AppDimensions.radiusCardCompact),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Bone.square(
                      size: AppDimensions.smallCompanyLogoSize,
                      borderRadius: BorderRadius.all(
                        Radius.circular(AppDimensions.radiusCardCompact),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ApplicationCardSkeleton extends StatelessWidget {
  const _ApplicationCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Company and status
        Row(
          children: [
            Bone.square(
              size: AppDimensions.smallCompanyLogoSize,
              borderRadius: BorderRadius.all(
                Radius.circular(AppDimensions.radiusCardCompact),
              ),
            ),
            SizedBox(width: AppDimensions.spaceS),
            const Expanded(child: Bone.text(words: 3)),
            SizedBox(width: AppDimensions.spaceS),
            const Bone.text(words: 1),
          ],
        ),

        SizedBox(height: AppDimensions.spaceL),

        // Job title
        const Align(
          alignment: AlignmentDirectional.topStart,
          child: Bone.text(words: 3),
        ),

        SizedBox(height: AppDimensions.spaceS),

        // Job metadata
        const Align(
          alignment: AlignmentDirectional.topStart,
          child: Bone.text(words: 3),
        ),

        SizedBox(height: AppDimensions.spaceM),

        const Bone(),

        SizedBox(height: AppDimensions.spaceM),

        // Application date and arrow
        Row(
          children: [
            const Bone.circle(size: 20),
            SizedBox(width: AppDimensions.spaceS),
            const Expanded(child: Bone.text(words: 2)),
            SizedBox(width: AppDimensions.spaceS),
            const Bone.square(size: 20),
          ],
        ),
      ],
    );
  }
}
