class UserProfile {
  final String id;
  final String? fullName;
  final String? headline;
  final String? summary;
  final String? phone;
  final String? whatsapp;
  final String? country;
  final String? city;
  final String? avatarPath;
  final String? linkedinUrl;
  final String? portfolioUrl;
  final String? cvPath;

  const UserProfile({
    required this.id,
    this.fullName,
    this.headline,
    this.summary,
    this.phone,
    this.whatsapp,
    this.country,
    this.city,
    this.avatarPath,
    this.linkedinUrl,
    this.portfolioUrl,
    this.cvPath,
  });
}
