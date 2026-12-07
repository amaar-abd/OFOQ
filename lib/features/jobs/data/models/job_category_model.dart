import 'package:ofoq/features/jobs/domain/entities/job_category.dart';

class JobCategoryModel extends JobCategory {
  const JobCategoryModel({
    required super.id,
    required super.name,
    super.slug,
  });

  factory JobCategoryModel.fromJson(Map<String, dynamic> json) {
    return JobCategoryModel(
      id: json['id'].toString(),
      name: json['name'] as String,
      slug: json['slug'] as String?,
    );
  }
}