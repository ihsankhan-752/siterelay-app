import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/auth_controller.dart';
import '../../../controllers/profile_controller.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/profile_overview_widgets.dart';

/// Account Settings hub screen matching `siterelay_account_settings`.
class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  void _showBatchTwoNotice(BuildContext context, String feature) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$feature connects in Module 7 Batch 2.')),
      );
  }

  void _openLanguageRegionPicker(BuildContext context) {
    final ctrl = context.read<ProfileController>();
    const options = [
      ('English (US)', 'UTC-08:00 (Pacific Time)'),
      ('English (UK)', 'UTC+00:00 (London)'),
      ('German (DE)', 'UTC+01:00 (Central European)'),
      ('Japanese (JP)', 'UTC+09:00 (Tokyo)'),
    ];

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Language & Region', style: AppTextStyles.headlineSm()),
              const SizedBox(height: AppSpacing.md),
              ...options.map(
                (opt) => ListTile(
                  leading: const Icon(Icons.public, color: AppColors.primary),
                  title: Text(opt.$1, style: AppTextStyles.labelLg()),
                  subtitle: Text(
                    opt.$2,
                    style: AppTextStyles.bodySm(color: AppColors.outline),
                  ),
                  trailing: ctrl.profile.language == opt.$1
                      ? const Icon(
                          Icons.check_circle,
                          color: AppColors.tertiary,
                        )
                      : null,
                  onTap: () {
                    ctrl.setLanguageAndRegion(
                      language: opt.$1,
                      timezone: opt.$2,
                    );
                    Navigator.of(sheetContext).pop();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerHigh,
        title: Text('Log Out from Device?', style: AppTextStyles.headlineSm()),
        content: Text(
          'Your local mobile session will terminate cleanly.',
          style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              'Cancel',
              style: AppTextStyles.labelLg(color: AppColors.onSurfaceVariant),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              'Log Out',
              style: AppTextStyles.labelLg(color: AppColors.errorSoft),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    context.read<AuthController>().signOut();
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.login,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileController>().profile;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Account Settings', showBackButton: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  _IdentitySnapshotCard(
                    initials: profile.avatarInitials,
                    fullName: profile.fullName,
                    email: profile.email,
                    roleBadge: profile.roleBadge,
                    onEdit: () =>
                        Navigator.of(context).pushNamed(AppRoutes.editProfile),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  ProfileMenuSection(
                    sectionTitle: 'Account',
                    trailingHeader: const TelemetryStatusPill(
                      label: 'Sync active',
                      dotColor: AppColors.tertiary,
                      textColor: AppColors.tertiary,
                      backgroundColor: AppColors.transparent,
                      useMonospace: false,
                      padding: EdgeInsets.zero,
                    ),
                    children: [
                      ProfileMenuRowTile(
                        icon: Icons.person_outline,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Personal Information',
                        subtitle: '${profile.fullName} • ${profile.email}',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.personalInformation),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.key_outlined,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Change Password',
                        subtitle: profile.lastPasswordRotationLabel,
                        onTap: () =>
                            _showBatchTwoNotice(context, 'Change Password'),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.verified_user,
                        iconColor: AppColors.tertiary,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Security & Authentication',
                        subtitle: profile.mfaEnabled
                            ? '2FA Enabled • High rigor policy'
                            : '2FA Paused • Review recommended',
                        showDivider: false,
                        trailingBadge: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.tertiaryContainer.withValues(
                              alpha: 0.3,
                            ),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Text(
                            profile.mfaEnabled ? 'Active' : 'Review',
                            style: AppTextStyles.labelSm(
                              color: profile.mfaEnabled
                                  ? AppColors.tertiary
                                  : AppColors.warning,
                            ),
                          ),
                        ),
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.securitySettings),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  ProfileMenuSection(
                    sectionTitle: 'Preferences',
                    children: [
                      ProfileMenuRowTile(
                        icon: Icons.dark_mode_outlined,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Appearance',
                        subtitle: profile.appearanceSubtitle,
                        trailingBadge: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Text(
                            profile.appearanceModeLabel,
                            style: AppTextStyles.labelSm(
                              color: AppColors.onSurface,
                            ),
                          ),
                        ),
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.appearanceSettings),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.public,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Language & Region',
                        subtitle: '${profile.language} • ${profile.timezone}',
                        onTap: () => _openLanguageRegionPicker(context),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.notifications_active_outlined,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Notification Preferences',
                        subtitle: 'Push alerts & P1 escalation email',
                        showDivider: false,
                        trailingBadge: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                        ),
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.notificationPreferences),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const _CliPulseStatusCard(),
                  const SizedBox(height: AppSpacing.xl),
                  ProfileMenuSection(
                    sectionTitle: 'Support & Legal',
                    children: [
                      ProfileMenuRowTile(
                        icon: Icons.help_outline,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Help Center & Runbooks',
                        trailingIcon: Icons.open_in_new,
                        onTap: () =>
                            _showBatchTwoNotice(context, 'Help & Support'),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.forum_outlined,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Contact Support',
                        subtitle: 'Avg. response 4 mins',
                        onTap: () =>
                            _showBatchTwoNotice(context, 'Contact Support'),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.policy_outlined,
                        iconColor: AppColors.onSurfaceVariant,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Privacy Policy',
                        onTap: () =>
                            _showBatchTwoNotice(context, 'Privacy Policy'),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.description_outlined,
                        iconColor: AppColors.onSurfaceVariant,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Terms & Conditions',
                        showDivider: false,
                        onTap: () => _showBatchTwoNotice(
                          context,
                          'Terms & Conditions',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  ProfileMenuSection(
                    sectionTitle: 'Danger Zone',
                    children: [
                      ProfileMenuRowTile(
                        icon: Icons.warning_amber_rounded,
                        iconColor: AppColors.errorSoft,
                        iconBgColor: AppColors.errorContainer.withValues(
                          alpha: 0.3,
                        ),
                        title: 'Deactivate Account',
                        titleColor: AppColors.errorSoft,
                        subtitle: 'Revoke clusters, tokens, and active rotations',
                        trailingIconColor: AppColors.errorSoft,
                        showDivider: false,
                        trailingBadge: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.errorContainer,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Text(
                            'Preview',
                            style: AppTextStyles.labelSm(
                              color: AppColors.onErrorContainer,
                            ),
                          ),
                        ),
                        onTap: () => _showBatchTwoNotice(
                          context,
                          'Account Deactivation Confirmation',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Material(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                      onTap: () => _confirmLogout(context),
                      child: SizedBox(
                        height: 48,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.logout,
                              size: 20,
                              color: AppColors.onSurfaceVariant,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Log Out from Device',
                              style: AppTextStyles.labelLg(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Center(
                    child: Text(
                      'SiteRelay Console Mobile • Build 4.19.2 (2025)',
                      style: AppTextStyles.dataMono(
                        fontSize: 10,
                        color: AppColors.outline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Center(
                    child: TelemetryStatusPill(
                      label: 'All clusters operational',
                      dotColor: AppColors.tertiary,
                      textColor: AppColors.outline,
                      backgroundColor: AppColors.transparent,
                      useMonospace: false,
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IdentitySnapshotCard extends StatelessWidget {
  final String initials;
  final String fullName;
  final String email;
  final String roleBadge;
  final VoidCallback onEdit;

  const _IdentitySnapshotCard({
    required this.initials,
    required this.fullName,
    required this.email,
    required this.roleBadge,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 54,
                height: 54,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  initials,
                  style: AppTextStyles.headlineSm(color: AppColors.primary),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: AppColors.tertiary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.surfaceContainer,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        fullName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.headlineSm(),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.verified,
                      size: 16,
                      color: AppColors.tertiary,
                    ),
                  ],
                ),
                Text(
                  email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.secondaryContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                      ),
                      child: Text(
                        roleBadge.toUpperCase(),
                        style: AppTextStyles.labelSm(
                          color: AppColors.onSecondaryContainer,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                      ),
                      child: Text(
                        'Primary On-Call',
                        style: AppTextStyles.labelSm(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onEdit,
            icon: const Icon(
              Icons.edit_outlined,
              size: 19,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _CliPulseStatusCard extends StatelessWidget {
  const _CliPulseStatusCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: const Icon(
                  Icons.terminal,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('CLI Session Active', style: AppTextStyles.labelMd()),
                  Text(
                    'siterelay-agent v2.14.0',
                    style: AppTextStyles.dataMono(
                      fontSize: 12,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.tertiary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  '0.42ms',
                  style: AppTextStyles.dataMono(
                    fontSize: 11,
                    color: AppColors.tertiary,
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
