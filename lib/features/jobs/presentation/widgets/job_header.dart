import 'package:flutter/material.dart';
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
        borderRadius: BorderRadius.circular(28),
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
            top: -90,
            end: -70,
            child: Container(
              width: 280,
              height: 280,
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
            bottom: -60,
            start: -40,
            child: _DecorCircle(
              size: 150,
              alpha: 0.05,
              color: colors.onPrimary,
            ),
          ),
          PositionedDirectional(
            top: 18,
            end: 18,
            child: _DecorCircle(size: 55, alpha: 0.05, color: colors.secondary),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 62,
                      height: 62,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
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
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Icon(
                                Icons.business_rounded,
                                size: 30,
                                color: colors.primary,
                              ),
                            )
                          : Icon(
                              Icons.business_rounded,
                              size: 30,
                              color: colors.primary,
                            ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job.companyName ??
                                (isArabic
                                    ? 'شركة غير محددة'
                                    : 'Unknown company'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: colors.onPrimary,
                            ),
                          ),
                          if (job.categoryName != null &&
                              job.categoryName!.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              job.categoryName!,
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
                const SizedBox(height: 15),
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 3,
                      decoration: BoxDecoration(
                        color: colors.secondary.withAlpha(100),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        height: 1,
                        color: colors.onPrimary.withValues(alpha: 0.16),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Text(
                  job.titleFor(languageCode),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    height: 1.4,
                    color: colors.onPrimary,
                  ),
                ),
                const SizedBox(height: 18),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeaderChip(
                      icon: Icons.location_on_outlined,
                      text: JobDisplayFormatter.location(job, isArabic),
                    ),

                    if (job.publishedAt != null ||
                        job.applicationDeadline != null) ...[
                      const SizedBox(height: 10),

                      Row(
                        children: [
                          if (job.publishedAt != null)
                            Expanded(
                              child: _HeaderDateChip(
                                icon: Icons.calendar_today_outlined,
                                label: isArabic ? 'تاريخ النشر' : 'Published',
                                date: JobDisplayFormatter.date(
                                  job.publishedAt!,
                                ),
                              ),
                            ),

                          if (job.publishedAt != null &&
                              job.applicationDeadline != null)
                            const SizedBox(width: 8),

                          if (job.applicationDeadline != null)
                            Expanded(
                              child: _HeaderDateChip(
                                icon: Icons.event_busy_outlined,
                                label: isArabic
                                    ? 'آخر موعد للتقديم'
                                    : 'Deadline',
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: onPrimary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: onPrimary.withValues(alpha: 0.20)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: onPrimary),
          const SizedBox(width: 6),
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: onPrimary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: onPrimary.withValues(alpha: 0.17)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(icon, size: 13, color: onPrimary.withValues(alpha: 0.8)),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: onPrimary.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            '     $date',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: onPrimary,
              fontWeight: FontWeight.w800,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
