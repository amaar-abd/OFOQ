import 'package:easy_localization/easy_localization.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';

class JobDisplayFormatter {
  static String salary(
    Job job, {
    String unspecifiedKey = 'jobs_screen.salary_unspecified',
  }) {
    final min = job.salaryMin;
    final max = job.salaryMax;
    final currency = job.salaryCurrency ?? '';

    if (min == null && max == null) {
      return unspecifiedKey.tr();
    }

    if (min != null && max != null) {
      return '${_number(min)} - ${_number(max)} $currency'.trim();
    }

    if (min != null) {
      return 'jobs_screen.salary_from'
          .tr(namedArgs: {'amount': _number(min), 'currency': currency})
          .trim();
    }

    return 'jobs_screen.salary_up_to'
        .tr(namedArgs: {'amount': _number(max!), 'currency': currency})
        .trim();
  }

  static String employmentType(String value) =>
      _translatedValue('jobs_screen.employment_types', value);

  static String workplaceType(String value) =>
      _translatedValue('jobs_screen.workplace_types', value);

  static String experienceLevel(String value) =>
      _translatedValue('jobs_screen.experience_levels', value);

  static String categoryName(String name, bool isArabic) {
    if (!isArabic) return name;

    const categoryKeys = {
      'Technology & IT': 'technology_it',
      'Design & Creative': 'design_creative',
      'Engineering': 'engineering',
      'Finance & Accounting': 'finance_accounting',
      'Education': 'education',
      'Healthcare': 'healthcare',
      'Human Resources': 'human_resources',
      'Marketing': 'marketing',
      'Operations & Administration': 'operations_administration',
      'Quality Assurance': 'quality_assurance',
      'Sales': 'sales',
      'DevOps': 'devops',
      'Full Stack Development': 'full_stack_development',
    };

    final key = categoryKeys[name];
    return key == null ? name : 'categories.$key'.tr();
  }

  static String vacancies(int value) => value.toString();

  static String date(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  static String location(Job job) {
    final value = [
      job.city,
      job.country,
    ].where((item) => item != null && item.trim().isNotEmpty).join(', ');

    return value.isEmpty ? 'job_details.location_unspecified'.tr() : value;
  }

  static String publishedDate(DateTime? publishedAt) {
    if (publishedAt == null) return '';

    final difference = DateTime.now().difference(publishedAt);
    if (difference.inDays == 0) return 'jobs_screen.published.today'.tr();
    if (difference.inDays == 1) return 'jobs_screen.published.yesterday'.tr();
    if (difference.inDays < 7) {
      return 'jobs_screen.published.days_ago'.tr(
        namedArgs: {'days': difference.inDays.toString()},
      );
    }

    return 'jobs_screen.published.weeks_ago'.tr(
      namedArgs: {'weeks': (difference.inDays ~/ 7).toString()},
    );
  }

  static String _translatedValue(String section, String value) {
    final key = '$section.$value';
    final translation = key.tr();
    return translation == key ? value : translation;
  }

  static String _number(double value) {
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toString();
  }
}
