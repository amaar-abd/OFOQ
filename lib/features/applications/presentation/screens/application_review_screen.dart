import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/theme/app_colors.dart';
import 'package:ofoq/core/widgets/app_snack_bar.dart';
import 'package:ofoq/features/account/presentation/providers/profile_provider.dart';
import 'package:ofoq/features/applications/presentation/providers/applications_notifier.dart';
import 'package:ofoq/features/applications/presentation/providers/applications_providers.dart';
import 'package:ofoq/features/jobs/presentation/providers/jobs_providers.dart';

import '../widgets/application_profile_section.dart';
import '../widgets/application_cv_card.dart';

class ApplicationReviewScreen extends ConsumerStatefulWidget {
  final String jobId;

  const ApplicationReviewScreen({super.key, required this.jobId});

  @override
  ConsumerState<ApplicationReviewScreen> createState() =>
      _ApplicationReviewScreenState();
}

class _ApplicationReviewScreenState
    extends ConsumerState<ApplicationReviewScreen> {
  final _coverLetterController = TextEditingController();

  bool _isSubmitting = false;

  @override
  void dispose() {
    _coverLetterController.dispose();
    super.dispose();
  }

  Future<void> _submitApplication({
    required String applicantId,
    required String? cvPath,
    required bool requiresCv,
  }) async {
    if (_isSubmitting) return;

    if (requiresCv && (cvPath == null || cvPath.trim().isEmpty)) {
      AppSnackBar.show(
        context: context,
        message: 'apply.cv_required'.tr(),
        type: SnackBarType.warning,
      );
      return;
    }

    final alreadyApplied = await ref.read(
      hasAppliedProvider(widget.jobId).future,
    );

    if (!mounted) return;

    if (alreadyApplied) {
      AppSnackBar.show(
        context: context,
        message: 'apply.already_applied'.tr(),
        type: SnackBarType.warning,
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await ref
          .read(applicationsNotifierProvider.notifier)
          .apply(
            jobId: widget.jobId,
            applicantId: applicantId,
            cvPath: cvPath,
            coverLetter: _coverLetterController.text.trim().isEmpty
                ? null
                : _coverLetterController.text.trim(),
          );

      if (!mounted) return;

      context.go('/applications/success', extra: widget.jobId);
    } catch (_) {
      if (!mounted) return;

      AppSnackBar.show(
        context: context,
        message: 'apply.error'.tr(),
        type: SnackBarType.error,
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final jobAsync = ref.watch(jobDetailsProvider(widget.jobId));
    final profileAsync = ref.watch(profileNotifierProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'apply.title'.tr(),
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: jobAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(child: Text('errors.unknown'.tr())),
        data: (job) {
          if (job == null) {
            return Center(child: Text('errors.unknown'.tr()));
          }

          return profileAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(child: Text('errors.unknown'.tr())),
            data: (profile) {
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimensions.pageHorizontal,
                        vertical: AppDimensions.spaceL,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'apply.review_description'.tr(),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              height: 1.5,
                            ),
                          ),

                          SizedBox(height: AppDimensions.spaceL),

                          _JobSummaryCard(
                            jobTitle: job.titleFor(context.locale.languageCode),
                            companyName: job.companyName,
                            city: job.city,
                            country: job.country,
                            employmentType: job.employmentType,
                            workplaceType: job.workplaceType,
                          ),

                          SizedBox(height: AppDimensions.spaceL),

                          ApplicationProfileSection(profile: profile),

                          SizedBox(height: AppDimensions.spaceL),

                          ApplicationCvCard(cvPath: profile.cvPath),

                          SizedBox(height: AppDimensions.spaceXL),

                          Text(
                            'apply.cover_letter'.tr(),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          SizedBox(height: AppDimensions.spaceS),

                          TextFormField(
                            controller: _coverLetterController,
                            minLines: 4,
                            maxLines: 6,
                            maxLength: 1500,
                            textInputAction: TextInputAction.newline,
                            decoration: InputDecoration(
                              hintText: 'apply.cover_letter_hint'.tr(),

                              alignLabelWithHint: true,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal:
                                    AppDimensions.fieldHorizontalPadding,
                                vertical: AppDimensions.fieldVerticalPadding,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppDimensions.radiusM,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppDimensions.radiusM,
                                ),
                                borderSide: BorderSide(
                                  color: AppColors.accentDark,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: AppDimensions.spaceL),
                        ],
                      ),
                    ),
                  ),

                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        AppDimensions.pageHorizontal,
                        AppDimensions.spaceS,
                        AppDimensions.pageHorizontal,
                        AppDimensions.pageBottom,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        height: AppDimensions.buttonHeight,
                        child: FilledButton(
                          onPressed: _isSubmitting
                              ? null
                              : () => _submitApplication(
                                  applicantId: profile.id,
                                  cvPath: profile.cvPath,
                                  requiresCv: job.requiresCv,
                                ),
                          child: _isSubmitting
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: AppDimensions.iconSmall,
                                      height: AppDimensions.iconSmall,
                                      child: const CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    ),
                                    SizedBox(width: AppDimensions.spaceS),
                                    Text('apply.sending'.tr()),
                                  ],
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text('apply.submit'.tr()),
                                    SizedBox(width: AppDimensions.spaceS),
                                    Icon(
                                      Icons.arrow_forward_rounded,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                      size: AppDimensions.iconSmall,
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _JobSummaryCard extends StatelessWidget {
  final String jobTitle;
  final String? companyName;
  final String? city;
  final String? country;
  final String? employmentType;
  final String? workplaceType;

  const _JobSummaryCard({
    required this.jobTitle,
    required this.companyName,
    this.city,
    this.country,
    this.employmentType,
    this.workplaceType,
  });

  String _formatType(String? value) {
    if (value == null || value.isEmpty) return '';
    return value
        .replaceAll('_', ' ')
        .split(' ')
        .map(
          (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1)}',
        )
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final location = [
      city,
      country,
    ].whereType<String>().where((e) => e.trim().isNotEmpty).join(', ');

    final workType = [
      _formatType(employmentType),
      _formatType(workplaceType),
    ].where((e) => e.isNotEmpty).toSet().join(' • ');

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border(
          top: BorderSide(
            color: colors.secondary,
            width: AppDimensions.borderWidthThin,
          ),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(AppDimensions.spaceL),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: AppDimensions.iconSmall * 4,
                      height: AppDimensions.iconSmall * 4,
                      decoration: BoxDecoration(
                        color: colors.primary.withValues(alpha: 0.08),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.business_rounded,
                        color: colors.primary,
                        size: AppDimensions.iconSmall * 2,
                      ),
                    ),
                    SizedBox(width: AppDimensions.spaceM),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (companyName?.isNotEmpty == true)
                            Text(
                              companyName!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          SizedBox(height: AppDimensions.spaceXS),
                          Text(
                            jobTitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (location.isNotEmpty || workType.isNotEmpty) ...[
                  SizedBox(height: AppDimensions.spaceM),
                  Row(
                    children: [
                      if (location.isNotEmpty) ...[
                        Icon(
                          Icons.location_on_outlined,
                          size: AppDimensions.iconSmall,
                          color: colors.onSurfaceVariant,
                        ),
                        SizedBox(width: AppDimensions.spaceXS),
                        Flexible(
                          child: Text(
                            location,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                      if (location.isNotEmpty && workType.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.spaceS,
                          ),
                          child: Text(
                            '•',
                            style: TextStyle(color: colors.outline),
                          ),
                        ),
                      if (workType.isNotEmpty)
                        Expanded(
                          child: Text(
                            workType,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
