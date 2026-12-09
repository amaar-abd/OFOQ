import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/routes/reouter_path.dart';
import 'package:ofoq/core/utils/app_images.dart';
import 'package:ofoq/features/jobs/domain/entities/job_filters.dart';
import 'package:ofoq/features/jobs/presentation/providers/jobs_providers.dart';
import 'package:ofoq/features/jobs/presentation/widgets/search_input_field.dart';
import 'package:ofoq/features/jobs/presentation/widgets/search_results_list.dart';
import 'package:ofoq/features/jobs/presentation/widgets/search_state_view.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  Timer? _debounce;

  String _searchQuery = '';
  bool _hasText = false;

  late JobFilters _filters;

  @override
  void initState() {
    super.initState();
    _filters = const JobFilters();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();

    setState(() {
      _hasText = value.isNotEmpty;
    });

    _debounce = Timer(const Duration(milliseconds: 450), () {
      if (!mounted) return;

      final query = value.trim();

      setState(() {
        _searchQuery = query;
        _filters = query.isEmpty
            ? const JobFilters()
            : JobFilters(searchQuery: query, page: 0, pageSize: 20);
      });
    });
  }

  void _clearSearch() {
    _debounce?.cancel();
    _controller.clear();

    setState(() {
      _hasText = false;
      _searchQuery = '';
      _filters = const JobFilters();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        titleSpacing: 0,
        title: Text(
          'search.title'.tr(),
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppDimensions.contentHorizontal,
              AppDimensions.spaceS,
              AppDimensions.contentHorizontal,
              AppDimensions.spaceL,
            ),
            child: SearchInputField(
              controller: _controller,
              hasText: _hasText,
              onChanged: _onSearchChanged,
              onClear: _clearSearch,
            ),
          ),
          Expanded(child: _buildSearchContent(isArabic)),
        ],
      ),
    );
  }

  Widget _buildSearchContent(bool isArabic) {
    if (_searchQuery.isEmpty) {
      return SearchStateView(
        image: Assets.assetsIconsSearch,
        title: 'search.initial_title'.tr(),
        subtitle: 'search.initial_subtitle'.tr(),
      );
    }

    final jobsAsync = ref.watch(filteredJobsProvider(_filters));

    return jobsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => SearchStateView(
        icon: Icons.error_outline_rounded,
        title: 'search.error_title'.tr(),
        subtitle: 'search.error_subtitle'.tr(),
      ),
      data: (jobs) {
        if (jobs.isEmpty) {
          return SearchStateView(
            image: Assets.assetsIconsNoResults,
            title: 'search.no_results_title'.tr(),
            subtitle: 'search.no_results_subtitle'.tr(),
          );
        }

        return SearchResultsList(
          jobs: jobs,
          isArabic: isArabic,
          onJobTap: (job) {
            context.push('${RouterPath.jobsScreen}/${job.id}');
          },
        );
      },
    );
  }
}
