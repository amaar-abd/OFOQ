import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'package:ofoq/features/authentication/presentation/widgets/%20auth_background.dart';
import 'package:ofoq/features/authentication/presentation/widgets/auth_header.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key, this.onForgotPassword, this.onRegister});

  final VoidCallback? onForgotPassword;
  final VoidCallback? onRegister;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authenticationNotifierProvider);

    ref.listen<AuthenticationState>(authenticationNotifierProvider, (
      previous,
      next,
    ) {
      // Login Success
      if (previous?.user == null && next.user != null) {
        AppSnackBar.show(
          context: context,
          message: 'auth.login_success'.tr(),
          type: SnackBarType.success,
        );

        context.go(RouterPath.homeScreen);
      }

      // Error
      if (next.error != null && previous?.error != next.error) {
        AppSnackBar.show(
          context: context,
          message: ErrorMessageHandler.getMessage(next.error!),
          type: SnackBarType.error,
        );
      }
    });

    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),

      child: Scaffold(
        body: AuthBackground(
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.pageHorizontal,
                vertical: AppDimensions.spaceXL,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AuthHeader(
                      iconPath: Assets.assetsImagesOfoqEmblem,
                      title: 'welcome_back'.tr(),
                      description: 'login_description'.tr(),
                    ),

                    SizedBox(height: AppDimensions.spaceAuthSection),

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

                    SizedBox(height: AppDimensions.spaceL),

                    AppTextField(
                      controller: _passwordController,
                      hintText: 'password'.tr(),
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                      prefixIcon: const Icon(Icons.lock_outline),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'password_required'.tr();
                        }
                        if (value.length < 8) {
                          return 'password_length'.tr();
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: AppDimensions.spaceS),

                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: widget.onForgotPassword,
                        child: Text(
                          'forgot_password'.tr(),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                            fontSize: AppDimensions.textSmallBody,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: AppDimensions.spaceL),

                    AppButton(
                      text: 'login'.tr(),
                      icon: const Icon(Icons.arrow_forward),
                      isLoading: authState.isLoading,
                      onPressed: authState.isLoading ? null : _signIn,
                    ),

                    SizedBox(height: AppDimensions.spaceXL),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            'dont_have_account'.tr(),
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        TextButton(
                          onPressed: widget.onRegister,
                          child: Text(
                            'create_account'.tr(),
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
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
        ),
      ),
    );
  }

  void _signIn() {
    if (!_formKey.currentState!.validate()) return;

    ref.read(authenticationNotifierProvider.notifier)
        .signIn(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }
}
