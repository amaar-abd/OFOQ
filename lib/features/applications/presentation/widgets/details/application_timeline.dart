import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/theme/app_colors.dart';
import 'package:ofoq/features/applications/presentation/providers/applications_providers.dart';

class ApplicationTimeline extends ConsumerWidget {
  final String applicationId;

  const ApplicationTimeline({super.key, required this.applicationId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(applicationHistoryProvider(applicationId));

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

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
            'application_details.history'.tr(),
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: AppDimensions.spaceL),
          historyAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => Text(
              'application_details.history_error'.tr(),
              style: theme.textTheme.bodyMedium,
            ),
            data: (history) {
              if (history.isEmpty) {
                return Text(
                  'application_details.no_history'.tr(),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                );
              }

              return Column(
                children: List.generate(history.length, (index) {
                  final item = history[index];

                  final status = item['new_status']?.toString() ?? '';
                  final dateString = item['created_at']?.toString();
                  final date = dateString == null
                      ? null
                      : DateTime.tryParse(dateString);

                  final isLast = index == history.length - 1;
                  final isRejected =
                      status == 'rejected' || status == 'withdrawn';

                  final eventColor = isRejected
                      ? AppColors.statusRejected
                      : status == 'hired'
                      ? AppColors.statusHired
                      : colors.primary;

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: AppDimensions.iconLarge,
                        child: Column(
                          children: [
                            Container(
                              width: AppDimensions.iconMedium,
                              height: AppDimensions.iconMedium,
                              decoration: BoxDecoration(
                                color: eventColor.withValues(alpha: 0.12),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                isRejected
                                    ? Icons.close_rounded
                                    : Icons.check_rounded,
                                size: AppDimensions.iconSmall,
                                color: eventColor,
                              ),
                            ),
                            if (!isLast)
                              Container(
                                width: AppDimensions.borderWidthThin,
                                height: AppDimensions.spaceXXL,
                                color: colors.outlineVariant,
                              ),
                          ],
                        ),
                      ),
                      SizedBox(width: AppDimensions.spaceM),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            bottom: isLast ? 0 : AppDimensions.spaceL,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'applications.$status'.tr(),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: colors.onSurface,
                                ),
                              ),
                              if (date != null) ...[
                                SizedBox(height: AppDimensions.spaceXS),
                                Text(
                                  DateFormat(
                                    'd MMMM yyyy',
                                    context.locale.languageCode,
                                  ).format(date.toLocal()),
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              );
            },
          ),
        ],
      ),
    );
  }
}
