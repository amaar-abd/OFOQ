import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/account/domain/entities/user_profile.dart';

class ProfileCompletionCard extends StatelessWidget {
  final UserProfile profile;

  const ProfileCompletionCard({super.key, required this.profile});

  int get _completedFields {
    final fields = [
      profile.avatarPath,
      profile.fullName,
      profile.headline,
      profile.summary,
      profile.phone ?? profile.whatsapp,
      profile.country,
      profile.city,
      profile.linkedinUrl,
      profile.portfolioUrl,
      profile.cvPath,
    ];

    return fields.where((value) {
      return value != null && value.trim().isNotEmpty;
    }).length;
  }

  static const int _totalFields = 10;

  double get _progress => _completedFields / _totalFields;

  @override
  Widget build(BuildContext context) {
    if (_completedFields == _totalFields) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final percentage = (_progress * 100).round();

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
                  'completed': '$_completedFields',
                  'total': '$_totalFields',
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
                value: _progress,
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
