import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/theme/app_colors.dart';

class ApplicationProgress extends StatelessWidget {
  final String status;
  final DateTime appliedAt;

  const ApplicationProgress({
    super.key,
    required this.status,
    required this.appliedAt,
  });

  static const _steps = [
    'applied',
    'under_review',
    'interview',
    'final_decision',
  ];

  int get _currentStep {
    switch (status) {
      case 'applied':
        return 0;
      case 'under_review':
      case 'shortlisted':
        return 1;
      case 'interview':
        return 2;
      case 'offer':
      case 'hired':
        return 3;
      case 'rejected':
      case 'withdrawn':
        return status == 'rejected' || status == 'withdrawn' ? 2 : 0;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final isRejected = status == 'rejected' || status == 'withdrawn';

    return Container(
      padding: EdgeInsets.all(AppDimensions.spaceM),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'application_details.progress_title'.tr(),
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: AppDimensions.spaceL),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(_steps.length, (index) {
              final isCompleted = index < _currentStep;
              final isCurrent = index == _currentStep;
              final isTerminal = isRejected && isCurrent;

              final stepColor = isTerminal
                  ? AppColors.statusRejected
                  : isCompleted || isCurrent
                  ? colors.primary
                  : colors.outlineVariant;

              return Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        if (index > 0)
                          Expanded(
                            child: Container(
                              height: AppDimensions.borderWidthThin,
                              color: isCompleted || isCurrent
                                  ? colors.primary
                                  : colors.outlineVariant,
                            ),
                          ),
                        Container(
                          width: AppDimensions.iconLarge,
                          height: AppDimensions.iconLarge,
                          decoration: BoxDecoration(
                            color: isCompleted || isCurrent
                                ? stepColor
                                : colors.surface,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: stepColor,
                              width: AppDimensions.borderWidthThin,
                            ),
                          ),
                          child: Icon(
                            isTerminal
                                ? Icons.close_rounded
                                : isCompleted
                                ? Icons.check_rounded
                                : _stepIcon(index),
                            color: isCompleted || isCurrent
                                ? colors.onPrimary
                                : stepColor,
                            size: AppDimensions.iconSmall,
                          ),
                        ),
                        if (index < _steps.length - 1)
                          Expanded(
                            child: Container(
                              height: AppDimensions.borderWidthThin,
                              color: isCompleted
                                  ? colors.primary
                                  : colors.outlineVariant,
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: AppDimensions.spaceS),
                    Text(
                      'application_details.progress_${_steps[index]}'.tr(),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: isCurrent ? stepColor : colors.onSurfaceVariant,
                        fontWeight: isCurrent
                            ? FontWeight.w800
                            : FontWeight.w500,
                      ),
                    ),
                    if (index == 0) ...[
                      SizedBox(height: AppDimensions.spaceXS),
                      Text(
                        DateFormat(
                          'd MMMM yyyy',
                          context.locale.languageCode,
                        ).format(appliedAt.toLocal()),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),
          ),
          if (isRejected) ...[
            SizedBox(height: AppDimensions.spaceM),
            Text(
              'application_details.progress_terminal'.tr(
                namedArgs: {'status': 'applications.$status'.tr()},
              ),
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.statusRejected,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  IconData _stepIcon(int index) {
    switch (index) {
      case 0:
        return Icons.check_rounded;
      case 1:
        return Icons.manage_search_rounded;
      case 2:
        return Icons.groups_outlined;
      default:
        return Icons.emoji_events_outlined;
    }
  }
}
