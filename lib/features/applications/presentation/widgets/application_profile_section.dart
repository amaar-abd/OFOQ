import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/providers/supabase_provider.dart';
import 'package:ofoq/features/account/domain/entities/user_profile.dart';

class ApplicationProfileSection extends ConsumerWidget {
  final UserProfile profile;

  const ApplicationProfileSection({super.key, required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final path = profile.avatarPath;
    final avatarUrl = path == null || path.isEmpty
        ? null
        : Uri.tryParse(path)?.hasScheme == true
        ? path
        : ref
              .read(supabaseClientProvider)
              .storage
              .from('avatars')
              .getPublicUrl(path);

    final location = [
      profile.city,
      profile.country,
    ].whereType<String>().where((e) => e.trim().isNotEmpty).join(', ');

    final phone = profile.phone?.trim().isNotEmpty == true
        ? profile.phone!
        : profile.whatsapp;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaceL),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: AppDimensions.iconSmall * 1.5,
                backgroundColor: colors.surfaceContainerHighest,
                backgroundImage: avatarUrl == null
                    ? null
                    : NetworkImage(avatarUrl),
                child: avatarUrl == null
                    ? Icon(
                        Icons.person_rounded,
                        size: AppDimensions.iconSmall * 2.5,
                        color: colors.onSurfaceVariant,
                      )
                    : null,
              ),
              SizedBox(width: AppDimensions.spaceM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.fullName ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (profile.headline?.isNotEmpty == true) ...[
                      SizedBox(height: AppDimensions.spaceXS),
                      Text(
                        profile.headline!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: AppDimensions.spaceM),

          Divider(height: 1, color: Colors.grey.withAlpha(50)),

          SizedBox(height: AppDimensions.spaceM),

          if (phone?.trim().isNotEmpty == true)
            _InfoRow(
              icon: const Icon(Icons.phone_outlined),
              label: 'personal_information.contact_number'.tr(),
              value: phone!,
            ),

          if (location.isNotEmpty)
            _InfoRow(
              icon: const Icon(Icons.public_rounded),
              label: 'apply.location'.tr(),
              value: location,
            ),

          if (profile.linkedinUrl?.isNotEmpty == true)
            _InfoRow(
              icon: const FaIcon(FontAwesomeIcons.linkedinIn, size: 16),
              label: 'personal_information.linkedin'.tr(),
              value: profile.linkedinUrl!,
            ),

          if (profile.portfolioUrl?.isNotEmpty == true)
            _InfoRow(
              icon: const Icon(Icons.language_rounded),
              label: 'personal_information.portfolio'.tr(),
              value: profile.portfolioUrl!,
            ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final Widget icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.spaceM),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(
                width: AppDimensions.iconSmall,
                child: IconTheme(
                  data: IconThemeData(
                    size: AppDimensions.iconSmall,
                    color: colors.primary,
                  ),
                  child: icon,
                ),
              ),
              SizedBox(width: AppDimensions.spaceS),
              Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),

          Flexible(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
