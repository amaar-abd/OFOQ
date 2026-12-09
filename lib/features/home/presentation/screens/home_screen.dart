import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/routes/reouter_path.dart';
import 'package:ofoq/features/authentication/presentation/providers/authentication_notifier.dart';
import 'package:ofoq/features/jobs/domain/entities/job_category.dart';
import 'package:ofoq/features/jobs/domain/entities/job_filters.dart';
import 'package:ofoq/features/jobs/presentation/utils/job_display_formatter.dart';
import 'package:ofoq/features/profile/presentation/providers/profile_provider.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/presentation/providers/jobs_providers.dart';
import 'package:ofoq/features/jobs/presentation/widgets/job_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileNotifierProvider);
    final jobsAsync = ref.watch(publishedJobsProvider);

    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: _buildAppBar(context, ref),
      body: profileState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => _ErrorView(
          onRetry: () {
            ref.read(profileNotifierProvider.notifier).refreshProfile();
          },
        ),
        data: (profile) {
          return _HomeContent(
            fullName: profile.fullName,
            headline: profile.headline,
            isArabic: isArabic,
            jobsAsync: jobsAsync,
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;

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
        child: PopupMenuButton<String>(
          tooltip: 'home_screen.account_tooltip'.tr(),
          onSelected: (value) async {
            if (value == 'logout') {
              await ref.read(authenticationNotifierProvider.notifier).signOut();

              if (context.mounted) {
                context.go(RouterPath.loginScreen);
              }
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'logout',
              child: Row(
                children: [
                  const Icon(Icons.logout_rounded),
                  SizedBox(width: AppDimensions.horizontalGapCompact),
                  Text('home_screen.logout'.tr()),
                ],
              ),
            ),
          ],
          child: CircleAvatar(
            radius: AppDimensions.homeAvatarRadius,
            backgroundColor: colors.primary.withValues(alpha: 0.08),
            child: Icon(
              Icons.person_outline_rounded,
              color: colors.primary,
              size: AppDimensions.toolbarIconSize,
            ),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsetsDirectional.only(end: AppDimensions.appBarInset),
          child: Container(
            width: AppDimensions.homeIconContainerSize,
            height: AppDimensions.homeIconContainerSize,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(
                AppDimensions.radiusCardCompact,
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

// --------------------------------------------------
// Home content
// --------------------------------------------------

class _HomeContent extends ConsumerStatefulWidget {
  final String? fullName;
  final String? headline;
  final bool isArabic;
  final AsyncValue<List<Job>> jobsAsync;

  const _HomeContent({
    required this.fullName,
    required this.headline,
    required this.isArabic,
    required this.jobsAsync,
  });

  @override
  ConsumerState<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends ConsumerState<_HomeContent> {
  String? _selectedCategoryId;

  void _onCategorySelected(String categoryId) {
    setState(() {
      _selectedCategoryId = _selectedCategoryId == categoryId
          ? null
          : categoryId;
    });
  }

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(mainCategoriesProvider);

    final selectedCategoryName = categoriesAsync.maybeWhen(
      data: (categories) {
        final category = categories.where(
          (item) => item.id == _selectedCategoryId,
        );

        if (category.isEmpty) return null;

        return JobDisplayFormatter.categoryName(
          category.first.name,
          widget.isArabic,
        );
      },
      orElse: () => null,
    );

    final AsyncValue<List<Job>> displayedJobsAsync;

    if (_selectedCategoryId == null) {
      displayedJobsAsync = widget.jobsAsync;
    } else {
      displayedJobsAsync = ref.watch(
        filteredJobsProvider(
          JobFilters(categoryId: _selectedCategoryId, pageSize: 4),
        ),
      );
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        AppDimensions.contentHorizontal,
        AppDimensions.spaceM,
        AppDimensions.contentHorizontal,
        AppDimensions.homePageBottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _HomeSearchField(),

          SizedBox(height: AppDimensions.spaceSection),

          const _CompleteProfileCard(),

          SizedBox(height: AppDimensions.spaceSectionXL),

          _SectionHeader(
            title: 'home_screen.categories_title'.tr(),
            subtitle: 'home_screen.categories_subtitle'.tr(),
          ),

          SizedBox(height: AppDimensions.spaceL),

          _CategoriesGrid(
            isArabic: widget.isArabic,
            selectedCategoryId: _selectedCategoryId,
            onCategorySelected: _onCategorySelected,
          ),

          SizedBox(height: AppDimensions.spaceSectionLarge),

          _SectionHeader(
            title: selectedCategoryName ?? 'home_screen.jobs_title'.tr(),
            subtitle: selectedCategoryName == null
                ? 'home_screen.jobs_subtitle'.tr()
                : null,
            showViewAll: _selectedCategoryId == null,
            onViewAll: () {
              context.go(RouterPath.jobsScreen);
            },
          ),

          SizedBox(height: AppDimensions.spaceCard),

          displayedJobsAsync.when(
            loading: () => const _JobsLoading(),
            error: (_, _) => const _JobsError(),
            data: (jobs) {
              if (jobs.isEmpty) {
                return const _EmptyJobs();
              }

              return Column(
                children: jobs.take(4).map((job) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: AppDimensions.spaceCard),
                    child: JobCard(
                      job: job,
                      onTap: () {
                        context.push('${RouterPath.jobsScreen}/${job.id}');
                      },
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
// --------------------------------------------------
// Search field
// --------------------------------------------------

class _HomeSearchField extends StatelessWidget {
  const _HomeSearchField();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return InkWell(
      onTap: () {
        context.push(RouterPath.searchScreen);
      },
      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      child: Container(
        height: AppDimensions.homeSearchHeight,
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.homeSearchPadding,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
          border: Border.all(
            color: colors.outlineVariant.withValues(alpha: 0.8),
          ),
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withValues(alpha: 0.035),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              Icons.search_rounded,
              color: colors.primary,
              size: AppDimensions.iconLarge,
            ),
            SizedBox(width: AppDimensions.horizontalGapMedium),
            Expanded(
              child: Text(
                'home_screen.search_hint'.tr(),
                style: TextStyle(
                  color: colors.onSurface.withValues(alpha: 0.48),
                  fontSize: AppDimensions.textBody,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            // Icon(Icons.tune_rounded, color: colors.secondary, size: 22),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------
// Complete profile card
// --------------------------------------------------

class _CompleteProfileCard extends StatelessWidget {
  const _CompleteProfileCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.homeCardPadding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusHomeCard),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            colors.primary,
            Color.lerp(colors.primary, Colors.black, 0.22)!,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.17),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -28,
            top: -35,
            child: Container(
              width: AppDimensions.profileDecorationSize,
              height: AppDimensions.profileDecorationSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.055),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: AppDimensions.homeIconContainerSize,
                    height: AppDimensions.homeIconContainerSize,
                    decoration: BoxDecoration(
                      color: colors.secondary.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusHomeIcon,
                      ),
                    ),
                    child: Icon(
                      Icons.person_add_alt_1_rounded,
                      color: colors.secondary,
                      size: AppDimensions.homeFeatureIconSize,
                    ),
                  ),
                  SizedBox(width: AppDimensions.horizontalGapMedium),
                  Expanded(
                    child: Text(
                      'home_screen.complete_profile_title'.tr(),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white.withValues(alpha: 0.8),
                    size: AppDimensions.iconMediumSmall,
                  ),
                ],
              ),
              SizedBox(height: AppDimensions.spaceCardInner),
              Text(
                'home_screen.complete_profile_description'.tr(),
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.82),
                  fontSize: AppDimensions.textSmallBody,
                  height: 1.6,
                ),
              ),
              SizedBox(height: AppDimensions.spaceCardInner),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'home_screen.complete_profile_action'.tr(),
                    style: TextStyle(
                      color: colors.secondary,
                      fontWeight: FontWeight.w800,
                      fontSize: AppDimensions.textSmallBody,
                    ),
                  ),
                  SizedBox(width: AppDimensions.horizontalGapNarrow),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: colors.secondary,
                    size: AppDimensions.iconMediumSmall,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// Categories
// --------------------------------------------------
class _CategoriesGrid extends ConsumerWidget {
  final bool isArabic;
  final String? selectedCategoryId;
  final ValueChanged<String> onCategorySelected;

  const _CategoriesGrid({
    required this.isArabic,
    required this.selectedCategoryId,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(mainCategoriesProvider);

    return categoriesAsync.when(
      loading: () => Padding(
        padding: EdgeInsets.symmetric(
          vertical: AppDimensions.spaceSectionLarge,
        ),
        child: const Center(child: CircularProgressIndicator()),
      ),
      error: (_, _) => Center(
        child: TextButton(
          onPressed: () => ref.invalidate(mainCategoriesProvider),
          child: Text('home_screen.categories_retry'.tr()),
        ),
      ),
      data: (categories) {
        if (categories.isEmpty) {
          return Center(child: Text('home_screen.categories_empty'.tr()));
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length > 6 ? 6 : categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: AppDimensions.horizontalGapCompact,
            mainAxisSpacing: AppDimensions.spaceCompact,
            childAspectRatio: 0.90,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];

            return _CategoryCard(
              category: category,
              isArabic: isArabic,
              isSelected: selectedCategoryId == category.id,
              onTap: () => onCategorySelected(category.id),
            );
          },
        );
      },
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final JobCategory category;
  final bool isArabic;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.isArabic,
    required this.isSelected,
    required this.onTap,
  });

  IconData _getCategoryIcon() {
    final value = '${category.slug ?? ''} ${category.name}'.toLowerCase();

    if (value.contains('tech') || value.contains('it')) {
      return Icons.code_rounded;
    }
    if (value.contains('design') || value.contains('creative')) {
      return Icons.palette_outlined;
    }
    if (value.contains('finance') || value.contains('account')) {
      return Icons.calculate_outlined;
    }
    if (value.contains('legal') || value.contains('law')) {
      return Icons.gavel_rounded;
    }
    if (value.contains('architect')) {
      return Icons.architecture_rounded;
    }
    if (value.contains('engineer')) {
      return Icons.engineering_rounded;
    }
    if (value.contains('market')) {
      return Icons.campaign_rounded;
    }
    if (value.contains('sales')) {
      return Icons.point_of_sale_rounded;
    }
    if (value.contains('health')) {
      return Icons.medical_services_outlined;
    }
    if (value.contains('educat')) {
      return Icons.school_outlined;
    }
    if (value.contains('human') || value.contains('hr')) {
      return Icons.groups_outlined;
    }

    return Icons.work_outline_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: isSelected
          ? colors.primary.withValues(alpha: 0.07)
          : colors.surface,
      borderRadius: BorderRadius.circular(AppDimensions.radiusCardCompact),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        splashColor: colors.primary.withValues(alpha: 0.08),
        highlightColor: colors.primary.withValues(alpha: 0.04),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.homeCategoryPadding,
            vertical: AppDimensions.homeCategoryVerticalPadding,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              AppDimensions.radiusCardCompact,
            ),
            border: Border.all(
              color: isSelected
                  ? colors.primary.withValues(alpha: 0.65)
                  : colors.outlineVariant.withValues(alpha: 0.1),
              width: isSelected ? 1.4 : 1,
            ),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: AppDimensions.categoryIconContainerSize,
                  height: AppDimensions.categoryIconContainerSize,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? colors.primary.withValues(alpha: 0.12)
                        : colors.secondary.withValues(alpha: 0.11),
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusCategoryIcon,
                    ),
                  ),
                  child: Icon(
                    _getCategoryIcon(),
                    size: AppDimensions.homeCategoryIconSize,
                    color: isSelected ? colors.primary : colors.secondary,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceCompact),
                Text(
                  JobDisplayFormatter.categoryName(category.name, isArabic),
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                    height: 1.35,
                    color: colors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// --------------------------------------------------
// Section header
// --------------------------------------------------

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool showViewAll;
  final VoidCallback? onViewAll;

  const _SectionHeader({
    required this.title,
    this.subtitle,
    this.showViewAll = false,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: colors.primary,
                ),
              ),
              if (subtitle != null) ...[
                SizedBox(height: AppDimensions.spaceXS),
                Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurface.withValues(alpha: 0.58),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (showViewAll)
          TextButton(
            onPressed: onViewAll,
            child: Text(
              'home_screen.view_all'.tr(),
              style: TextStyle(
                color: colors.secondary,
                fontWeight: FontWeight.w800,
                fontSize: AppDimensions.textSmall,
              ),
            ),
          ),
      ],
    );
  }
}

// --------------------------------------------------
// Loading / Error / Empty states
// --------------------------------------------------

class _JobsLoading extends StatelessWidget {
  const _JobsLoading();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.spaceSection),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class _JobsError extends StatelessWidget {
  const _JobsError();

  @override
  Widget build(BuildContext context) {
    return Text(
      'home_screen.jobs_error'.tr(),
      style: TextStyle(color: Theme.of(context).colorScheme.error),
    );
  }
}

class _EmptyJobs extends StatelessWidget {
  const _EmptyJobs();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppDimensions.spaceSection),
        child: Column(
          children: [
            Icon(
              Icons.work_outline_rounded,
              size: AppDimensions.homeEmptyIconSize,
              color: Theme.of(context).colorScheme.onSurface
                  .withValues(alpha: 0.35),
            ),
            SizedBox(height: AppDimensions.spaceCompact),
            Text(
              'home_screen.jobs_empty'.tr(),
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface
                    .withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------
// Profile error state
// --------------------------------------------------

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.radius(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: AppDimensions.errorCloudIconSize,
              color: colors.error,
            ),
            SizedBox(height: AppDimensions.spaceCard),
            Text(
              'home_screen.profile_error'.tr(),
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            SizedBox(height: AppDimensions.spaceCard),
            ElevatedButton(
              onPressed: onRetry,
              child: Text('home_screen.retry'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
