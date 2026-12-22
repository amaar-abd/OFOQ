
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class ApplicationWithdrawButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ApplicationWithdrawButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.delete_outline_rounded),
        label: Text(
          'application_details.withdraw'.tr(),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.error,
          side: BorderSide(
            color: colors.error,
          ),
          backgroundColor: colors.error.withValues(alpha: 0.04),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
        ),
      ),
    );
  }
}
