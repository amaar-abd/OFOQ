
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/account/domain/entities/user_profile.dart';

class ProfileCompletionCard extends StatelessWidget {
  final UserProfile profile;

  const ProfileCompletionCard({
    super.key,
    required this.profile,
  });

  static const int totalFields = 10;

  static int completedFields(UserProfile profile) {
    final fields = [
      profile.avatarPath,
      profile.fullName,
      profile.headline,
      profile.summary,
      profile.country,
      profile.city,
      profile.linkedinUrl,
      profile.portfolioUrl,
      profile.cvPath,
    ];

    final completed = fields.where((value) {
      return value != null && value.trim().isNotEmpty;
    }).length;

    final hasContact =
        (profile.phone?.trim().isNotEmpty ?? false) ||
        (profile.whatsapp?.trim().isNotEmpty ?? false);

    return completed + (hasContact ? 1 : 0);
  }

  static bool isComplete(UserProfile profile) {
    return completedFields(profile) == totalFields;
  }

  static double progress(UserProfile profile) {
    return completedFields(profile) / totalFields;
  }

  @override
  Widget build(BuildContext context) {
    final completed = completedFields(profile);

    if (completed == totalFields) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final percentage = (progress(profile) * 100).round();

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.spaceL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'profile_completion.title'.tr(),
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Text(
                  '$percentage%',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colors.secondary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppDimensions.spaceXS),
            Text(
              'profile_completion.description'.tr(
                namedArgs: {
                  'completed': '$completed',
                  'total': '$totalFields',
                },
              ),
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: AppDimensions.spaceM),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              child: LinearProgressIndicator(
                value: progress(profile),
                minHeight: AppDimensions.borderWidthThin * 3,
                backgroundColor: colors.secondary.withValues(alpha: 0.10),
                valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
