import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class JobDetailsNotFoundView extends StatelessWidget {
  const JobDetailsNotFoundView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'job_details.not_found'.tr(),
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}
