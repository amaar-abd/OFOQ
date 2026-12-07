
class JobFilters {
  final String? searchQuery;
  final String? city;
  final String? workplaceType;
  final String? employmentType;
  final String? experienceLevel;
  final String? categoryId;

  final double? minSalary;
  final double? maxSalary;

  final int page;
  final int pageSize;

  final bool newestFirst;

  const JobFilters({
    this.searchQuery,
    this.city,
    this.workplaceType,
    this.employmentType,
    this.experienceLevel,
    this.categoryId,
    this.minSalary,
    this.maxSalary,
    this.page = 0,
    this.pageSize = 20,
    this.newestFirst = true,
  });
}
