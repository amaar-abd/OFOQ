import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/widgets/app_error_view.dart';
import 'package:ofoq/core/widgets/jobs_error_view.dart';
import 'package:ofoq/features/applications/presentation/providers/applications_providers.dart';
import 'package:ofoq/features/applications/presentation/widgets/application_card.dart';
import 'package:ofoq/features/applications/presentation/widgets/applications_empty_state.dart';
import 'package:ofoq/features/applications/presentation/widgets/applications_filter_bar.dart';
import 'package:ofoq/features/applications/presentation/widgets/applications_skeleton.dart';

class ApplicationsScreen extends ConsumerStatefulWidget {
  const ApplicationsScreen({super.key});

  @override
  ConsumerState<ApplicationsScreen> createState() => _ApplicationsScreenState();
}

class _ApplicationsScreenState extends ConsumerState<ApplicationsScreen> {
  ApplicationsFilter _selectedFilter = ApplicationsFilter.all;

  @override
  Widget build(BuildContext context) {
    final applicationsAsync = ref.watch(myApplicationsProvider);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'applications.title'.tr(),
          style: theme.textTheme.titleLarge?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: false,
        backgroundColor: colors.surface,
      ),
      body: applicationsAsync.when(
        loading: () => const ApplicationsSkeleton(),
        error: (error, stackTrace) => AppErrorView(
          error: error,
          onRetry: () => ref.invalidate(myApplicationsProvider),
        ),
        data: (applications) {
          final inProgressCount = applications
              .where((item) => !item.isCompleted)
              .length;

          final completedCount = applications
              .where((item) => item.isCompleted)
              .length;

          final filteredApplications = applications.where((application) {
            switch (_selectedFilter) {
              case ApplicationsFilter.all:
                return true;
              case ApplicationsFilter.inProgress:
                return !application.isCompleted;
              case ApplicationsFilter.completed:
                return application.isCompleted;
            }
          }).toList();

          return RefreshIndicator(
            onRefresh: () async {
              await ref.refresh(myApplicationsProvider.future);
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                AppDimensions.contentHorizontal,
                AppDimensions.spaceCardLarge,
                AppDimensions.contentHorizontal,
                AppDimensions.spaceS,
              ),
              children: [
                Text(
                  'applications.subtitle'.tr(),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceL),

                ApplicationsFilterBar(
                  selectedFilter: _selectedFilter,
                  allCount: applications.length,
                  inProgressCount: inProgressCount,
                  completedCount: completedCount,
                  onFilterChanged: (filter) {
                    setState(() {
                      _selectedFilter = filter;
                    });
                  },
                ),

                SizedBox(height: AppDimensions.spaceL),

                if (filteredApplications.isEmpty)
                  ApplicationsEmptyState(
                    isAll: _selectedFilter == ApplicationsFilter.all,
                  )
                else
                  ...filteredApplications.map(
                    (application) => Padding(
                      padding: EdgeInsets.only(bottom: AppDimensions.spaceM),
                      child: ApplicationCard(
                        application: application,
                        onTap: () {
                          context.push('/applications/${application.id}');
                        },
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
