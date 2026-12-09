import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/errors/error_message_handler.dart';
import 'package:ofoq/core/routes/reouter_path.dart';
import 'package:ofoq/core/utils/app_images.dart';
import 'package:ofoq/core/widgets/app_button.dart';
import 'package:ofoq/core/widgets/app_snack_bar.dart';
import 'package:ofoq/core/widgets/app_text_field.dart';
import 'package:ofoq/features/authentication/presentation/providers/authentication_notifier.dart';
import 'package:ofoq/features/authentication/presentation/states/authentication_state.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({
    super.key,
    this.onRegister,
    this.onLogin,
    this.onTerms,
    this.onPrivacy,
  });

  final VoidCallback? onRegister;
  final VoidCallback? onLogin;
  final VoidCallback? onTerms;
  final VoidCallback? onPrivacy;

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _acceptedTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    if (!_acceptedTerms) {
      AppSnackBar.show(
        context: context,
        message: 'accept_terms'.tr(),
        type: SnackBarType.warning,
      );
      return;
    }

    ref
        .read(authenticationNotifierProvider.notifier)
        .signUp(
          fullName: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authenticationNotifierProvider);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    ref.listen<AuthenticationState>(authenticationNotifierProvider, (
      previous,
      next,
    ) {
      if (previous?.user == null && next.user != null) {
        AppSnackBar.show(
          context: context,
          message: 'auth.register_success'.tr(),
          type: SnackBarType.success,
        );
        widget.onRegister?.call();
      }

      if (next.error != null && previous?.error != next.error) {
        AppSnackBar.show(
          context: context,
          message: ErrorMessageHandler.getMessage(next.error!),
          type: SnackBarType.error,
        );
      }
    });

    return Scaffold(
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
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: IconButton(
                    onPressed: widget.onLogin,
                    icon: const Icon(Icons.arrow_back),
                    color: colors.primary,
                  ),
                ),

                Image.asset(
                  Assets.assetsIconsIconBriefcase,
                  height: AppDimensions.authIllustrationHeight,
                  fit: BoxFit.contain,
                ),

                SizedBox(height: AppDimensions.spaceCompact),

                Text(
                  'create_account'.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: AppDimensions.spaceS),

                Text(
                  'register_description'.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.6,
                  ),
                ),

                SizedBox(height: AppDimensions.spaceXL),

                AppTextField(
                  controller: _nameController,
                  hintText: 'full_name'.tr(),
                  textInputAction: TextInputAction.next,
                  prefixIcon: const Icon(Icons.person_outline),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'full_name_required'.tr();
                    }
                    return null;
                  },
                ),

                SizedBox(height: AppDimensions.spaceM),

                AppTextField(
                  controller: _emailController,
                  hintText: 'email'.tr(),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  prefixIcon: const Icon(Icons.email_outlined),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'email_required'.tr();
                    }

                    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch(value.trim())) {
                      return 'email_invalid'.tr();
                    }

                    return null;
                  },
                ),

                SizedBox(height: AppDimensions.spaceM),

                AppTextField(
                  controller: _passwordController,
                  hintText: 'password'.tr(),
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

                SizedBox(height: AppDimensions.spaceM),

                AppTextField(
                  controller: _confirmPasswordController,
                  hintText: 'confirm_password'.tr(),
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  prefixIcon: const Icon(Icons.lock_outline),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'confirm_password_required'.tr();
                    }

                    if (value != _passwordController.text) {
                      return 'password_mismatch'.tr();
                    }

                    return null;
                  },
                ),

                SizedBox(height: AppDimensions.spaceM),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: _acceptedTerms,
                      onChanged: (value) {
                        setState(() {
                          _acceptedTerms = value ?? false;
                        });
                      },
                    ),

                    Expanded(
                      child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text('agree_to_terms'.tr()),

                          TextButton(
                            onPressed: widget.onTerms,
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                horizontal:
                                    AppDimensions.termsLinkHorizontalPadding,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'terms_and_conditions'.tr(),
                              style: TextStyle(
                                color: colors.secondary,
                                fontWeight: FontWeight.bold,
                                fontSize: AppDimensions.textSmall,
                              ),
                            ),
                          ),

                          Text('and'.tr()),

                          TextButton(
                            onPressed: widget.onPrivacy,
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                horizontal:
                                    AppDimensions.termsLinkHorizontalPadding,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'privacy_policy'.tr(),
                              style: TextStyle(
                                color: colors.secondary,
                                fontWeight: FontWeight.bold,
                                fontSize: AppDimensions.textSmall,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: AppDimensions.spaceL),

                AppButton(
                  text: 'create_account'.tr(),
                  icon: const Icon(Icons.arrow_forward),
                  isLoading: authState.isLoading,
                  onPressed: authState.isLoading ? null : _submit,
                ),

                SizedBox(height: AppDimensions.spaceL),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        'already_have_account'.tr(),
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),

                    TextButton(
                      onPressed: widget.onLogin,
                      child: Text(
                        'login'.tr(),
                        style: TextStyle(
                          color: colors.secondary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
