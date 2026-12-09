
import 'package:flutter/material.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/presentation/widgets/search_job_tile.dart';

class SearchResultsList extends StatelessWidget {
  final List<Job> jobs;
  final bool isArabic;
  final ValueChanged<Job> onJobTap;

  const SearchResultsList({
    super.key,
    required this.jobs,
    required this.isArabic,
    required this.onJobTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.contentHorizontal,
        AppDimensions.spaceXS,
        AppDimensions.contentHorizontal,
        AppDimensions.spaceXL,
      ),
      itemCount: jobs.length,
      separatorBuilder: (_, _) => SizedBox(height: AppDimensions.spaceM),
      itemBuilder: (context, index) {
        final job = jobs[index];

        return SearchJobTile(
          job: job,
          isArabic: isArabic,
          onTap: () => onJobTap(job),
        );
      },
    );
  }
}
