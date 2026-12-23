import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppDimensions {
  AppDimensions._();

  static double width(double designWidth) => designWidth.w;
  static double height(double designHeight) => designHeight.h;
  static double radius(double designRadius) => designRadius.r;
  static double fontSize(double designFontSize) => designFontSize.sp;

  // Spacing
  static double get spaceXS => 4.h;
  static double get spaceS => 8.h;
  static double get spaceM => 12.h;
  static double get spaceL => 16.h;
  static double get spaceXL => 24.h;
  static double get spaceXXL => 32.h;
  static double get spaceXXXL => 40.h;
  static double get spaceCompact => 10.h;
  static double get spaceTiny => 3.h;
  static double get spaceMicro => 5.h;
  static double get spaceTight => 6.h;
  static double get spaceNarrow => 7.h;
  static double get spaceNine => 9.h;
  static double get spaceCard => 14.h;
  static double get spaceCardInner => 15.h;
  static double get spaceCardTitle => 17.h;
  static double get spaceCardLarge => 18.h;
  static double get spaceSection => 20.h;
  static double get spaceSectionMedium => 22.h;
  static double get spaceSectionXL => 25.h;
  static double get spaceSectionLarge => 30.h;
  static double get spaceAuthSection => 36.h;

  // Horizontal Padding
  static double get pageHorizontal => 28.w;
  static double get contentHorizontal => 20.w;
  static double get appBarInset => 18.w;
  static double get appBarLeadingWidth => 68.w;
  static double get homeSearchPadding => 17.w;
  static double get buttonHorizontalPadding => 20.w;
  static double get splashHorizontalPadding => 24.w;
  static double get splashLogoMinimumWidth => 180.w;
  static double get splashLogoMaximumWidth => 270.w;
  static double get homeCategoryPadding => 5.w;
  static double get microHorizontalPadding => 4.w;
  static double get chipHorizontalPadding => 13.w;
  static double get horizontalGapTiny => 3.w;
  static double get horizontalGapMicro => 5.w;
  static double get horizontalGapSmall => 8.w;
  static double get horizontalGapCompact => 10.w;
  static double get horizontalGapMedium => 12.w;
  static double get horizontalGapNarrow => 7.w;
  static double get horizontalGapCard => 14.w;
  static double get horizontalGapNine => 9.w;
  static double get pageBottom => 28.h;
  static double get homePageBottom => 30.h;
  static double get termsLinkHorizontalPadding => 3.w;
  static double get authHeaderImageWidth => 200.w;
  static double get authHeaderImageHeight => 190.h;
  static double get onboardingTopPaddingLarge => 55.h;
  static double get onboardingTopPaddingSmall => 40.h;
  static double get onboardingBottomPaddingSmall => 20.h;
  static double get onboardingBottomPaddingLarge => 30.h;
  static double get onboardingBottomPaddingCompact => 20.h;

  // Buttons
  static double get buttonHeight => 56.h;
  static double get compactButtonHeight => 54.h;
  static double get appBarHeight => 72.h;
  static double get homeSearchHeight => 58.h;
  static double get homeCategoryVerticalPadding => 12.h;
  static double get chipVerticalPadding => 2.h;
  static double get chipLargeVerticalPadding => 9.h;

  // Text Fields
  static double get fieldHorizontalPadding => 16.w;
  static double get themeInputHorizontalPadding => 18.w;
  static double get fieldVerticalPadding => 16.h;
  static double get fieldCompactVerticalPadding => 15.h;
  static double get jobsCountVerticalPadding => 11.h;
  static double get cardPadding => 16.r;
  static double get compactCardPadding => 14.r;
  static double get spaciousCardPadding => 17.r;
  static double get headerCardPadding => 20.r;

  // Border Radius
  static double get radiusS => 8.r;
  static double get radiusChip => 10.r;
  static double get radiusIcon => 12.r;
  static double get radiusCardCompact => 14.r;
  static double get radiusHomeIcon => 13.r;
  static double get radiusCategoryIcon => 15.r;
  static double get radiusM => 16.r;
  static double get radiusCard => 18.r;
  static double get radiusCardLarge => 20.r;
  static double get radiusHomeCard => 22.r;
  static double get radiusL => 24.r;
  static double get radiusDecorative => 28.r;
  static double get radiusPill => 30.r;
  static double get radiusXL => 32.r;

  // Icons
  static double get iconSmall => 18.sp;
  static double get iconCompact => 14.sp;
  static double get iconTiny => 13.sp;
  static double get iconSmallMedium => 16.sp;
  static double get iconMediumSmall => 17.sp;
  static double get iconSection => 20.sp;
  static double get iconMedium => 22.sp;
  static double get iconLarge => 24.sp;
  static double get iconToolbar => 25.sp;
  static double get iconCategory => 26.sp;
  static double get iconExtraLarge => 30.sp;
  static double get iconLargeState => 42.sp;
  static double get iconEmptyState => 58.sp;
  static double get iconEmptyIllustration => 100.sp;
  static double get emptyJobsIconSize => 64.sp;
  static double get borderWidthThin => 2.r;

  // Onboarding
  static double get onboardingIndicatorActive => 12.w;
  static double get onboardingIndicatorInactive => 9.w;
  static double get onboardingIndicatorHorizontalMargin => 4.w;

  // Common UI elements
  static double get toolbarIconSize => 25.sp;
  static double get homeFeatureIconSize => 23.sp;
  static double get homeCategoryIconSize => 26.sp;
  static double get homeEmptyIconSize => 35.sp;
  static double get errorCloudIconSize => 42.sp;
  static double get smallCompanyLogoSize => 50.r;
  static double get infoIconContainerSize => 40.r;
  static double get searchCompanyLogoSize => 52.r;
  static double get largeCompanyLogoSize => 62.r;
  static double get sectionIconContainerSize => 39.r;
  static double get homeAvatarSize => 36.r;
  static double get homeAvatarContentSize => 30.r;
  static double get homeAvatarRadius => 21.r;
  static double get homeIconContainerSize => 43.r;
  static double get homeCardPadding => 19.r;
  static double get categoryIconContainerSize => 49.r;
  static double get profileDecorationSize => 120.r;
  static double get searchStateImageSize => 250.r;
  static double get authIllustrationHeight => 150.h;
  static double get onboardingDescriptionFontSize => 16.sp;
  static double get successIllustrationIconSize => 85.sp;
  static double get otpFieldWidth => 48.w;
  static double get otpFieldHeight => 56.h;
  static double get otpIllustrationSize => 122.r;
  static double get successIllustrationSize => 130.r;
  static double get searchStatePadding => 30.r;
  static double get legalDocumentIconContainerSize => 76.r;
  static double get legalDocumentIconSize => 38.sp;

  // Typography used by individual screens
  static double get textSmall => 12.sp;
  static double get textBody => 14.sp;
  static double get textCard => 13.sp;
  static double get textSmallBody => 13.sp;
  static double get textButton => 15.sp;
  static double get textCaption => 10.sp;
  static double get textCaptionMedium => 12.sp;

  // Job details header decoration
  static double get jobHeaderLargeDecorationSize => 280.r;
  static double get jobHeaderMediumDecorationSize => 150.r;
  static double get jobHeaderSmallDecorationSize => 55.r;
  static double get jobHeaderLargeTopOffset => -90.h;
  static double get jobHeaderLargeEndOffset => -70.w;
  static double get jobHeaderMediumBottomOffset => -60.h;
  static double get jobHeaderMediumStartOffset => -40.w;
  static double get jobHeaderSmallInset => 18.r;
  static double get jobHeaderAccentWidth => 44.w;
  static double get jobHeaderAccentHeight => 3.h;

  static double get networkErrorImageWidth => 320.w;
}
