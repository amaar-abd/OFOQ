import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/features/jobs/domain/entities/job.dart';
import 'package:ofoq/features/jobs/presentation/utils/job_display_formatter.dart';

class JobHeader extends StatelessWidget {
  final Job job;
  final String languageCode;
  final bool isArabic;

  const JobHeader({
    super.key,
    required this.job,
    required this.languageCode,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final hasLogo =
        job.companyLogoPath != null && job.companyLogoPath!.isNotEmpty;

    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusDecorative),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            colors.primary,
            Color.lerp(colors.primary, Colors.black, 0.22)!,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.28),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            top: AppDimensions.jobHeaderLargeTopOffset,
            end: AppDimensions.jobHeaderLargeEndOffset,
            child: Container(
              width: AppDimensions.jobHeaderLargeDecorationSize,
              height: AppDimensions.jobHeaderLargeDecorationSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.05),
                    Colors.white.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
          PositionedDirectional(
            bottom: AppDimensions.jobHeaderMediumBottomOffset,
            start: AppDimensions.jobHeaderMediumStartOffset,
            child: _DecorCircle(
              size: AppDimensions.jobHeaderMediumDecorationSize,
              alpha: 0.05,
              color: colors.onPrimary,
            ),
          ),
          PositionedDirectional(
            top: AppDimensions.jobHeaderSmallInset,
            end: AppDimensions.jobHeaderSmallInset,
            child: _DecorCircle(
              size: AppDimensions.jobHeaderSmallDecorationSize,
              alpha: 0.05,
              color: colors.secondary,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(AppDimensions.headerCardPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: AppDimensions.largeCompanyLogoSize,
                      height: AppDimensions.largeCompanyLogoSize,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusCard,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.18),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: hasLogo
                          ? Image.network(
                              job.companyLogoPath!,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => Icon(
                                Icons.business_rounded,
                                size: AppDimensions.iconExtraLarge,
                                color: colors.primary,
                              ),
                            )
                          : Icon(
                              Icons.business_rounded,
                              size: AppDimensions.iconExtraLarge,
                              color: colors.primary,
                            ),
                    ),
                    SizedBox(width: AppDimensions.horizontalGapCard),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job.companyName ??
                                'jobs_screen.company_unknown'.tr(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: colors.onPrimary,
                            ),
                          ),
                          if (job.categoryName != null &&
                              job.categoryName!.isNotEmpty) ...[
                            SizedBox(height: AppDimensions.spaceXS),
                            Text(
                              JobDisplayFormatter.categoryName(
                                job.categoryName!,
                                isArabic,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onPrimary.withValues(alpha: 0.75),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppDimensions.spaceCardInner),
                Row(
                  children: [
                    Container(
                      width: AppDimensions.jobHeaderAccentWidth,
                      height: AppDimensions.jobHeaderAccentHeight,
                      decoration: BoxDecoration(
                        color: colors.secondary.withAlpha(100),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusS,
                        ),
                      ),
                    ),
                    SizedBox(width: AppDimensions.horizontalGapSmall),
                    Expanded(
                      child: Container(
                        height: 1,
                        color: colors.onPrimary.withValues(alpha: 0.16),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppDimensions.spaceCardInner),
                Text(
                  job.titleFor(languageCode),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    height: 1.4,
                    color: colors.onPrimary,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceCardLarge),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeaderChip(
                      icon: Icons.location_on_outlined,
                      text: JobDisplayFormatter.location(job),
                    ),

                    if (job.publishedAt != null ||
                        job.applicationDeadline != null) ...[
                      SizedBox(height: AppDimensions.spaceCompact),

                      Row(
                        children: [
                          if (job.publishedAt != null)
                            Expanded(
                              child: _HeaderDateChip(
                                icon: Icons.calendar_today_outlined,
                                label: 'job_details.published'.tr(),
                                date: JobDisplayFormatter.date(
                                  job.publishedAt!,
                                ),
                              ),
                            ),

                          if (job.publishedAt != null &&
                              job.applicationDeadline != null)
                            SizedBox(width: AppDimensions.horizontalGapSmall),

                          if (job.applicationDeadline != null)
                            Expanded(
                              child: _HeaderDateChip(
                                icon: Icons.event_busy_outlined,
                                label: 'job_details.deadline'.tr(),
                                date: JobDisplayFormatter.date(
                                  job.applicationDeadline!,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DecorCircle extends StatelessWidget {
  final double size;
  final double alpha;
  final Color color;

  const _DecorCircle({
    required this.size,
    required this.alpha,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: alpha),
      ),
    );
  }
}

class _HeaderChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _HeaderChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onPrimary = theme.colorScheme.onPrimary;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.horizontalGapMedium,
        vertical: AppDimensions.spaceS,
      ),
      decoration: BoxDecoration(
        color: onPrimary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
        border: Border.all(color: onPrimary.withValues(alpha: 0.20)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: AppDimensions.iconSmallMedium, color: onPrimary),
          SizedBox(width: AppDimensions.spaceTight),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderDateChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String date;

  const _HeaderDateChip({
    required this.icon,
    required this.label,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onPrimary = theme.colorScheme.onPrimary;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.horizontalGapCompact,
        vertical: AppDimensions.spaceNarrow,
      ),
      decoration: BoxDecoration(
        color: onPrimary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(color: onPrimary.withValues(alpha: 0.17)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: AppDimensions.iconTiny,
                color: onPrimary.withValues(alpha: 0.8),
              ),
              SizedBox(width: AppDimensions.spaceMicro),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: onPrimary.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w600,
                    fontSize: AppDimensions.textCaption,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spaceMicro),
          Text(
            '     $date',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: onPrimary,
              fontWeight: FontWeight.w800,
              fontSize: AppDimensions.textCaptionMedium,
            ),
          ),
        ],
      ),
    );
  }
}
