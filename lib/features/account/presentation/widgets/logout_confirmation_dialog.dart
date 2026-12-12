import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/providers/supabase_provider.dart';
import 'package:ofoq/core/routes/reouter_path.dart';
import 'package:ofoq/core/widgets/app_snack_bar.dart';

class LogoutConfirmationDialog {
  LogoutConfirmationDialog._();

  static Future<void> show({
    required BuildContext context,
    required WidgetRef ref,
  }) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        bool isLoading = false;

        return StatefulBuilder(
          builder: (context, setState) {
            final colors = Theme.of(context).colorScheme;

            Future<void> handleLogout() async {
              if (isLoading) return;

              setState(() => isLoading = true);

              try {
                await ref.read(supabaseClientProvider).auth.signOut();

                if (context.mounted) {
                  Navigator.pop(context);
                }

                if (context.mounted) {
                  context.go(RouterPath.loginScreen);
                }
              } catch (error) {
                if (context.mounted) {
                  setState(() => isLoading = false);
                }
                if (context.mounted) {
                  AppSnackBar.show(
                    message: 'account.logout_error'.tr(),
                    type: SnackBarType.error,

                    context: context,
                  );
                }
              }
            }

            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  AppDimensions.radiusCardLarge,
                ),
              ),
              title: Text('account.logout_confirm_title'.tr()),
              content: Text('account.logout_confirm_message'.tr()),
              actions: [
                TextButton(
                  onPressed: isLoading ? null : () => Navigator.pop(context),
                  child: Text('account.cancel'.tr()),
                ),
                FilledButton(
                  onPressed: isLoading ? null : handleLogout,
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.error,
                    foregroundColor: colors.onError,
                    disabledBackgroundColor: colors.error.withValues(
                      alpha: 0.65,
                    ),
                    disabledForegroundColor: colors.onError,
                  ),
                  child: isLoading
                      ? SizedBox(
                          width: AppDimensions.iconSmall,
                          height: AppDimensions.iconSmall,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              colors.onError,
                            ),
                          ),
                        )
                      : Text('account.logout'.tr()),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
