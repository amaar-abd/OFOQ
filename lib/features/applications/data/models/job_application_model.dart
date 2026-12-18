import '../../domain/entities/job_application.dart';

class JobApplicationModel extends JobApplication {
  const JobApplicationModel({
    required super.id,
    required super.jobId,
    required super.applicantId,
    super.cvPath,
    super.coverLetter,
    required super.status,
    required super.appliedAt,
    required super.updatedAt,
    super.jobTitle,
    super.companyName,
    super.companyLogoPath,
    super.country,
    super.city,
    super.employmentType,
    super.workplaceType,
  });

  factory JobApplicationModel.fromJson(Map<String, dynamic> json) {
    final job = json['jobs'] is Map
        ? Map<String, dynamic>.from(json['jobs'] as Map)
        : <String, dynamic>{};

    final company = job['companies'] is Map
        ? Map<String, dynamic>.from(job['companies'] as Map)
        : <String, dynamic>{};

    return JobApplicationModel(
      id: json['id'].toString(),
      jobId: json['job_id'].toString(),
      applicantId: json['applicant_id'].toString(),
      cvPath: json['cv_path'] as String?,
      coverLetter: json['cover_letter'] as String?,
      status: json['status'] as String,
      appliedAt: DateTime.parse(json['applied_at'].toString()),
      updatedAt: DateTime.parse(json['updated_at'].toString()),
      jobTitle: job['title_ar'] as String? ??
          job['title_en'] as String? ??
          job['title'] as String?,
      companyName: company['name'] as String?,
      companyLogoPath: company['logo_path'] as String?,
      country: job['country'] as String?,
      city: job['city'] as String?,
      employmentType: job['employment_type'] as String?,
      workplaceType: job['workplace_type'] as String?,
    );
  }
}