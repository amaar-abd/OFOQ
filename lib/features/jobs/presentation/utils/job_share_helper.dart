import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/presentation/utils/job_display_formatter.dart';

class JobShareHelper {
  static Future<void> share({
    required BuildContext context,
    required Job job,
    required bool isArabic,
  }) async {
    final languageCode = isArabic ? 'ar' : 'en';
    final location = JobDisplayFormatter.location(job);
    final salary = JobDisplayFormatter.salary(job);

    final text = [
      'share.intro'.tr(),
      '',
      job.titleFor(languageCode),
      '',
      'share.company'.tr(
        namedArgs: {'value': job.companyName ?? 'jobs_screen.unspecified'.tr()},
      ),
      'share.category'.tr(
        namedArgs: {
          'value': job.categoryName == null
              ? 'jobs_screen.unspecified'.tr()
              : JobDisplayFormatter.categoryName(job.categoryName!, isArabic),
        },
      ),
      'share.location'.tr(namedArgs: {'value': location}),
      'share.salary'.tr(namedArgs: {'value': salary}),
      'share.employment'.tr(
        namedArgs: {
          'value': JobDisplayFormatter.employmentType(job.employmentType),
        },
      ),
      'share.workplace'.tr(
        namedArgs: {
          'value': JobDisplayFormatter.workplaceType(job.workplaceType),
        },
      ),
      'share.experience'.tr(
        namedArgs: {
          'value': JobDisplayFormatter.experienceLevel(job.experienceLevel),
        },
      ),
      if (job.skills.isNotEmpty)
        'share.skills'.tr(namedArgs: {'value': job.skills.join(', ')}),
      '',
      'share.closing'.tr(),
    ].join('\n');

    final box = context.findRenderObject() as RenderBox?;

    try {
      await SharePlus.instance.share(
        ShareParams(
          title: job.titleFor(languageCode),
          subject: 'share.subject'.tr(),
          text: text.trim(),
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } catch (_) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('share.error'.tr())));
    }
  }
}
