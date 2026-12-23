import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/providers/supabase_provider.dart';
import 'package:ofoq/core/routes/reouter_path.dart';
import 'package:ofoq/features/account/presentation/providers/profile_provider.dart';
import 'package:ofoq/features/account/presentation/widgets/account_completion_card.dart';
import 'package:ofoq/features/account/presentation/widgets/account_profile_header_skeleton.dart';
import 'package:ofoq/features/account/presentation/widgets/delete_account_confirmation_dialog.dart';
import 'package:ofoq/features/jobs/presentation/providers/saved_jobs_provider.dart';

import '../widgets/account_profile_header.dart';
import '../widgets/account_tile.dart';
import '../widgets/app_language_bottom_sheet.dart';
import '../widgets/logout_confirmation_dialog.dart';
import '../widgets/saved_jobs_count_badge.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final profileAsync = ref.watch(profileNotifierProvider);
    final savedJobsAsync = ref.watch(savedJobsProvider);
    final supabase = ref.watch(supabaseClientProvider);
    final isArabic = context.locale.languageCode == 'ar';

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsetsDirectional.fromSTEB(
            AppDimensions.contentHorizontal,
            AppDimensions.spaceL,
            AppDimensions.contentHorizontal,
            AppDimensions.pageBottom,
          ),
          children: [
            Container(
              child: profileAsync.when(
                data: (profile) => Column(
                  children: [
                    AccountProfileHeader(
                      displayName: profile.fullName ?? '',
                      headline: profile.headline,
                      avatarUrl:
                          profile.avatarPath == null ||
                              profile.avatarPath!.isEmpty
                          ? null
                          : supabase.storage
                                .from('avatars')
                                .getPublicUrl(profile.avatarPath!),
                    ),
                    ProfileCompletionCard(profile: profile),
                  ],
                ),

                loading: () => const AccountProfileHeaderSkeleton(),
                error: (_, _) => AccountProfileHeader(displayName: ''),
              ),
            ),

            SizedBox(height: AppDimensions.spaceSection),
            AccountTile(
              icon: Icons.person_outline_rounded,
              title: 'account.personal_information'.tr(),
              subtitle: 'account.personal_information_subtitle'.tr(),
              onTap: () {
                context.push(RouterPath.personalInformationScreen);
              },
            ),
            // Saved Jobs
            savedJobsAsync.when(
              data: (ids) => AccountTile(
                icon: Icons.bookmark_border_rounded,
                title: 'account.saved_jobs'.tr(),
                subtitle: 'account.saved_jobs_subtitle'.tr(),
                trailing: SavedJobsCountBadge(count: ids.length),
                onTap: () => context.push(RouterPath.savedJobsScreen),
              ),
              loading: () => AccountTile(
                icon: Icons.bookmark_border_rounded,
                title: 'account.saved_jobs'.tr(),
                subtitle: 'account.saved_jobs_subtitle'.tr(),
                trailing: SizedBox(
                  width: AppDimensions.iconSmall,
                  height: AppDimensions.iconSmall,
                  child: const CircularProgressIndicator(strokeWidth: 2),
                ),
                onTap: () => context.push(RouterPath.savedJobsScreen),
              ),
              error: (_, _) => AccountTile(
                icon: Icons.bookmark_border_rounded,
                title: 'account.saved_jobs'.tr(),
                subtitle: 'account.saved_jobs_subtitle'.tr(),
                onTap: () => context.push(RouterPath.savedJobsScreen),
              ),
            ),

            // Notifications
            AccountTile(
              icon: Icons.notifications_none_rounded,
              title: 'account.notifications'.tr(),
              subtitle: 'account.notifications_subtitle'.tr(),
              trailing: Switch(
                value: false,
                activeThumbColor: colors.secondary,
                activeTrackColor: colors.primary,
                inactiveThumbColor: colors.primary.withValues(alpha: 0.40),
                inactiveTrackColor: colors.primary.withValues(alpha: 0.10),
                trackOutlineColor: WidgetStatePropertyAll(
                  colors.outlineVariant.withValues(alpha: 0.35),
                ),
                onChanged: (value) {
                  // TODO: Connect notification preferences.
                },
              ),
            ),

            // App Language
            AccountTile(
              icon: Icons.language_rounded,
              title: 'account.app_language'.tr(),
              subtitle: isArabic
                  ? 'account.arabic'.tr()
                  : 'account.english'.tr(),
              onTap: () =>
                  AppLanguageBottomSheet.show(context: context, ref: ref),
            ),

            // About Developer
            AccountTile(
              icon: Icons.code,
              title: 'account.about_developer'.tr(),
              onTap: () => context.push(RouterPath.aboutDeveloperScreen),
            ),

            // Privacy Policy
            AccountTile(
              icon: Icons.privacy_tip_outlined,
              title: 'account.privacy_policy'.tr(),
              onTap: () => context.push(RouterPath.privacyPolicyScreen),
            ),

            // Terms and Conditions
            AccountTile(
              icon: Icons.description_outlined,
              title: 'account.terms_conditions'.tr(),
              onTap: () => context.push(RouterPath.termsConditionsScreen),
            ),

            // Delete Account
            AccountTile(
              icon: Icons.person_remove_alt_1_rounded,
              title: 'account.delete_account'.tr(),
              subtitle: 'account.delete_account_subtitle'.tr(),
              accentColor: colors.error,
              iconBackgroundColor: colors.error.withValues(alpha: 0.10),
              titleColor: colors.error,
              onTap: () => DeleteAccountConfirmationDialog.show(
                context: context,
                ref: ref,
              ),
            ),
            // Personal Information
            SizedBox(height: AppDimensions.spaceL),

            SizedBox(
              height: AppDimensions.buttonHeight,
              child: OutlinedButton.icon(
                onPressed: () =>
                    LogoutConfirmationDialog.show(context: context, ref: ref),
                icon: Icon(Icons.logout_rounded, color: colors.error),
                label: Text(
                  'account.logout'.tr(),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.error,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: colors.error.withValues(alpha: 0.4)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusCard,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
