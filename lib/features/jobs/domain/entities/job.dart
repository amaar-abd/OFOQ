class Job {
  final String id;
  final String companyId;
  final String createdBy;
  final String categoryId;

  // النصوص الأساسية
  final String title;
  final String description;

  // الترجمات
  final String? titleAr;
  final String? titleEn;
  final String? descriptionAr;
  final String? descriptionEn;

  final String? responsibilities;
  final String? responsibilitiesAr;
  final String? responsibilitiesEn;

  final String? requirements;
  final String? requirementsAr;
  final String? requirementsEn;

  final String? educationRequirements;
  final String? educationRequirementsAr;
  final String? educationRequirementsEn;

  final String? country;
  final String? city;

  final String workplaceType;
  final String employmentType;
  final String experienceLevel;

  final double? salaryMin;
  final double? salaryMax;
  final String? salaryCurrency;

  final int vacanciesCount;
  final DateTime? applicationDeadline;
  final bool requiresCv;

  final String status;

  final String? reviewedBy;
  final DateTime? reviewedAt;
  final String? reviewFeedback;

  final DateTime? publishedAt;
  final DateTime? closedAt;

  final String? companyName;
  final String? companyLogoPath;
  final String? categoryName;

  final List<String> skills;

  final DateTime createdAt;
  final DateTime updatedAt;

  const Job({
    required this.id,
    required this.companyId,
    required this.createdBy,
    required this.categoryId,

    required this.title,
    required this.description,

    this.titleAr,
    this.titleEn,
    this.descriptionAr,
    this.descriptionEn,

    this.responsibilities,
    this.responsibilitiesAr,
    this.responsibilitiesEn,

    this.requirements,
    this.requirementsAr,
    this.requirementsEn,

    this.educationRequirements,
    this.educationRequirementsAr,
    this.educationRequirementsEn,

    this.country,
    this.city,

    required this.workplaceType,
    required this.employmentType,
    required this.experienceLevel,

    this.salaryMin,
    this.salaryMax,
    this.salaryCurrency,

    required this.vacanciesCount,
    this.applicationDeadline,
    required this.requiresCv,

    required this.status,

    this.reviewedBy,
    this.reviewedAt,
    this.reviewFeedback,

    this.publishedAt,
    this.closedAt,

    this.companyName,
    this.companyLogoPath,
    this.categoryName,

    this.skills = const [],

    required this.createdAt,
    required this.updatedAt,
  });

  // اختيار النص حسب لغة التطبيق
  String titleFor(String languageCode) {
    return _localizedText(
      languageCode,
      arabic: titleAr,
      english: titleEn,
      fallback: title,
    )!;
  }

  String descriptionFor(String languageCode) {
    return _localizedText(
      languageCode,
      arabic: descriptionAr,
      english: descriptionEn,
      fallback: description,
    )!;
  }

  String? responsibilitiesFor(String languageCode) {
    return _localizedText(
      languageCode,
      arabic: responsibilitiesAr,
      english: responsibilitiesEn,
      fallback: responsibilities,
    );
  }

  String? requirementsFor(String languageCode) {
    return _localizedText(
      languageCode,
      arabic: requirementsAr,
      english: requirementsEn,
      fallback: requirements,
    );
  }

  String? educationRequirementsFor(String languageCode) {
    return _localizedText(
      languageCode,
      arabic: educationRequirementsAr,
      english: educationRequirementsEn,
      fallback: educationRequirements,
    );
  }
}

String? _localizedText(
  String languageCode, {
  String? arabic,
  String? english,
  String? fallback,
}) {
  if (languageCode == 'ar') {
    return arabic ?? english ?? fallback;
  }

  return english ?? arabic ?? fallback;
}
