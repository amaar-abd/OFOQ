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

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is JobFilters &&
            other.searchQuery == searchQuery &&
            other.city == city &&
            other.workplaceType == workplaceType &&
            other.employmentType == employmentType &&
            other.experienceLevel == experienceLevel &&
            other.categoryId == categoryId &&
            other.minSalary == minSalary &&
            other.maxSalary == maxSalary &&
            other.page == page &&
            other.pageSize == pageSize &&
            other.newestFirst == newestFirst;
  }

  @override
  int get hashCode => Object.hash(
    searchQuery,
    city,
    workplaceType,
    employmentType,
    experienceLevel,
    categoryId,
    minSalary,
    maxSalary,
    page,
    pageSize,
    newestFirst,
  );
}
