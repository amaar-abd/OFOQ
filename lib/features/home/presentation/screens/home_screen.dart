import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/routes/reouter_path.dart';
import 'package:ofoq/features/authentication/presentation/providers/authentication_notifier.dart';
import 'package:ofoq/features/jobs/domain/entities/job_category.dart';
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
      appBar: _buildAppBar(context, ref, isArabic),
      body: profileState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => _ErrorView(
          isArabic: isArabic,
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

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    WidgetRef ref,
    bool isArabic,
  ) {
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
          tooltip: isArabic ? 'الحساب' : 'Account',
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
                  Text(isArabic ? 'تسجيل الخروج' : 'Sign out'),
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

class _HomeContent extends StatelessWidget {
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
  Widget build(BuildContext context) {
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
          // Search
          _HomeSearchField(isArabic: isArabic),

          SizedBox(height: AppDimensions.spaceSection),

          // Complete profile
          _CompleteProfileCard(isArabic: isArabic),

          SizedBox(height: AppDimensions.spaceSectionXL),

          // Categories
          _SectionHeader(
            title: isArabic ? 'استكشف المجالات' : 'Explore Categories',
            subtitle: isArabic
                ? 'اكتشف الفرص حسب مجالك المهني'
                : 'Discover opportunities by your field',
          ),

          SizedBox(height: AppDimensions.spaceL),

          _CategoriesGrid(isArabic: isArabic),

          SizedBox(height: AppDimensions.spaceSectionLarge),

          // Suggested jobs
          _SectionHeader(
            title: isArabic ? 'وظائف قد تهمك' : 'Jobs You May Like',
            subtitle: isArabic
                ? 'فرص مختارة لتبدأ استكشافها'
                : 'Opportunities worth exploring',
            showViewAll: true,
            onViewAll: () {
              context.go(RouterPath.jobsScreen);
            },
          ),

          SizedBox(height: AppDimensions.spaceCard),

          jobsAsync.when(
            loading: () => const _JobsLoading(),
            error: (_, _) => _JobsError(isArabic: isArabic),
            data: (jobs) {
              if (jobs.isEmpty) {
                return _EmptyJobs(isArabic: isArabic);
              }

              return Padding(
                padding: EdgeInsets.zero,
                child: Column(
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
                ),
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
  final bool isArabic;

  const _HomeSearchField({required this.isArabic});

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
                isArabic
                    ? 'ابحث عن وظيفة أو شركة...'
                    : 'Search jobs or companies...',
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
  final bool isArabic;

  const _CompleteProfileCard({required this.isArabic});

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
                      isArabic ? 'أكمل ملفك الشخصي' : 'Complete Your Profile',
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
                isArabic
                    ? 'أضف مهاراتك وخبراتك ومعلوماتك المهنية لتمنح أصحاب العمل صورة أوضح عنك.'
                    : 'Add your skills, experience and professional details to help employers get to know you.',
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
                    isArabic ? 'استكمل بياناتك' : 'Complete your details',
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

  const _CategoriesGrid({required this.isArabic});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(mainCategoriesProvider);

    return categoriesAsync.when(
      loading: () => Padding(
        padding: EdgeInsets.symmetric(
          vertical: AppDimensions.spaceSectionLarge,
        ),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (_, _) => Center(
        child: TextButton(
          onPressed: () => ref.invalidate(mainCategoriesProvider),
          child: Text(isArabic ? 'إعادة تحميل المجالات' : 'Retry categories'),
        ),
      ),
      data: (categories) {
        if (categories.isEmpty) {
          return Center(
            child: Text(
              isArabic
                  ? 'لا توجد مجالات متاحة حالياً'
                  : 'No categories available',
            ),
          );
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
            return _CategoryCard(
              category: categories[index],
              isArabic: isArabic,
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

  const _CategoryCard({required this.category, required this.isArabic});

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
      color: colors.surface,
      borderRadius: BorderRadius.circular(AppDimensions.radiusCardCompact),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          final uri = Uri(
            path: RouterPath.jobsScreen,
            queryParameters: {'categoryId': category.id},
          );

          context.go(uri.toString());
        },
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
              color: colors.outlineVariant.withValues(alpha: 0.1),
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
                    color: colors.secondary.withValues(alpha: 0.11),
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusCategoryIcon,
                    ),
                  ),
                  child: Icon(
                    _getCategoryIcon(),
                    size: AppDimensions.homeCategoryIconSize,
                    color: colors.secondary,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceCompact),
                Text(
                  _categoryName(category.name, isArabic),
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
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
              Localizations.localeOf(context).languageCode == 'ar'
                  ? 'عرض الكل'
                  : 'View all',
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
  final bool isArabic;

  const _JobsError({required this.isArabic});

  @override
  Widget build(BuildContext context) {
    return Text(
      isArabic
          ? 'تعذر تحميل الوظائف حالياً.'
          : 'Unable to load jobs right now.',
      style: TextStyle(color: Theme.of(context).colorScheme.error),
    );
  }
}

class _EmptyJobs extends StatelessWidget {
  final bool isArabic;

  const _EmptyJobs({required this.isArabic});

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
              isArabic
                  ? 'لا توجد وظائف متاحة حالياً.'
                  : 'No jobs available at the moment.',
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
  final bool isArabic;
  final VoidCallback onRetry;

  const _ErrorView({required this.isArabic, required this.onRetry});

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
              isArabic ? 'تعذر تحميل الملف الشخصي' : 'Failed to load profile',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            SizedBox(height: AppDimensions.spaceCard),
            ElevatedButton(
              onPressed: onRetry,
              child: Text(isArabic ? 'إعادة المحاولة' : 'Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

String _categoryName(String name, bool isArabic) {
  if (!isArabic) return name;

  const translations = {
    'Technology & IT': 'التقنية وتكنولوجيا',
    'Design & Creative': 'التصميم',
    'Engineering': 'الهندسة',
    'Finance & Accounting': 'المالية والمحاسبة',
    'Education': 'التعليم',
    'Healthcare': 'الرعاية الصحية',
    'Human Resources': 'الموارد البشرية',
    'Marketing': 'التسويق',
    'Operations & Administration': 'العمليات والإدارة',
    'Quality Assurance': 'ضمان الجودة',
    'Sales': 'المبيعات',
    'DevOps': 'ديف أوبس',
    'Full Stack Development': 'تطوير الويب المتكامل',
  };

  return translations[name] ?? name;
}
