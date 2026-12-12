import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/widgets/app_snack_bar.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';

class AboutDeveloperScreen extends StatelessWidget {
  const AboutDeveloperScreen({super.key});

  static const List<_SocialPlatform> _platforms = [
    _SocialPlatform(
      name: 'GitHub',
      assetPath: 'assets/icons/social/github.png',
      url: 'https://github.com/amaar-abd',
    ),
    _SocialPlatform(
      name: 'LinkedIn',
      assetPath: 'assets/icons/social/linkedin.png',
      url: 'https://www.linkedin.com/in/amaar-abd',
    ),
    _SocialPlatform(
      name: 'Facebook',
      assetPath: 'assets/icons/social/facebook.png',
      url: 'https://www.facebook.com/share/1Mj1pZRLbb/',
    ),
    _SocialPlatform(
      name: 'Instagram',
      assetPath: 'assets/icons/social/instagram.png',
      url: 'https://www.instagram.com/amaar_abd1?dmpr=MTVxcWZoN2Z0YXJ4bQ==',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'account.about_developer'.tr(),
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: colors.primary,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            AppDimensions.contentHorizontal,
            AppDimensions.spaceXL,
            AppDimensions.contentHorizontal,
            AppDimensions.pageBottom,
          ),
          child: Column(
            children: [
              SizedBox(height: AppDimensions.spaceXXL),
              Container(
                width: AppDimensions.profileDecorationSize,
                height: AppDimensions.profileDecorationSize,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colors.primary.withValues(alpha: 0.25),
                    width: AppDimensions.borderWidthThin,
                  ),
                ),
                child: Icon(
                  Icons.person_rounded,
                  size: AppDimensions.iconLargeState,
                  color: colors.primary,
                ),
              ),
              SizedBox(height: AppDimensions.spaceL),
              Text(
                'account.developer_name'.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.primary,
                ),
              ),
              SizedBox(height: AppDimensions.spaceS),
              Text(
                'account.developer_role'.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: AppDimensions.spaceXXL),
              Card(
                elevation: 1,
                shadowColor: Colors.black.withValues(alpha: 0.035),
                margin: EdgeInsets.zero,
                color: colors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusCardLarge,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(AppDimensions.cardPadding),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: _platforms.map((platform) {
                      return Expanded(child: _SocialLink(platform: platform));
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialPlatform {
  final String name;
  final String assetPath;
  final String url;

  const _SocialPlatform({
    required this.name,
    required this.assetPath,
    required this.url,
  });
}

class _SocialLink extends StatelessWidget {
  final _SocialPlatform platform;

  const _SocialLink({required this.platform});

  Future<void> _openLink(BuildContext context) async {
    final uri = Uri.parse(platform.url);

    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);

    if (!launched) {
      if (!context.mounted) return;
      AppSnackBar.show(
        message: 'account.link_open_error'.tr(),
        type: SnackBarType.error,
        context: context,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _openLink(context),
      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppDimensions.spaceS),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              platform.assetPath,
              width: AppDimensions.width(48),
              height: AppDimensions.width(48),
              fit: BoxFit.contain,
              semanticLabel: platform.name,
            ),
            SizedBox(height: AppDimensions.spaceS),
            Text(
              platform.name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
