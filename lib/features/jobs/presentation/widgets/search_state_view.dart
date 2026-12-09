import 'package:flutter/material.dart';

class SearchStateView extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? image;
  final IconData? icon;

  const SearchStateView({
    super.key,
    required this.title,
    required this.subtitle,
    this.image,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (image != null)
              Image.asset(image!, width: 250, height: 250, fit: BoxFit.contain)
            else
              Icon(
                icon ?? Icons.info_outline_rounded,
                size: 100,
                color: colors.secondary,
              ),

            const SizedBox(height: 5),

            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: colors.primary,
              ),
            ),

            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
