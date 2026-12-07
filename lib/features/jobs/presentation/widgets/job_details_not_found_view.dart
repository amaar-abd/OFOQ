import 'package:flutter/material.dart';

class JobDetailsNotFoundView extends StatelessWidget {
  final bool isArabic;

  const JobDetailsNotFoundView({super.key, required this.isArabic});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        isArabic ? 'الوظيفة غير موجودة' : 'Job not found',
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}
