
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class SearchInputField extends StatelessWidget {
  final TextEditingController controller;
  final bool isArabic;
  final bool hasText;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const SearchInputField({
    super.key,
    required this.controller,
    required this.isArabic,
    required this.hasText,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return TextField(
      controller: controller,
      autofocus: true,
      textInputAction: TextInputAction.search,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: isArabic
            ? 'ابحث عن المسمى الوظيفي أو المجال...'
            : 'Search job title or field...',
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: hasText
            ? IconButton(
                onPressed: onClear,
                icon: const Icon(Icons.close_rounded),
              )
            : null,
        filled: true,
        fillColor: colors.surface,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppDimensions.fieldHorizontalPadding,
          vertical: AppDimensions.fieldCompactVerticalPadding,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          borderSide: BorderSide(
            color: colors.outlineVariant.withValues(alpha: 0.35),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          borderSide: BorderSide(
            color: colors.secondary,
            width: 1.3,
          ),
        ),
      ),
    );
  }
}
