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
    final location = JobDisplayFormatter.location(job, isArabic);
    final salary = JobDisplayFormatter.salary(job, isArabic);

    final skillsText = job.skills.isEmpty
        ? ''
        : '\n${isArabic ? 'المهارات' : 'Skills'}: ${job.skills.join(', ')}';

    final text = isArabic
        ? '''
فرصة وظيفية جديدة عبر منصة أُفُق | OFOQ

${job.titleFor(languageCode)}

الشركة: ${job.companyName ?? 'غير محددة'}
التصنيف: ${job.categoryName ?? 'غير محدد'}
الموقع: $location
الراتب: $salary
نوع الدوام: ${job.employmentType}
نمط العمل: ${job.workplaceType}
الخبرة: ${job.experienceLevel}
$skillsText

اكتشف فرصتك المهنية مع أُفُق.
'''
        : '''
New job opportunity via OFOQ

${job.titleFor(languageCode)}

Company: ${job.companyName ?? 'Not specified'}
Category: ${job.categoryName ?? 'Not specified'}
Location: $location
Salary: $salary
Employment: ${job.employmentType}
Workplace: ${job.workplaceType}
Experience: ${job.experienceLevel}
$skillsText

Discover your next career opportunity with OFOQ.
''';

    final box = context.findRenderObject() as RenderBox?;

    try {
      await SharePlus.instance.share(
        ShareParams(
          title: job.titleFor(languageCode),
          subject: isArabic
              ? 'فرصة وظيفية عبر أُفُق'
              : 'Job opportunity via OFOQ',
          text: text.trim(),
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } catch (_) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isArabic
                ? 'تعذرت مشاركة الوظيفة، حاول مرة أخرى'
                : 'Unable to share this job. Please try again.',
          ),
        ),
      );
    }
  }
}
