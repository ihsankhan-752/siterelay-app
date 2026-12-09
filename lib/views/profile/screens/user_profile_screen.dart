import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/auth_controller.dart';
import '../../../controllers/company_controller.dart';
import '../../../controllers/profile_controller.dart';
import '../../../controllers/project_controller.dart';
import '../../../controllers/task_controller.dart';
import '../widgets/profile_overview_widgets.dart';

/// Main User Profile screen rendered in BottomNav tab 4 (`siterelay_user_profile`).
class UserProfileScreen extends StatelessWidget {
  final bool showBackButton;

  const UserProfileScreen({super.key, this.showBackButton = false});

  void _showBatchTwoNotice(BuildContext context, String feature) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$feature connects in Module 7 Batch 2.')),
      );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerHigh,
        title: Text('Log Out of SiteRelay?', style: AppTextStyles.headlineSm()),
        content: Text(
          'Your local session telemetry will close until you sign in again.',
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
    final companiesCount =
        context.select<CompanyController, int>((c) => c.companies.length);
    final projectsCount =
        context.select<ProjectController, int>((p) => p.projects.length);
    final assignedTasks =
        context.select<TaskController, int>((t) => t.myAssignedCount);
    final completedTasks =
        context.select<TaskController, int>((t) => t.myCompletedCount);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: showBackButton,
        child: Column(
          children: [
            _UserProfileHeaderBar(
              showBackButton: showBackButton,
              onSettingsTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.accountSettings),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  ProfileHeroCard(
                    profile: profile,
                    onEditProfile: () =>
                        Navigator.of(context).pushNamed(AppRoutes.editProfile),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ProfileMetricsGrid(
                    companiesCount: companiesCount,
                    projectsCount: projectsCount,
                    tasksCount: assignedTasks,
                    completedCount: completedTasks,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  ProfileMenuSection(
                    sectionTitle: 'General Preferences',
                    children: [
                      ProfileMenuRowTile(
                        icon: Icons.person_outline,
                        title: 'Personal Information',
                        subtitle: 'Name, email, and identity',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.personalInformation),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.tune,
                        title: 'Account Settings',
                        subtitle: 'Preferences, language, appearance',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.accountSettings),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.verified_user_outlined,
                        title: 'Security Settings',
                        subtitle: 'Password, MFA & sessions',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.securitySettings),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.notifications_outlined,
                        title: 'Notification Preferences',
                        subtitle: 'Task updates & email digests',
                        showDivider: false,
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.notificationPreferences),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  ProfileMenuSection(
                    sectionTitle: 'Support & System',
                    children: [
                      ProfileMenuRowTile(
                        icon: Icons.help_outline,
                        title: 'Help & Support',
                        subtitle: 'FAQs, guides & contact team',
                        onTap: () =>
                            _showBatchTwoNotice(context, 'Help & Support'),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.info_outline,
                        title: 'About SiteRelay',
                        subtitle: 'Version 2.4.0 • Enterprise',
                        showDivider: false,
                        onTap: () =>
                            _showBatchTwoNotice(context, 'About SiteRelay'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Material(
                    color: AppColors.surfaceContainer,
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
                              color: AppColors.errorSoft,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Log Out',
                              style: AppTextStyles.labelLg(
                                color: AppColors.errorSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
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

class _UserProfileHeaderBar extends StatelessWidget {
  final bool showBackButton;
  final VoidCallback onSettingsTap;

  const _UserProfileHeaderBar({
    required this.showBackButton,
    required this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.9),
        border: Border(
          bottom: BorderSide(
            color: AppColors.white.withValues(alpha: 0.04),
          ),
        ),
      ),
      child: Row(
        children: [
          if (showBackButton) ...[
            IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 18,
                color: AppColors.onSurfaceVariant,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            ),
            const SizedBox(width: 4),
          ] else ...[
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: const Icon(
                Icons.account_circle_outlined,
                size: 20,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SITERELAY ACCOUNT',
                  style: AppTextStyles.labelSm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                Text('User Profile', style: AppTextStyles.headlineSm()),
              ],
            ),
          ),
          IconButton(
            onPressed: onSettingsTap,
            icon: const Icon(
              Icons.settings_outlined,
              size: 22,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
