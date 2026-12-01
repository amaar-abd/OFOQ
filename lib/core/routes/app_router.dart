import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ofoq/core/constants/app_constants.dart';
import 'package:ofoq/core/providers/shared_preferences_provider.dart';
import 'package:ofoq/core/providers/supabase_provider.dart';
import 'package:ofoq/core/routes/reouter_path.dart';
import 'package:ofoq/features/authentication/presentation/screens/forgot_password_screen.dart';
import 'package:ofoq/features/authentication/presentation/screens/login_screen.dart';
import 'package:ofoq/features/authentication/presentation/screens/new_password_screen.dart';
import 'package:ofoq/features/authentication/presentation/screens/password_changed_success_screen.dart';
import 'package:ofoq/features/authentication/presentation/screens/privacy_policy_screen.dart';
import 'package:ofoq/features/authentication/presentation/screens/register_screen.dart';
import 'package:ofoq/features/authentication/presentation/screens/terms_conditions_screen.dart';
import 'package:ofoq/features/authentication/presentation/screens/otp_verification_screen.dart';
import 'package:ofoq/features/home/presentation/screens/home_screen.dart';
import 'package:ofoq/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:ofoq/features/splash/splash_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouterPath.splash,
    routes: [
      GoRoute(
        path: RouterPath.splash,
        builder: (context, state) {
          return Consumer(
            builder: (context, ref, child) {
              return SplashScreen(
                onFinished: () async {
                  final prefs = await ref.read(
                    sharedPreferencesServiceProvider.future,
                  );

                  final isOnboardingCompleted =
                      prefs.getBool(AppConstants.onboardingKey) ?? false;

                  if (!context.mounted) return;

                  if (!isOnboardingCompleted) {
                    context.go(RouterPath.onboardingScreen);
                    return;
                  }
                  final session = ref
                      .read(supabaseClientProvider)
                      .auth
                      .currentSession;

                  context.go(
                    session != null
                        ? RouterPath.homeScreen
                        : RouterPath.loginScreen,
                  );
                },
              );
            },
          );
        },
      ),
      GoRoute(
        path: RouterPath.onboardingScreen,
        builder: (context, state) => OnboardingScreen(
          onFinished: () {
            context.go(RouterPath.loginScreen);
          },
        ),
      ),
      GoRoute(
        path: RouterPath.loginScreen,
        builder: (context, state) => LoginScreen(
          onRegister: () {
            context.push(RouterPath.registerScreen);
          },
          onForgotPassword: () {
            context.push(RouterPath.forgotPasswordScreen);
          },
        ),
      ),
      GoRoute(
        path: RouterPath.registerScreen,
        builder: (context, state) => RegisterScreen(
          onLogin: () {
            context.pop();
          },
          onPrivacy: () {
            context.push(RouterPath.privacyPolicyScreen);
          },
          onTerms: () {
            context.push(RouterPath.termsConditionsScreen);
          },
          onRegister: () {
            context.pop();
          },
        ),
      ),
      GoRoute(
        path: RouterPath.privacyPolicyScreen,
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),

      GoRoute(
        path: RouterPath.termsConditionsScreen,
        builder: (context, state) => const TermsConditionsScreen(),
      ),

      GoRoute(
        path: RouterPath.forgotPasswordScreen,
        builder: (context, state) => ForgotPasswordScreen(
          onBackToLogin: () => context.pop(),
          onSendCode: (email) {
            context.push(RouterPath.otpVerificationScreen, extra: email);
          },
        ),
      ),
      GoRoute(
        path: RouterPath.otpVerificationScreen,
        builder: (context, state) {
          final email = state.extra as String;

          return OtpVerificationScreen(
            email: email,
            onBack: () => context.pop(),
            onVerify: (code) {
              context.push(RouterPath.newPasswordScreen);
            },
          );
        },
      ),
      GoRoute(
        path: RouterPath.newPasswordScreen,
        builder: (context, state) => NewPasswordScreen(
          onBack: () => context.pop(),
          onResetPassword: (password) {
            context.pushReplacement(RouterPath.passwordChangedSuccessScreen);
          },
        ),
      ),
      GoRoute(
        path: RouterPath.passwordChangedSuccessScreen,
        builder: (context, state) => PasswordChangedSuccessScreen(
          onContinue: () {
            context.go(RouterPath.loginScreen);
          },
        ),
      ),
      GoRoute(
        path: RouterPath.homeScreen,
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}
