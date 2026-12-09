import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:pinput/pinput.dart';

import 'package:ofoq/core/theme/app_colors.dart';
import 'package:ofoq/core/utils/app_images.dart';
import 'package:ofoq/core/errors/error_message_handler.dart';
import 'package:ofoq/core/widgets/app_button.dart';
import 'package:ofoq/core/widgets/app_snack_bar.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/authentication/presentation/providers/authentication_notifier.dart';
import 'package:ofoq/features/authentication/presentation/states/authentication_state.dart';

class OtpVerificationScreen extends ConsumerStatefulWidget {
  const OtpVerificationScreen({
    super.key,
    required this.email,
    this.onVerify,
    this.onResend,
    this.onBack,
  });

  final String email;
  final ValueChanged<String>? onVerify;
  final VoidCallback? onResend;
  final VoidCallback? onBack;

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen> {
  final _otpController = TextEditingController();

  Timer? _timer;
  int _remainingSeconds = 60;
  bool _isCodeComplete = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();

    setState(() {
      _remainingSeconds = 60;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_remainingSeconds <= 1) {
        timer.cancel();
        setState(() => _remainingSeconds = 0);
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  Future<void> _resendCode() async {
    final success = await ref
        .read(authenticationNotifierProvider.notifier)
        .requestPasswordReset(email: widget.email);

    if (!mounted || !success) return;

    _otpController.clear();

    setState(() {
      _isCodeComplete = false;
    });

    _startTimer();

    AppSnackBar.show(
      context: context,
      message: 'auth.otp_resent'.tr(),
      type: SnackBarType.success,
    );

    widget.onResend?.call();
  }

  Future<void> _verifyCode() async {
    if (_otpController.text.length != 6) return;

    final token = _otpController.text;

    final success = await ref
        .read(authenticationNotifierProvider.notifier)
        .verifyPasswordResetOTP(email: widget.email, token: token);

    if (!mounted || !success) return;

    AppSnackBar.show(
      context: context,
      message: 'otp_verified'.tr(),
      type: SnackBarType.success,
    );

    widget.onVerify?.call(token);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    super.dispose();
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

    final defaultPinTheme = PinTheme(
      width: AppDimensions.otpFieldWidth,
      height: AppDimensions.otpFieldHeight,
      textStyle: theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: colors.onSurface,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(color: colors.outlineVariant),
      ),
    );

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: AppDimensions.spaceSection),
              Align(
                alignment: Alignment.center,
                child: Container(
                  width: AppDimensions.otpIllustrationSize,
                  height: AppDimensions.otpIllustrationSize,
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.08),
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    Assets.assetsIconsIconPlane,
                    width: AppDimensions.otpIllustrationSize,
                    height: AppDimensions.otpIllustrationSize,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: AppDimensions.spaceXL),
              Text(
                'verify_email_title'.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),
              SizedBox(height: AppDimensions.spaceM),
              Text(
                'verify_email_description'.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                  height: 1.6,
                ),
              ),
              SizedBox(height: AppDimensions.spaceM),
              Text(
                widget.email,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: AppColors.accentDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: AppDimensions.spaceXXXL),
              Pinput(
                length: 6,
                controller: _otpController,
                enabled: !authState.isLoading,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: defaultPinTheme.copyWith(
                  decoration: defaultPinTheme.decoration!.copyWith(
                    border: Border.all(color: colors.primary, width: 1.5),
                  ),
                ),
                submittedPinTheme: defaultPinTheme.copyWith(
                  decoration: defaultPinTheme.decoration!.copyWith(
                    border: Border.all(color: colors.primary),
                  ),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {
                    _isCodeComplete = value.length == 6;
                  });
                },
              ),
              SizedBox(height: AppDimensions.spaceXL),
              AppButton(
                text: 'verify_code'.tr(),
                onPressed: _isCodeComplete && !authState.isLoading
                    ? _verifyCode
                    : null,
                isLoading: authState.isLoading,
                icon: const Icon(Icons.arrow_forward_rounded),
              ),
              SizedBox(height: AppDimensions.spaceL),
              Center(
                child: _remainingSeconds > 0
                    ? Text(
                        'resend_code_in'.tr(
                          namedArgs: {'seconds': '$_remainingSeconds'},
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      )
                    : TextButton(
                        onPressed: authState.isLoading ? null : _resendCode,
                        child: Text(
                          'resend_code'.tr(),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
