import 'package:flutter/material.dart';

class JobDetailsErrorView extends StatelessWidget {
  final bool isArabic;
  final VoidCallback onRetry;

  const JobDetailsErrorView({
    super.key,
    required this.isArabic,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 58,
              color: colors.error,
            ),
            const SizedBox(height: 16),
            Text(
              isArabic
                  ? 'تعذر تحميل تفاصيل الوظيفة'
                  : 'Unable to load job details',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: onRetry,
              child: Text(isArabic ? 'إعادة المحاولة' : 'Try again'),
            ),
          ],
        ),
      ),
    );
  }
}