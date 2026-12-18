import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/widgets/app_snack_bar.dart';
import 'package:ofoq/features/account/presentation/providers/profile_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ApplicationCvCard extends ConsumerStatefulWidget {
  final String? cvPath;

  const ApplicationCvCard({super.key, required this.cvPath});

  @override
  ConsumerState<ApplicationCvCard> createState() => _ApplicationCvCardState();
}

class _ApplicationCvCardState extends ConsumerState<ApplicationCvCard> {
  bool _isOpening = false;

  Future<void> _previewCv() async {
    final path = widget.cvPath;

    if (path == null || path.trim().isEmpty || _isOpening) {
      return;
    }

    setState(() => _isOpening = true);

    try {
      final signedUrl = await ref
          .read(profileNotifierProvider.notifier)
          .getCvSignedUrl(path);

      final opened = await launchUrl(
        Uri.parse(signedUrl),
        mode: LaunchMode.externalApplication,
      );

      if (!opened) {
        throw Exception('Unable to open CV');
      }
    } catch (_) {
      if (!mounted) return;

      AppSnackBar.show(
        context: context,
        message: 'apply.cv_preview_error'.tr(),
        type: SnackBarType.error,
      );
    } finally {
      if (mounted) {
        setState(() => _isOpening = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final hasCv = widget.cvPath != null && widget.cvPath!.trim().isNotEmpty;

    final fileName = hasCv
        ? widget.cvPath!.split('/').last
        : 'apply.cv_missing'.tr();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaceM),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.iconLarge * 2.2,
            height: AppDimensions.iconLarge * 2.2,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.07),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.picture_as_pdf_outlined,
              color: colors.primary,
              size: AppDimensions.iconLarge,
            ),
          ),

          SizedBox(width: AppDimensions.spaceM),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXS),
                Text(
                  hasCv ? 'apply.cv_ready'.tr() : 'apply.cv_missing'.tr(),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: hasCv ? colors.secondary : colors.error,
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          if (hasCv) ...[
            SizedBox(width: AppDimensions.spaceS),
            TextButton.icon(
              onPressed: _isOpening ? null : _previewCv,
              icon: _isOpening
                  ? SizedBox(
                      width: AppDimensions.iconSmall,
                      height: AppDimensions.iconSmall,
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.visibility_outlined),
              label: Text('apply.preview'.tr()),
            ),
          ],
        ],
      ),
    );
  }
}
