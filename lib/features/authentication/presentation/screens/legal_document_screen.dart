import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class LegalSection {
  final String title;
  final String content;

  const LegalSection({required this.title, required this.content});
}

class LegalDocumentScreen extends StatelessWidget {
  const LegalDocumentScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.sections,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<LegalSection> sections;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(title.tr(), style: theme.textTheme.titleMedium),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.pageHorizontal,
            vertical: AppDimensions.spaceL,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: AppDimensions.legalDocumentIconContainerSize,
                height: AppDimensions.legalDocumentIconContainerSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: AppDimensions.legalDocumentIconSize,
                  color: colors.primary,
                ),
              ),

              SizedBox(height: AppDimensions.spaceM),

              Text(
                title.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: AppDimensions.spaceS),

              Text(
                subtitle.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                  height: 1.5,
                ),
              ),

              SizedBox(height: AppDimensions.spaceXL),

              ...sections.map(
                (section) => Padding(
                  padding: EdgeInsets.only(bottom: AppDimensions.spaceL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        section.title.tr(),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: AppDimensions.spaceS),
                      Text(
                        section.content.tr(),
                        textAlign: TextAlign.start,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.7,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              buildDeveloperInfo(context),

              SizedBox(height: AppDimensions.spaceS),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDeveloperInfo(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    Widget infoRow({
      required IconData icon,
      required String label,
      required String value,
    }) {
      return Padding(
        padding: EdgeInsets.only(bottom: AppDimensions.spaceM),
        child: Row(
          children: [
            Icon(
              icon,
              size: AppDimensions.iconSection,
              color: colors.primary,
            ),
            SizedBox(width: AppDimensions.horizontalGapMedium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label.tr(), style: theme.textTheme.bodySmall),
                  Text(value, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('developer_info'.tr(), style: theme.textTheme.titleMedium),
        SizedBox(height: AppDimensions.spaceM),

        infoRow(
          icon: Icons.email_outlined,
          label: 'developer_email',
          value: 'amaarabd64@gmail.com',
        ),
        infoRow(
          icon: Icons.camera_alt_outlined,
          label: 'developer_instagram',
          value: 'amaar_abd_1',
        ),
        infoRow(
          icon: Icons.facebook,
          label: 'developer_facebook',
          value: 'amaar abd',
        ),
      ],
    );
  }
}
