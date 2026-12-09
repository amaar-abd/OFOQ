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

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key, this.onSendCode, this.onBackToLogin});

  final ValueChanged<String>? onSendCode;
  final VoidCallback? onBackToLogin;

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendCode() async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();

    final success = await ref
        .read(authenticationNotifierProvider.notifier)
        .requestPasswordReset(email: email);

    if (!mounted || !success) return;

    AppSnackBar.show(
      context: context,
      message: 'auth.password_reset_sent'.tr(),
      type: SnackBarType.success,
    );

    widget.onSendCode?.call(email);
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
          onPressed: widget.onBackToLogin ?? () => Navigator.of(context).pop(),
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
                    Assets.assetsIconsIconMail,
                    height: AppDimensions.authIllustrationHeight,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXL),
                Text(
                  'forgot_password_title'.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceS),
                Text(
                  'forgot_password_description'.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.6,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceAuthSection),
                Text(
                  'email_address'.tr(),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceS),
                AppTextField(
                  controller: _emailController,
                  hintText: 'email_hint'.tr(),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  prefixIcon: const Icon(Icons.email_outlined),
                  validator: (value) {
                    final email = value?.trim() ?? '';

                    if (email.isEmpty) {
                      return 'email_required'.tr();
                    }

                    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch(email)) {
                      return 'email_invalid'.tr();
                    }

                    return null;
                  },
                  onChanged: (_) {
                    _formKey.currentState?.validate();
                  },
                ),
                SizedBox(height: AppDimensions.spaceXL),
                AppButton(
                  text: 'send_verification_code'.tr(),
                  onPressed: authState.isLoading ? null : _sendCode,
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
