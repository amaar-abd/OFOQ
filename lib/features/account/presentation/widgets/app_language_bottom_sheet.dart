
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/providers/language_provider.dart';

class AppLanguageBottomSheet {
  AppLanguageBottomSheet._();

  static Future<void> show({
    required BuildContext context,
    required WidgetRef ref,
  }) async {
    final currentLanguage = context.locale.languageCode;

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusCardLarge),
        ),
      ),
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);
        final colors = theme.colorScheme;

        Widget languageOption({
          required String flag,
          required String label,
          required String code,
        }) {
          final isSelected = currentLanguage == code;

          return ListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppDimensions.radiusCard,
              ),
            ),
            selected: isSelected,
            selectedTileColor: colors.primary.withValues(alpha: 0.10),
            leading: Text(
              flag,
              style: TextStyle(
                fontSize: AppDimensions.fontSize(20),
              ),
            ),
            title: Text(
              label,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: isSelected
                    ? FontWeight.w800
                    : FontWeight.w500,
              ),
            ),
            trailing: isSelected
                ? Icon(
                    Icons.check_circle_rounded,
                    color: colors.secondary,
                  )
                : null,
            onTap: () async {
              Navigator.pop(sheetContext);

              await ref.read(languageProvider).changeLanguage(
                    context,
                    Locale(code),
                  );
            },
          );
        }

        return SafeArea(
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              AppDimensions.cardPadding,
              0,
              AppDimensions.cardPadding,
              AppDimensions.cardPadding,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    start: AppDimensions.spaceS,
                    bottom: AppDimensions.spaceS,
                  ),
                  child: Text(
                    'account.choose_language'.tr(),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                languageOption(
                  flag: '🇸🇾',
                  label: 'account.arabic'.tr(),
                  code: 'ar',
                ),
                SizedBox(height: AppDimensions.spaceXS),
                languageOption(
                  flag: '🇬🇧',
                  label: 'account.english'.tr(),
                  code: 'en',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
