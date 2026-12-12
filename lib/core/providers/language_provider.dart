
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final languageProvider = Provider<LanguageController>((ref) {
  return LanguageController();
});

class LanguageController {
  Future<void> changeLanguage(
    BuildContext context,
    Locale locale,
  ) async {
    await context.setLocale(locale);
  }

  Future<void> toggleLanguage(BuildContext context) async {
    final currentLocale = context.locale;

    final newLocale = currentLocale.languageCode == 'ar'
        ? const Locale('en')
        : const Locale('ar');

    await changeLanguage(context, newLocale);
  }
}
