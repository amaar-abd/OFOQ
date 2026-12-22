import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/routes/reouter_path.dart';
import 'package:ofoq/core/widgets/app_snack_bar.dart';
import 'package:ofoq/features/authentication/presentation/providers/authentication_notifier.dart';

class DeleteAccountConfirmationDialog {
  static Future<void> show({
    required BuildContext context,
    required WidgetRef ref,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        bool isLoading = false;
        String? errorMessage;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            final theme = Theme.of(context);
            final colors = theme.colorScheme;

            Future<void> deleteAccount() async {
              setDialogState(() {
                isLoading = true;
                errorMessage = null;
              });

              try {
                final success = await ref
                    .read(authenticationNotifierProvider.notifier)
                    .deleteAccount();

                if (!context.mounted) return;

                if (success) {
                  Navigator.of(context).pop();

                  AppSnackBar.show(
                    message: 'account_deleted_successfully'.tr(),
                    context: context,
                    type: SnackBarType.success,
                  );

                  context.go(RouterPath.loginScreen);
                  return;
                }

                setDialogState(() {
                  isLoading = false;
                  errorMessage = 'account.delete_account_error'.tr();
                });
              } catch (_) {
                if (!context.mounted) return;

                setDialogState(() {
                  isLoading = false;
                  errorMessage = 'account.delete_account_error'.tr();
                });
              }
            }

            return AlertDialog(
              backgroundColor: colors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  AppDimensions.radiusCardLarge,
                ),
              ),
              title: Row(
                children: [
                  Icon(
                    Icons.person_remove_alt_1_rounded,
                    color: colors.error,
                    size: AppDimensions.iconLarge,
                  ),
                  SizedBox(width: AppDimensions.horizontalGapSmall),
                  Expanded(
                    child: Text(
                      'account.delete_account'.tr(),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'account.delete_account_confirmation'.tr(),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  if (errorMessage != null) ...[
                    SizedBox(height: AppDimensions.spaceM),
                    Text(
                      errorMessage!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.error,
                      ),
                    ),
                  ],
                ],
              ),
              actions: [
                TextButton(
                  onPressed: isLoading
                      ? null
                      : () => Navigator.of(context).pop(),
                  child: Text('account.cancel'.tr()),
                ),
                SizedBox(
                  height: AppDimensions.buttonHeight * 0.8,
                  child: FilledButton(
                    onPressed: isLoading ? null : deleteAccount,
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.error,
                      foregroundColor: colors.onError,
                    ),
                    child: isLoading
                        ? SizedBox(
                            width: AppDimensions.iconSmall,
                            height: AppDimensions.iconSmall,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colors.onError,
                            ),
                          )
                        : Text(
                            'account.delete_account_confirm'.tr(),
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
