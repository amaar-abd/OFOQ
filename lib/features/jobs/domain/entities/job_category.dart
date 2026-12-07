class JobCategory {
  final String id;
  final String name;
  final String? slug;

  const JobCategory({
    required this.id,
    required this.name,
    this.slug,
  });
}