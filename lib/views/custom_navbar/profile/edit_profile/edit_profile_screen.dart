import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../widgets/buttons/secondary_button.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import 'widgets/edit_profile_form_fields.dart';
import 'widgets/edit_profile_identity_widgets.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _jobTitleController = TextEditingController();

  late bool _hasPhoto;
  bool _showSuccessBanner = false;

  @override
  void initState() {
    super.initState();
    final profile = AppLists.userProfile;
    _fullNameController.text = profile.fullName;
    _jobTitleController.text = profile.jobTitle;
    _hasPhoto = profile.hasAvatarPhoto;
    _fullNameController.addListener(_onFullNameChanged);
  }

  @override
  void dispose() {
    _fullNameController.removeListener(_onFullNameChanged);
    _fullNameController.dispose();
    _jobTitleController.dispose();
    super.dispose();
  }

  void _onFullNameChanged() {
    setState(() {});
  }

  void _handleChangePhoto() {
    setState(() => _hasPhoto = true);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Profile avatar refreshed')),
      );
  }

  Future<void> _saveChanges() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _showSuccessBanner = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final profile = AppLists.userProfile;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Edit Profile', showBackButton: true),
            Expanded(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenMargin,
                    AppSpacing.sm,
                    AppSpacing.screenMargin,
                    AppSpacing.xxl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const IdentitySyncBanner(),
                      const SizedBox(height: AppSpacing.lg),
                      AvatarEditorCard(
                        initials: profile.avatarInitials,
                        hasPhoto: _hasPhoto,
                        onChangePhoto: _handleChangePhoto,
                        onRemovePhoto: () => setState(() => _hasPhoto = false),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ClusterAliasTile(alias: profile.clusterAlias),
                      const SizedBox(height: AppSpacing.md),
                      FullNameInputCard(controller: _fullNameController),
                      const SizedBox(height: AppSpacing.md),
                      SsoLockedEmailCard(email: profile.email),
                      const SizedBox(height: AppSpacing.md),
                      JobTitleInputCard(controller: _jobTitleController),
                      if (_showSuccessBanner) ...[
                        const SizedBox(height: AppSpacing.md),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: AppColors.tertiaryContainer.withValues(
                              alpha: 0.3,
                            ),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusXl,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.check_circle,
                                size: 20,
                                color: AppColors.tertiary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Profile changes dispatched to telemetry mesh!',
                                style: AppTextStyles.labelMd(
                                  color: AppColors.tertiary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.xl),
                      PrimaryButton(
                        title: 'Save Changes',
                        leadingIcon: Icons.save_outlined,
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.onPrimary,
                        onPressed: _saveChanges,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SecondaryButton(
                        title: 'Cancel',
                        backgroundColor: AppColors.surfaceContainerHigh,
                        foregroundColor: AppColors.onSurface,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
