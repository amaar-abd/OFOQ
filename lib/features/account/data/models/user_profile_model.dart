import 'package:ofoq/features/account/domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.id,
    super.fullName,
    super.headline,
    super.summary,
    super.phone,
    super.whatsapp,
    super.country,
    super.city,
    super.avatarPath,
    super.linkedinUrl,
    super.portfolioUrl,
    super.cvPath,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'] as String,
      fullName: json['full_name'] as String?,
      headline: json['headline'] as String?,
      summary: json['summary'] as String?,
      phone: json['phone'] as String?,
      whatsapp: json['whatsapp'] as String?,
      country: json['country'] as String?,
      city: json['city'] as String?,
      avatarPath: json['avatar_path'] as String?,
      linkedinUrl: json['linkedin_url'] as String?,
      portfolioUrl: json['portfolio_url'] as String?,
      cvPath: json['cv_path'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'headline': headline,
      'summary': summary,
      'phone': phone,
      'whatsapp': whatsapp,
      'country': country,
      'city': city,
      'avatar_path': avatarPath,
      'linkedin_url': linkedinUrl,
      'portfolio_url': portfolioUrl,
      'cv_path': cvPath,
    };
  }
}
