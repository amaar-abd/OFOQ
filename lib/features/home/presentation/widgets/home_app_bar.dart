import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/providers/supabase_provider.dart';
import 'package:ofoq/core/widgets/profile_avatar.dart';
import 'package:ofoq/features/account/presentation/providers/profile_provider.dart';

class HomeAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => Size.fromHeight(56.0);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final profileAsync = ref.watch(profileNotifierProvider);

    final avatarPath = profileAsync.when(
      data: (profile) => profile.avatarPath,
      loading: () => null,
      error: (_, _) => null,
    );

    final avatarUrl = avatarPath == null || avatarPath.isEmpty
        ? null
        : ref
              .watch(supabaseClientProvider)
              .storage
              .from('avatars')
              .getPublicUrl(avatarPath);

    final isProfileLoading = profileAsync.isLoading && !profileAsync.hasValue;

    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: AppDimensions.appBarHeight,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: colors.surface,
      surfaceTintColor: Colors.transparent,
      leadingWidth: AppDimensions.appBarLeadingWidth,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: AppDimensions.appBarInset),
        child: Padding(
          padding: EdgeInsets.all(2.r),
          child: Container(
            width: 45.w,
            height: 45.h,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.primary.withAlpha(200),
                width: AppDimensions.borderWidthThin,
              ),
            ),
            child: ProfileAvatar(
              imageUrl: avatarUrl,
              size: AppDimensions.homeAvatarContentSize,
              isLoading: isProfileLoading,
            ),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsetsDirectional.only(end: AppDimensions.appBarInset),
          child: Container(
            width: 45.w,
            height: 45.h,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.primary.withAlpha(200),
                width: AppDimensions.borderWidthThin,
              ),
            ),
            child: Icon(
              Icons.notifications_none_rounded,
              color: colors.primary,
              size: AppDimensions.homeAvatarContentSize,
            ),
          ),
        ),
      ],
    );
  }
}
