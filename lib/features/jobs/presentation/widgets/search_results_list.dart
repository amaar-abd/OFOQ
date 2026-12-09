
import 'package:flutter/material.dart';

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
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      itemCount: jobs.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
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
