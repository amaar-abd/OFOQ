import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/theme/app_colors.dart';
import 'package:ofoq/features/applications/domain/entities/job_application.dart';

class ApplicationResultBanner extends StatelessWidget {
  final JobApplication application;

  const ApplicationResultBanner({super.key, required this.application});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status = application.status;

    const successColor = Color(0xFF16834A);
    const successBackground = Color(0xFFE8F7EF);
    const successBorder = Color(0xFFB8E8CC);

    final isRejected = status == 'rejected';
    final isWithdrawn = status == 'withdrawn';
    final isSuccess = !isRejected && !isWithdrawn && status != 'under_review';

    final color = isRejected || isWithdrawn
        ? AppColors.statusRejected
        : status == 'under_review'
        ? AppColors.statusReview
        : successColor;

    final backgroundColor = isSuccess
        ? successBackground
        : color.withValues(alpha: 0.09);

    final borderColor = isSuccess
        ? successBorder
        : color.withValues(alpha: 0.16);

    final icon = isRejected || isWithdrawn
        ? Icons.close_rounded
        : status == 'hired'
        ? Icons.celebration_outlined
        : Icons.check_rounded;

    final date = DateFormat.yMMMd(context.locale.languageCode)
        .format(application.updatedAt.toLocal());

    return Container(
      padding: EdgeInsets.all(AppDimensions.spaceM),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.iconLarge * 1.8,
            height: AppDimensions.iconLarge * 1.8,
            decoration: BoxDecoration(
              color: isSuccess ? successColor : color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isSuccess ? Colors.white : color,
              size: AppDimensions.iconLarge,
            ),
          ),
          SizedBox(width: AppDimensions.spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'applications.$status'.tr(),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXS),
                Text(
                  'application_details.updated_at'.tr(
                    namedArgs: {'date': date},
                  ),
                  style: theme.textTheme.bodySmall?.copyWith(color: color),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
