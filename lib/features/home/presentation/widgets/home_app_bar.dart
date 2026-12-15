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
  Size get preferredSize => Size.fromHeight(AppDimensions.appBarHeight);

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
        child: SizedBox(
          width: AppDimensions.homeAvatarSize,
          height: AppDimensions.homeAvatarSize,
          child: Stack(
            children: [
              Positioned.fill(
                child: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: ProfileAvatar(
                    imageUrl: avatarUrl,
                    size: AppDimensions.homeAvatarSize - 6.w,
                    isLoading: isProfileLoading,
                  ),
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colors.primary.withAlpha(200),
                      width: AppDimensions.borderWidthThin,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsetsDirectional.only(end: AppDimensions.appBarInset),
          child: Container(
            width: AppDimensions.homeAvatarSize,
            height: AppDimensions.homeAvatarSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.primary.withAlpha(200),
                width: AppDimensions.borderWidthThin,
              ),
            ),
            child: Icon(
              Icons.notifications_none_rounded,
              color: colors.primary,
              size: AppDimensions.iconLarge,
            ),
          ),
        ),
      ],
    );
  }
}
