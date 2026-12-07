import 'package:ofoq/features/jobs/domain/entities/job.dart';

class JobModel extends Job {
  const JobModel({
    required super.id,
    required super.companyId,
    required super.createdBy,
    required super.categoryId,

    required super.title,
    required super.description,

    super.titleAr,
    super.titleEn,
    super.descriptionAr,
    super.descriptionEn,

    super.responsibilities,
    super.responsibilitiesAr,
    super.responsibilitiesEn,

    super.requirements,
    super.requirementsAr,
    super.requirementsEn,

    super.educationRequirements,
    super.educationRequirementsAr,
    super.educationRequirementsEn,

    super.country,
    super.city,

    required super.workplaceType,
    required super.employmentType,
    required super.experienceLevel,

    super.salaryMin,
    super.salaryMax,
    super.salaryCurrency,

    required super.vacanciesCount,
    super.applicationDeadline,
    required super.requiresCv,

    required super.status,

    super.reviewedBy,
    super.reviewedAt,
    super.reviewFeedback,

    super.publishedAt,
    super.closedAt,

    super.companyName,
    super.companyLogoPath,
    super.categoryName,

    super.skills = const [],

    required super.createdAt,
    required super.updatedAt,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    final company = _asMap(json['companies']);
    final category = _asMap(json['job_categories']);

    final jobSkills = json['job_skills'] as List? ?? [];

    final skills = jobSkills
        .map((item) {
          final skill = _asMap(item['skills']);
          return skill?['name'] as String?;
        })
        .whereType<String>()
        .toList();

    return JobModel(
      id: json['id'] as String,
      companyId: json['company_id'] as String,
      createdBy: json['created_by'] as String,
      categoryId: json['category_id'] as String,

      title: (json['title_en'] ?? json['title_ar'] ?? json['title']) as String,

      description:
          (json['description_en'] ??
                  json['description_ar'] ??
                  json['description'])
              as String,

      titleAr: json['title_ar'] as String?,
      titleEn: json['title_en'] as String?,

      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,

      responsibilities: json['responsibilities'] as String?,
      responsibilitiesAr: json['responsibilities_ar'] as String?,
      responsibilitiesEn: json['responsibilities_en'] as String?,

      requirements: json['requirements'] as String?,
      requirementsAr: json['requirements_ar'] as String?,
      requirementsEn: json['requirements_en'] as String?,

      educationRequirements: json['education_requirements'] as String?,
      educationRequirementsAr: json['education_requirements_ar'] as String?,
      educationRequirementsEn: json['education_requirements_en'] as String?,

      country: json['country'] as String?,
      city: json['city'] as String?,

      workplaceType: json['workplace_type'] as String,
      employmentType: json['employment_type'] as String,
      experienceLevel: json['experience_level'] as String,

      salaryMin: (json['salary_min'] as num?)?.toDouble(),
      salaryMax: (json['salary_max'] as num?)?.toDouble(),
      salaryCurrency: json['salary_currency'] as String?,

      vacanciesCount: (json['vacancies_count'] as num).toInt(),
      applicationDeadline: _dateTimeOrNull(json['application_deadline']),
      requiresCv: json['requires_cv'] as bool,

      status: json['status'] as String,

      reviewedBy: json['reviewed_by'] as String?,
      reviewedAt: _dateTimeOrNull(json['reviewed_at']),
      reviewFeedback: json['review_feedback'] as String?,

      publishedAt: _dateTimeOrNull(json['published_at']),
      closedAt: _dateTimeOrNull(json['closed_at']),

      companyName: company?['name'] as String?,
      companyLogoPath: company?['logo_path'] as String?,
      categoryName: category?['name'] as String?,

      skills: skills,

      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }
}

Map<String, dynamic>? _asMap(dynamic value) {
  if (value == null) return null;

  return Map<String, dynamic>.from(value as Map);
}

DateTime? _dateTimeOrNull(dynamic value) {
  if (value == null) return null;

  return DateTime.parse(value as String);
}
