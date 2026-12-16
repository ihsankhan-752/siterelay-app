import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../utils/lists/app_lists.dart';
import '../widgets/profile_overview_widgets.dart';
import '../widgets/profile_secondary_widgets.dart';
import 'widgets/user_profile_header_bar.dart';

class UserProfileScreen extends StatelessWidget {
  final bool showBackButton;

  const UserProfileScreen({super.key, this.showBackButton = false});

  @override
  Widget build(BuildContext context) {
    final profile = AppLists.userProfile;
    final companiesCount = AppLists.companies.length;
    final projectsCount = AppLists.projects.length;
    final assignedTasks = AppLists.tasks
        .where((t) => t.isAssignedToCurrentUser && !t.isCompleted)
        .length;
    final completedTasks =
        34 +
        AppLists.tasks
            .where((t) => t.isAssignedToCurrentUser && t.isCompleted)
            .length;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: showBackButton,
        child: Column(
          children: [
            UserProfileHeaderBar(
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
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.personalInformation),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.tune,
                        title: 'Account Settings',
                        subtitle: 'Preferences, language, appearance',
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.accountSettings),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.verified_user_outlined,
                        title: 'Security Settings',
                        subtitle: 'Password, MFA & sessions',
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.securitySettings),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.notifications_outlined,
                        title: 'Notification Preferences',
                        subtitle: 'Task updates & email digests',
                        showDivider: false,
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.notificationPreferences),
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
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.helpSupport),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.info_outline,
                        title: 'About SiteRelay',
                        subtitle: 'Version 2.4.0 • Enterprise',
                        showDivider: false,
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.aboutSiteRelay),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Material(
                    color: AppColors.surfaceContainer,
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
