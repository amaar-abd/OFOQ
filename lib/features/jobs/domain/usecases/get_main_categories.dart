import 'package:ofoq/features/jobs/domain/entities/job_category.dart';
import 'package:ofoq/features/jobs/domain/repositories/jobs_repository.dart';

class GetMainCategories {
  final JobsRepository repository;

  const GetMainCategories(this.repository);

  Future<List<JobCategory>> call() {
    return repository.getMainCategories();
  }
}