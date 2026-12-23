import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CategorySkeleton extends StatelessWidget {
  const CategorySkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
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
                padding: EdgeInsets.symmetric(horizontal: AppDimensions.spaceS),
                child: Bone.text(words: 1),
              ),
            ],
          ),
        );
      },
    );
  }
}
