import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/utils/app_images.dart';
import 'package:ofoq/core/errors/error_message_handler.dart';
import 'package:ofoq/core/widgets/app_button.dart';
import 'package:ofoq/core/widgets/app_text_field.dart';
import 'package:ofoq/core/widgets/app_snack_bar.dart';
import 'package:ofoq/features/authentication/presentation/providers/authentication_notifier.dart';
import 'package:ofoq/features/authentication/presentation/states/authentication_state.dart';

class NewPasswordScreen extends ConsumerStatefulWidget {
  const NewPasswordScreen({super.key, this.onResetPassword, this.onBack});

  final ValueChanged<String>? onResetPassword;
  final VoidCallback? onBack;

  @override
  ConsumerState<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends ConsumerState<NewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await ref
        .read(authenticationNotifierProvider.notifier)
        .updatePassword(newPassword: _passwordController.text);

    if (!mounted || !success) return;

    AppSnackBar.show(
      context: context,
      message: 'auth.password_updated'.tr(),
      type: SnackBarType.success,
    );

    widget.onResetPassword?.call(_passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final authState = ref.watch(authenticationNotifierProvider);

    ref.listen<AuthenticationState>(authenticationNotifierProvider, (
      previous,
      next,
    ) {
      if (next.error != null && previous?.error != next.error) {
        AppSnackBar.show(
          context: context,
          message: ErrorMessageHandler.getMessage(next.error!),
          type: SnackBarType.error,
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: widget.onBack ?? () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.pageHorizontal,
            vertical: AppDimensions.spaceL,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: AppDimensions.spaceSection),
                Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                    Assets.assetsIconsIconLock,
                    height: AppDimensions.authIllustrationHeight,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXL),
                Text(
                  'new_password_title'.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceS),
                Text(
                  'new_password_description'.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.6,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceAuthSection),
                Text(
                  'new_password'.tr(),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceS),
                AppTextField(
                  controller: _passwordController,
                  hintText: 'new_password_hint'.tr(),
                  obscureText: true,
                  textInputAction: TextInputAction.next,
                  prefixIcon: const Icon(Icons.lock_outline),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'password_required'.tr();
                    }
                    return null;
                  },
                ),
                SizedBox(height: AppDimensions.spaceL),
                Text(
                  'confirm_password'.tr(),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceS),
                AppTextField(
                  controller: _confirmPasswordController,
                  hintText: 'confirm_password_hint'.tr(),
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  prefixIcon: const Icon(Icons.lock_outline),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'confirm_password_required'.tr();
                    }

                    if (value != _passwordController.text) {
                      return 'passwords_do_not_match'.tr();
                    }

                    return null;
                  },
                ),
                SizedBox(height: AppDimensions.spaceXL),
                AppButton(
                  text: 'reset_password'.tr(),
                  onPressed: authState.isLoading ? null : _resetPassword,
                  isLoading: authState.isLoading,
                  icon: const Icon(Icons.arrow_forward_rounded),
                ),
                SizedBox(height: AppDimensions.spaceL),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
