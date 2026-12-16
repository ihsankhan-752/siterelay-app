import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../../custom_navbar.dart';
import 'widgets/my_tasks_empty_widgets.dart';

class MyTasksEmptyScreen extends StatelessWidget {
  const MyTasksEmptyScreen({super.key});

  void _navigateToShellTab(BuildContext context, int tabIndex) {
    CustomNavBar.setTab(tabIndex);
    Navigator.of(context).popUntil(
      (route) => route.settings.name == AppRoutes.mainShell || route.isFirst,
    );
  }

  void _openProjectOverview(BuildContext context, String projectId) {
    Navigator.of(
      context,
    ).pushNamed(AppRoutes.projectOverview, arguments: projectId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'My Tasks (Empty)', showBackButton: true),
            Expanded(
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
                    MyTasksEmptyHeroCard(
                      companyName: 'Acme Corp',
                      onExploreProjects: () => _navigateToShellTab(context, 1),
                      onViewCompleted: () => _navigateToShellTab(context, 2),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.lan_outlined,
                              size: 20,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              'Available Project Workspaces',
                              style: AppTextStyles.labelLg(),
                            ),
                          ],
                        ),
                        Text(
                          '2 Active',
                          style: AppTextStyles.dataMono(
                            fontSize: 11,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AvailableWorkspaceCard(
                      icon: Icons.smartphone,
                      title: 'SiteRelay Mobile v2.0',
                      unassignedLabel: '8 open unassigned tasks',
                      clusterIcon: Icons.tune,
                      clusterLabel: 'Sprint 42 triage',
                      onViewBoard: () =>
                          _openProjectOverview(context, 'prj-082'),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AvailableWorkspaceCard(
                      icon: Icons.cloud_sync_outlined,
                      title: 'Cloud Infrastructure Migration',
                      unassignedLabel: '3 open unassigned tasks',
                      clusterIcon: Icons.dns_outlined,
                      clusterLabel: 'East-Region Cluster',
                      onViewBoard: () =>
                          _openProjectOverview(context, 'prj-083'),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.tertiaryContainer.withValues(
                                alpha: 0.2,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.local_cafe_outlined,
                              size: 20,
                              color: AppColors.tertiary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Time for a coffee break?',
                                  style: AppTextStyles.labelMd(
                                    color: AppColors.onSurface,
                                  ),
                                ),
                                Text(
                                  'System latency is optimal at 42ms. Zero incidents reported.',
                                  style: AppTextStyles.bodySm(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
