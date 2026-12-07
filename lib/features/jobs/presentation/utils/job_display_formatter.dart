import 'package:ofoq/features/jobs/domain/entities/job.dart';

class JobDisplayFormatter {
  static String salary(Job job, bool isArabic) {
    final min = job.salaryMin;
    final max = job.salaryMax;
    final currency = job.salaryCurrency ?? '';

    if (min == null && max == null) {
      return isArabic ? 'غير محدد' : 'Not specified';
    }

    if (min != null && max != null) {
      return '${_number(min)} - ${_number(max)} $currency'.trim();
    }

    if (min != null) {
      return '${isArabic ? 'ابتداءً من' : 'From'} ${_number(min)} $currency'
          .trim();
    }

    return '${isArabic ? 'حتى' : 'Up to'} ${_number(max!)} $currency'.trim();
  }

  static String employmentType(String value) => value;

  static String workplaceType(String value) => value;

  static String experienceLevel(String value) => value;

  static String vacancies(int value) => value.toString();

  static String date(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  static String location(Job job, bool isArabic) {
    final value = [
      job.city,
      job.country,
    ].where((item) => item != null && item.trim().isNotEmpty).join(', ');

    return value.isEmpty
        ? (isArabic ? 'الموقع غير محدد' : 'Location not specified')
        : value;
  }

  static String _number(double value) {
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toString();
  }
}
