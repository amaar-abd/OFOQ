import 'dart:typed_data';

import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:ofoq/core/providers/supabase_provider.dart';
import 'package:ofoq/core/theme/app_colors.dart';
import 'package:ofoq/core/widgets/app_snack_bar.dart';
import 'package:ofoq/features/account/domain/entities/user_profile.dart';
import 'package:ofoq/features/account/presentation/providers/profile_provider.dart';

class PersonalInformationScreen extends ConsumerWidget {
  const PersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final profileAsync = ref.watch(profileNotifierProvider);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'personal_information.title'.tr(),
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
          ),
        ),
        centerTitle: true,
      ),
      body: profileAsync.when(
        skipLoadingOnRefresh: true,
        data: (profile) => _PersonalInformationForm(
          key: ValueKey(profile.id),
          profile: profile,
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: EdgeInsets.all(AppDimensions.pageHorizontal),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  size: AppDimensions.iconEmptyState,
                  color: theme.colorScheme.error,
                ),
                SizedBox(height: AppDimensions.spaceL),
                Text(
                  'personal_information.load_error'.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
                SizedBox(height: AppDimensions.spaceL),
                ElevatedButton(
                  onPressed: () {
                    ref.read(profileNotifierProvider.notifier).refreshProfile();
                  },
                  child: Text('common.retry'.tr()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PersonalInformationForm extends ConsumerStatefulWidget {
  final UserProfile profile;

  const _PersonalInformationForm({super.key, required this.profile});

  @override
  ConsumerState<_PersonalInformationForm> createState() =>
      _PersonalInformationFormState();
}

class _PersonalInformationFormState
    extends ConsumerState<_PersonalInformationForm> {
  final _formKey = GlobalKey<FormState>();

  Uint8List? _selectedAvatarBytes;
  String? _selectedAvatarExtension;

  Uint8List? _selectedCvBytes;
  String? _selectedCvName;

  late final TextEditingController _fullNameController;
  late final TextEditingController _headlineController;
  late final TextEditingController _summaryController;
  late final TextEditingController _phoneController;
  late final TextEditingController _countryController;
  late final TextEditingController _cityController;
  late final TextEditingController _linkedinController;
  late final TextEditingController _portfolioController;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    final profile = widget.profile;

    _fullNameController = TextEditingController(text: profile.fullName ?? '');
    _headlineController = TextEditingController(text: profile.headline ?? '');
    _summaryController = TextEditingController(text: profile.summary ?? '');
    _phoneController = TextEditingController(
      text: profile.phone ?? profile.whatsapp ?? '',
    );
    _countryController = TextEditingController(text: profile.country ?? '');
    _cityController = TextEditingController(text: profile.city ?? '');
    _linkedinController = TextEditingController(
      text: profile.linkedinUrl ?? '',
    );
    _portfolioController = TextEditingController(
      text: profile.portfolioUrl ?? '',
    );
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _headlineController.dispose();
    _summaryController.dispose();
    _phoneController.dispose();
    _countryController.dispose();
    _cityController.dispose();
    _linkedinController.dispose();
    _portfolioController.dispose();

    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    final updatedProfile = UserProfile(
      id: widget.profile.id,
      fullName: _fullNameController.text.trim(),
      headline: _headlineController.text.trim(),
      summary: _summaryController.text.trim(),
      phone: _phoneController.text.trim(),
      whatsapp: widget.profile.whatsapp,
      country: _countryController.text.trim(),
      city: _cityController.text.trim(),
      avatarPath: widget.profile.avatarPath,
      linkedinUrl: _linkedinController.text.trim(),
      portfolioUrl: _portfolioController.text.trim(),
      cvPath: widget.profile.cvPath,
    );

    try {
      await ref
          .read(profileNotifierProvider.notifier)
          .saveProfileChanges(
            profile: updatedProfile,
            avatarBytes: _selectedAvatarBytes,
            avatarExtension: _selectedAvatarExtension,
            cvBytes: _selectedCvBytes,
          );

      if (!mounted) return;

      AppSnackBar.show(
        context: context,
        message: 'personal_information.save_success'.tr(),
        type: SnackBarType.success,
      );

      context.pop();
    } catch (error) {
      if (!mounted) return;

      AppSnackBar.show(
        context: context,
        message: 'personal_information.save_error'.tr(),
        type: SnackBarType.error,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final client = ref.watch(supabaseClientProvider);

    final avatarPath = widget.profile.avatarPath;

    final avatarUrl = avatarPath == null || avatarPath.isEmpty
        ? null
        : client.storage.from('avatars').getPublicUrl(avatarPath);

    return Form(
      key: _formKey,
      child: ListView(
        padding: EdgeInsetsDirectional.fromSTEB(
          AppDimensions.contentHorizontal,
          AppDimensions.spaceL,
          AppDimensions.contentHorizontal,
          AppDimensions.pageBottom,
        ),
        children: [
          Center(
            child: Column(
              children: [
                InkWell(
                  onTap: _isSaving ? null : _pickAvatar,
                  customBorder: const CircleBorder(),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: AppDimensions.profileDecorationSize,
                        height: AppDimensions.profileDecorationSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: colors.primary.withValues(alpha: 0.10),
                          border: Border.all(
                            color: colors.primary.withValues(alpha: 0.35),
                            width: AppDimensions.borderWidthThin,
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: _selectedAvatarBytes != null
                            ? Image.memory(
                                _selectedAvatarBytes!,
                                fit: BoxFit.cover,
                              )
                            : avatarUrl == null
                            ? Icon(
                                Icons.person_rounded,
                                size: AppDimensions.iconEmptyState,
                                color: colors.primary,
                              )
                            : Image.network(
                                avatarUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Icon(
                                  Icons.person_rounded,
                                  size: AppDimensions.iconEmptyState,
                                  color: colors.primary,
                                ),
                              ),
                      ),
                      PositionedDirectional(
                        bottom: 0,
                        end: 0,
                        child: Container(
                          padding: EdgeInsets.all(AppDimensions.spaceXS),
                          decoration: BoxDecoration(
                            color: colors.secondary,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: theme.scaffoldBackgroundColor,
                              width: AppDimensions.borderWidthThin,
                            ),
                          ),
                          child: Icon(
                            Icons.edit_rounded,
                            size: AppDimensions.iconSmall,
                            color: colors.onSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppDimensions.spaceM),
                Text(
                  'personal_information.profile_photo'.tr(),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: AppDimensions.spaceXXL),

          _sectionTitle(context, 'personal_information.basic_information'.tr()),

          _buildField(
            controller: _fullNameController,
            label: 'personal_information.full_name'.tr(),
            icon: Icons.person_outline_rounded,
            isRequired: true,
          ),

          _buildField(
            controller: _headlineController,
            label: 'personal_information.headline'.tr(),
            icon: Icons.work_outline_rounded,
          ),

          _buildField(
            controller: _summaryController,
            label: 'personal_information.summary'.tr(),
            icon: Icons.notes_rounded,
            maxLines: 4,
          ),

          SizedBox(height: AppDimensions.spaceXL),

          _sectionTitle(
            context,
            'personal_information.contact_information'.tr(),
          ),

          _buildField(
            controller: _phoneController,
            label: 'personal_information.contact_number'.tr(),
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),

          _buildField(
            controller: _countryController,
            label: 'personal_information.country'.tr(),
            icon: Icons.public_rounded,
          ),

          _buildField(
            controller: _cityController,
            label: 'personal_information.city'.tr(),
            icon: Icons.location_city_rounded,
          ),

          SizedBox(height: AppDimensions.spaceXL),

          _sectionTitle(
            context,
            'personal_information.professional_links'.tr(),
          ),

          _buildField(
            controller: _linkedinController,
            label: 'personal_information.linkedin'.tr(),
            icon: Icons.link_rounded,
            keyboardType: TextInputType.url,
          ),

          _buildField(
            controller: _portfolioController,
            label: 'personal_information.portfolio'.tr(),
            icon: Icons.language_rounded,
            keyboardType: TextInputType.url,
          ),

          SizedBox(height: AppDimensions.spaceXL),

          _sectionTitle(context, 'personal_information.cv_section'.tr()),

          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: _isSaving ? null : _pickCv,
              child: Padding(
                padding: EdgeInsets.all(AppDimensions.spaceM),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(AppDimensions.spaceM),
                      decoration: BoxDecoration(
                        color: colors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusM,
                        ),
                      ),
                      child: Icon(
                        Icons.upload_file_rounded,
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
                            _selectedCvName ??
                                (widget.profile.cvPath == null ||
                                        widget.profile.cvPath!.isEmpty
                                    ? 'personal_information.cv_not_uploaded'
                                          .tr()
                                    : 'personal_information.cv_uploaded'.tr()),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          SizedBox(height: AppDimensions.spaceXS),

                          Text(
                            (widget.profile.cvPath?.trim().isNotEmpty ?? false)
                                ? 'personal_information.cv_update_hint'.tr()
                                : 'personal_information.cv_pdf_hint'.tr(),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Icon(
                      Icons.chevron_right_rounded,
                      color: colors.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
          ),

          if (_selectedCvBytes == null &&
              widget.profile.cvPath != null &&
              widget.profile.cvPath!.isNotEmpty) ...[
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: _openCv,
                child: Text('personal_information.view_cv'.tr()),
              ),
            ),
          ],

          SizedBox(height: AppDimensions.spaceL),

          SizedBox(
            height: AppDimensions.buttonHeight,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _saveProfile,
              child: _isSaving
                  ? SizedBox(
                      width: AppDimensions.iconSmall,
                      height: AppDimensions.iconSmall,
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text('common.save_changes'.tr()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.spaceM),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
    bool isRequired = false,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.spaceM),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        textInputAction: maxLines > 1
            ? TextInputAction.newline
            : TextInputAction.next,
        validator: isRequired
            ? (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'personal_information.required_field'.tr();
                }
                return null;
              }
            : null,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: AppDimensions.iconMedium),
          filled: true,
          fillColor: colors.surface,
          contentPadding: EdgeInsets.symmetric(
            horizontal: AppDimensions.fieldHorizontalPadding,
            vertical: AppDimensions.fieldVerticalPadding,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
        ),
      ),
    );
  }

  Future<void> _pickAvatar() async {
    try {
      final image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image == null || !mounted) return;

      final bytes = await image.readAsBytes();
      final extension = image.name.split('.').last.toLowerCase();

      if (!mounted) return;

      setState(() {
        _selectedAvatarBytes = bytes;
        _selectedAvatarExtension = extension;
      });
    } catch (error) {
      if (!mounted) return;

      AppSnackBar.show(
        context: context,
        message: 'personal_information.photo_upload_error'.tr(),
        type: SnackBarType.error,
      );
    }
  }

  Future<void> _pickCv() async {
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (file == null) return;

      final bytes = await file.readAsBytes();

      if (!mounted) return;

      setState(() {
        _selectedCvBytes = bytes;
        _selectedCvName = file.name;
      });
    } catch (e) {
      if (!mounted) return;

      AppSnackBar.show(
        message: 'photo_upload_error'.tr(),
        type: SnackBarType.error,
        context: context,
      );
    }
  }

  Future<void> _openCv() async {
    final path = widget.profile.cvPath;

    if (path == null || path.isEmpty) return;

    try {
      final url = await ref
          .read(profileNotifierProvider.notifier)
          .getCvSignedUrl(path);

      final opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );

      if (!opened && mounted) {
        AppSnackBar.show(
          context: context,
          message: 'personal_information.cv_open_error'.tr(),
          type: SnackBarType.error,
        );
      }
    } catch (error) {
      if (!mounted) return;

      AppSnackBar.show(
        context: context,
        message: 'personal_information.cv_open_error'.tr(),
        type: SnackBarType.error,
      );
    }
  }
}
