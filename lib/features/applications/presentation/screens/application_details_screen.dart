import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/widgets/app_snack_bar.dart';
import 'package:ofoq/features/applications/domain/entities/job_application.dart';
import 'package:ofoq/features/applications/presentation/providers/applications_notifier.dart';
import 'package:ofoq/features/applications/presentation/providers/applications_providers.dart';
import 'package:ofoq/features/applications/presentation/widgets/application_cv_card.dart';
import 'package:ofoq/features/applications/presentation/widgets/details/application_job_card.dart';
import 'package:ofoq/features/applications/presentation/widgets/details/application_result_banner.dart';
import 'package:ofoq/features/applications/presentation/widgets/details/application_progress.dart';
import 'package:ofoq/features/applications/presentation/widgets/details/application_timeline.dart';
import 'package:ofoq/features/applications/presentation/widgets/details/application_withdraw_button.dart';
import 'package:ofoq/features/applications/presentation/widgets/details/application_rejected_footer.dart';

class ApplicationDetailsScreen extends ConsumerWidget {
  final String applicationId;

  const ApplicationDetailsScreen({super.key, required this.applicationId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final applicationAsync = ref.watch(
      applicationDetailsProvider(applicationId),
    );

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'application_details.title'.tr(),
          style: theme.textTheme.titleLarge?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: true,
      ),
      body: applicationAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => _ErrorView(
          onRetry: () {
            ref.invalidate(applicationDetailsProvider(applicationId));
          },
        ),
        data: (application) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(applicationDetailsProvider(applicationId));
              ref.invalidate(applicationHistoryProvider(applicationId));

              await ref.read(applicationDetailsProvider(applicationId).future);
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                AppDimensions.pageHorizontal,
                AppDimensions.spaceM,
                AppDimensions.pageHorizontal,
                AppDimensions.pageBottom,
              ),
              children: [
                ApplicationJobCard(application: application),

                SizedBox(height: AppDimensions.spaceM),

                ApplicationResultBanner(application: application),

                SizedBox(height: AppDimensions.spaceL),

                ApplicationProgress(
                  status: application.status,
                  appliedAt: application.appliedAt,
                ),

                SizedBox(height: AppDimensions.spaceL),

                ApplicationTimeline(applicationId: application.id),

                if (application.cvPath?.trim().isNotEmpty == true) ...[
                  SizedBox(height: AppDimensions.spaceL),
                  ApplicationCvCard(cvPath: application.cvPath),
                ],

                if (application.coverLetter?.trim().isNotEmpty == true) ...[
                  SizedBox(height: AppDimensions.spaceL),
                  _CoverLetterCard(coverLetter: application.coverLetter!),
                ],

                if (application.canWithdraw) ...[
                  SizedBox(height: AppDimensions.spaceL),
                  ApplicationWithdrawButton(
                    onPressed: () =>
                        _confirmWithdrawal(context, ref, application),
                  ),
                ],

                if (application.status == 'rejected') ...[
                  SizedBox(height: AppDimensions.spaceL),
                  const ApplicationRejectedFooter(),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmWithdrawal(
    BuildContext context,
    WidgetRef ref,
    JobApplication application,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final colors = Theme.of(dialogContext).colorScheme;

        return AlertDialog(
          title: Text('application_details.withdraw_title'.tr()),
          content: Text('application_details.withdraw_confirmation'.tr()),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text('account.cancel'.tr()),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: colors.error),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text('application_details.withdraw_confirm'.tr()),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    try {
      await ref
          .read(applicationsNotifierProvider.notifier)
          .withdraw(applicationId: application.id, jobId: application.jobId);

      if (!context.mounted) return;

      AppSnackBar.show(
        context: context,
        message: 'application_details.withdraw_success'.tr(),
        type: SnackBarType.success,
      );

      ref.invalidate(applicationDetailsProvider(applicationId));
      ref.invalidate(applicationHistoryProvider(applicationId));
    } catch (_) {
      if (!context.mounted) return;

      AppSnackBar.show(
        context: context,
        message: 'application_details.withdraw_error'.tr(),
        type: SnackBarType.error,
      );
    }
  }
}

class _CoverLetterCard extends StatelessWidget {
  final String coverLetter;

  const _CoverLetterCard({required this.coverLetter});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaceL),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.description_outlined, color: colors.primary),
              SizedBox(width: AppDimensions.spaceS),
              Text(
                'application_details.cover_letter'.tr(),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spaceM),
          Text(
            coverLetter,
            style: theme.textTheme.bodyMedium?.copyWith(
              height: 1.7,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.all(AppDimensions.pageHorizontal),
      children: [
        SizedBox(height: AppDimensions.spaceXXL),
        Icon(
          Icons.error_outline_rounded,
          size: AppDimensions.iconLarge * 2,
          color: colors.error,
        ),
        SizedBox(height: AppDimensions.spaceM),
        Text(
          'errors.unknown'.tr(),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),
        SizedBox(height: AppDimensions.spaceL),
        Center(
          child: FilledButton(
            onPressed: onRetry,
            child: Text('applications.retry'.tr()),
          ),
        ),
      ],
    );
  }
}
