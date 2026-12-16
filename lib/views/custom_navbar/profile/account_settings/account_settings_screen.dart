import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/badges/telemetry_status_pill.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../widgets/profile_overview_widgets.dart';
import '../widgets/profile_secondary_widgets.dart';
import 'widgets/account_settings_widgets.dart';

class AccountSettingsScreen extends StatefulWidget {
  const AccountSettingsScreen({super.key});

  @override
  State<AccountSettingsScreen> createState() => _AccountSettingsScreenState();
}

class _AccountSettingsScreenState extends State<AccountSettingsScreen> {
  late String _language;
  late String _timezone;

  @override
  void initState() {
    super.initState();
    _language = AppLists.userProfile.language;
    _timezone = AppLists.userProfile.timezone;
  }

  @override
  Widget build(BuildContext context) {
    final profile = AppLists.userProfile;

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
                  IdentitySnapshotCard(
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
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.personalInformation),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.key_outlined,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Change Password',
                        subtitle: profile.lastPasswordRotationLabel,
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.changePassword),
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
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.securitySettings),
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
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.appearanceSettings),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.public,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Language & Region',
                        subtitle: '$_language • $_timezone',
                        onTap: () => showLanguageRegionPickerSheet(
                          context,
                          selectedLanguage: _language,
                          onSelected: (lang, tz) => setState(() {
                            _language = lang;
                            _timezone = tz;
                          }),
                        ),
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
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.notificationPreferences),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const CliPulseStatusCard(),
                  const SizedBox(height: AppSpacing.xl),
                  ProfileMenuSection(
                    sectionTitle: 'Support & Legal',
                    children: [
                      ProfileMenuRowTile(
                        icon: Icons.help_outline,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Help Center & Runbooks',
                        trailingIcon: Icons.open_in_new,
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.helpSupport),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.forum_outlined,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Contact Support',
                        subtitle: 'Avg. response 4 mins',
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.helpSupport),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.policy_outlined,
                        iconColor: AppColors.onSurfaceVariant,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Privacy Policy',
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.aboutSiteRelay),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.description_outlined,
                        iconColor: AppColors.onSurfaceVariant,
                        iconBgColor: AppColors.surfaceContainerLow,
                        title: 'Terms & Conditions',
                        showDivider: false,
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.aboutSiteRelay),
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
                        subtitle:
                            'Revoke clusters, tokens, and active rotations',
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
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.accountDeactivation),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Material(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                      onTap: () => showLogoutConfirmationSheet(context),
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
