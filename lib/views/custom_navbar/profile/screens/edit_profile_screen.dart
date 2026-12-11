import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/auth_controller.dart';
import '../../../controllers/profile_controller.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';

/// Edit Profile screen matching `siterelay_edit_profile`.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _jobTitleController = TextEditingController();
  bool _initialized = false;
  bool _showSuccessBanner = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final profile = context.read<ProfileController>().profile;
    _fullNameController.text = profile.fullName;
    _jobTitleController.text = profile.jobTitle;
    _fullNameController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _jobTitleController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final nextName = _fullNameController.text.trim();
    final nextTitle = _jobTitleController.text.trim();

    context.read<ProfileController>().updateProfile(
          fullName: nextName,
          jobTitle: nextTitle,
        );
    context.read<AuthController>().updateCurrentUserDisplay(
          fullName: nextName,
          role: nextTitle,
        );

    setState(() => _showSuccessBanner = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProfileController>();
    final profile = controller.profile;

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
                      const _IdentitySyncBanner(),
                      const SizedBox(height: AppSpacing.lg),
                      _AvatarEditorCard(
                        initials: profile.avatarInitials,
                        hasPhoto: profile.hasAvatarPhoto,
                        onChangePhoto: () {
                          controller.setAvatarPhoto(true);
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              const SnackBar(
                                content: Text('Profile avatar refreshed'),
                              ),
                            );
                        },
                        onRemovePhoto: () => controller.setAvatarPhoto(false),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _ClusterAliasTile(alias: profile.clusterAlias),
                      const SizedBox(height: AppSpacing.md),
                      _FullNameInputCard(controller: _fullNameController),
                      const SizedBox(height: AppSpacing.md),
                      _SsoLockedEmailCard(email: profile.email),
                      const SizedBox(height: AppSpacing.md),
                      _JobTitleInputCard(controller: _jobTitleController),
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

class _IdentitySyncBanner extends StatelessWidget {
  const _IdentitySyncBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.tertiaryContainer.withValues(alpha: 0.25),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.verified_user,
              size: 18,
              color: AppColors.tertiary,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Site Reliability Identity',
                  style: AppTextStyles.labelMd(color: AppColors.onSurface),
                ),
                Text(
                  'Profile sync healthy • 90% configured',
                  style: AppTextStyles.bodySm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.secondaryContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: Text(
              'SSO Active',
              style: AppTextStyles.labelSm(
                color: AppColors.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AvatarEditorCard extends StatelessWidget {
  final String initials;
  final bool hasPhoto;
  final VoidCallback onChangePhoto;
  final VoidCallback onRemovePhoto;

  const _AvatarEditorCard({
    required this.initials,
    required this.hasPhoto,
    required this.onChangePhoto,
    required this.onRemovePhoto,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 92,
                height: 92,
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  shape: BoxShape.circle,
                ),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                      colors: [
                        AppColors.secondaryContainer,
                        AppColors.surfaceContainerHighest,
                        AppColors.primaryContainer.withValues(alpha: 0.45),
                      ],
                    ),
                  ),
                  child: hasPhoto
                      ? Text(
                          initials,
                          style: AppTextStyles.headlineMd(
                            color: AppColors.primaryFixed,
                          ),
                        )
                      : const Icon(
                          Icons.person_outline,
                          size: 38,
                          color: AppColors.outline,
                        ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: InkWell(
                  onTap: onChangePhoto,
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.photo_camera,
                      size: 16,
                      color: AppColors.onPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton.icon(
                onPressed: onChangePhoto,
                icon: const Icon(Icons.upload, size: 16),
                label: Text(
                  'Change Photo',
                  style: AppTextStyles.labelMd(color: AppColors.onPrimary),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.onPrimary,
                  minimumSize: const Size(0, 34),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              FilledButton.tonalIcon(
                onPressed: onRemovePhoto,
                icon: const Icon(Icons.delete_outline, size: 16),
                label: Text(
                  'Remove',
                  style: AppTextStyles.labelMd(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.surfaceContainerHigh,
                  foregroundColor: AppColors.onSurfaceVariant,
                  minimumSize: const Size(0, 34),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'JPG, PNG or GIF. Max size 2MB.',
            style: AppTextStyles.bodySm(color: AppColors.outline),
          ),
        ],
      ),
    );
  }
}

class _ClusterAliasTile extends StatelessWidget {
  final String alias;

  const _ClusterAliasTile({required this.alias});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: const Icon(
                  Icons.alternate_email,
                  size: 20,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CLUSTER ALIAS',
                    style: AppTextStyles.labelSm(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    alias,
                    style: AppTextStyles.dataMono(
                      fontSize: 13,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          IconButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: alias));
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(content: Text('Alias copied to clipboard!')),
                );
            },
            icon: const Icon(
              Icons.content_copy,
              size: 16,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _FullNameInputCard extends StatelessWidget {
  final TextEditingController controller;

  const _FullNameInputCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    final len = controller.text.length;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Full Name *',
                style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant),
              ),
              Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    size: 13,
                    color: AppColors.tertiary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$len/40',
                    style: AppTextStyles.labelSm(color: AppColors.tertiary),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          TextFormField(
            controller: controller,
            maxLength: 40,
            validator: (v) =>
                Validators.requiredField(v, fieldName: 'Full name'),
            style: AppTextStyles.bodyMd(),
            decoration: InputDecoration(
              counterText: '',
              hintText: 'e.g. Alex Morgan',
              hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
              filled: true,
              fillColor: AppColors.surfaceContainerLow,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SsoLockedEmailCard extends StatelessWidget {
  final String email;

  const _SsoLockedEmailCard({required this.email});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Email Address',
                style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.lock, size: 12, color: AppColors.outline),
                    const SizedBox(width: 4),
                    Text(
                      'Locked • Corporate SSO',
                      style: AppTextStyles.labelSm(color: AppColors.outline),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.dataMono(
                      fontSize: 13,
                      color: AppColors.outlineVariant,
                    ),
                  ),
                ),
                const Icon(
                  Icons.verified_outlined,
                  size: 18,
                  color: AppColors.outline,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.info_outline,
                    size: 14,
                    color: AppColors.outline,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'To update your verified email address, contact your workspace administrator or initiate an SSO re-verification flow.',
                    style: AppTextStyles.bodySm(color: AppColors.outline),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _JobTitleInputCard extends StatelessWidget {
  final TextEditingController controller;

  const _JobTitleInputCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Job Title / Headline',
                style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant),
              ),
              Text(
                'Optional',
                style: AppTextStyles.labelSm(color: AppColors.outline),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          TextFormField(
            controller: controller,
            style: AppTextStyles.bodyMd(),
            decoration: InputDecoration(
              hintText: 'e.g. SRE / On-call Lead',
              hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
              filled: true,
              fillColor: AppColors.surfaceContainerLow,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
