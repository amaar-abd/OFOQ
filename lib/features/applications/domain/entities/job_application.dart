class JobApplication {
  final String id;
  final String jobId;
  final String applicantId;
  final String? cvPath;
  final String? coverLetter;
  final String status;
  final DateTime appliedAt;
  final DateTime updatedAt;

  final String? jobTitle;
  final String? companyName;
  final String? companyLogoPath;
  final String? country;
  final String? city;
  final String? employmentType;
  final String? workplaceType;

  const JobApplication({
    required this.id,
    required this.jobId,
    required this.applicantId,
    this.cvPath,
    this.coverLetter,
    required this.status,
    required this.appliedAt,
    required this.updatedAt,
    this.jobTitle,
    this.companyName,
    this.companyLogoPath,
    this.country,
    this.city,
    this.employmentType,
    this.workplaceType,
  });

  bool get isWithdrawn => status == 'withdrawn';

  bool get isCompleted => const {
        'hired',
        'rejected',
        'withdrawn',
      }.contains(status);

  bool get canWithdraw => const {
        'applied',
        'under_review',
        'shortlisted',
        'interview',
        'offer',
      }.contains(status);
}