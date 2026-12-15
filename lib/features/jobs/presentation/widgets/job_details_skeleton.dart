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
            // Job Header
            _buildHeader(),

            SizedBox(height: AppDimensions.spaceSectionXL),

            // Quick information
            _buildQuickInfo(),

            SizedBox(height: AppDimensions.spaceSection),

            // About
            _buildSection(),

            // Responsibilities
            _buildSection(),

            // Requirements
            _buildSection(),

            // Education
            _buildSection(),

            // Skills
            _buildSkills(),

            SizedBox(height: AppDimensions.spaceXL),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.headerCardPadding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusDecorative),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Bone.square(
                size: AppDimensions.largeCompanyLogoSize,
                borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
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

          Bone(width: double.infinity, height: AppDimensions.height(22)),

          SizedBox(height: AppDimensions.spaceCompact),

          Bone(
            width: AppDimensions.width(190),
            height: AppDimensions.height(22),
          ),

          SizedBox(height: AppDimensions.spaceSection),

          Wrap(
            spacing: AppDimensions.horizontalGapCompact,
            runSpacing: AppDimensions.spaceCompact,
            children: [_buildChip(115), _buildChip(95)],
          ),
        ],
      ),
    );
  }

  Widget _buildChip(double width) {
    return Bone(
      width: AppDimensions.width(width),
      height: AppDimensions.height(32),
      borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
    );
  }

  Widget _buildQuickInfo() {
    return Column(
      children: [
        _buildWhiteSkeletonCard(
          height: AppDimensions.height(88),
          radius: AppDimensions.radiusHomeCard,
        ),

        SizedBox(height: AppDimensions.spaceM),

        Row(
          children: [
            Expanded(child: _buildInfoCard()),
            SizedBox(width: AppDimensions.horizontalGapMedium),
            Expanded(child: _buildInfoCard()),
          ],
        ),

        SizedBox(height: AppDimensions.spaceM),

        Row(
          children: [
            Expanded(child: _buildInfoCard()),
            SizedBox(width: AppDimensions.horizontalGapMedium),
            Expanded(child: _buildInfoCard()),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoCard() {
    return _buildWhiteSkeletonCard(
      height: AppDimensions.height(88),
      radius: AppDimensions.radiusCard,
    );
  }

  Widget _buildWhiteSkeletonCard({
    required double height,
    required double radius,
  }) {
    return Container(
      width: double.infinity,
      height: height,
      padding: EdgeInsets.all(AppDimensions.spaceXS),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Bone(
        width: double.infinity,
        height: height - (AppDimensions.spaceXS * 2),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  Widget _buildSection() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: AppDimensions.spaceCard),
      padding: EdgeInsets.all(AppDimensions.spaciousCardPadding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Bone.square(
                size: AppDimensions.sectionIconContainerSize,
                borderRadius: BorderRadius.circular(AppDimensions.radiusIcon),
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
    );
  }

  Widget _buildSkills() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaciousCardPadding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Bone.square(
                size: AppDimensions.sectionIconContainerSize,
                borderRadius: BorderRadius.circular(AppDimensions.radiusIcon),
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
              _buildChip(85),
              _buildChip(100),
              _buildChip(75),
              _buildChip(95),
            ],
          ),
        ],
      ),
    );
  }
}
