import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../controllers/auth_controller.dart';
import '../../../../controllers/dashboard_controller.dart';
import '../../../../controllers/navigation_controller.dart';
import '../../../../controllers/notification_controller.dart';
import '../../../../controllers/project_controller.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../widgets/dashboard_activity_card.dart';
import '../widgets/dashboard_metrics_grid.dart';
import '../widgets/dashboard_project_card.dart';
import '../widgets/dashboard_section_header.dart';
import '../widgets/dashboard_task_tile.dart';
import '../widgets/dashboard_tenant_header.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboardController = context.watch<DashboardController>();
    final navController = context.read<NavigationController>();
    final unreadCount = context.select<NotificationController, int>(
      (controller) => controller.unreadCount,
    );
    final userFullName = context.select<AuthController, String>(
      (controller) => controller.currentUser?.fullName ?? 'Alex Morgan',
    );
    final firstName = userFullName.trim().split(' ').first;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          AppTopBar(
            title: 'Home',
            showHubBadge: true,
            unreadNotificationCount: unreadCount,
            onNotificationsTap: () {
              Navigator.of(context).pushNamed(AppRoutes.notifications);
            },
            onProfileTap: () => navController.setTab(3),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.md,
                AppSpacing.screenMargin,
                AppSpacing.xl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DashboardTenantHeader(
                    companyName: dashboardController.companyName,
                    companyInitials: dashboardController.companyInitials,
                    userFirstName: firstName,
                    onCompanyTap: () {
                      Navigator.of(
                        context,
                      ).pushNamed(AppRoutes.companySelector);
                    },
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  DashboardMetricsGrid(
                    totalProjects: dashboardController.totalProjectsCount,
                    activeProjects: dashboardController.activeProjectsCount,
                    totalTasks: dashboardController.totalTasksCount,
                    completedTasks: dashboardController.completedTasksCount,
                    completionPercent: dashboardController.completionPercent,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  DashboardSectionHeader(
                    title: 'My Tasks',
                    countBadge: dashboardController.priorityTasks.length,
                    actionLabel: 'View All (6)',
                    onActionTap: () => navController.setTab(2),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ...dashboardController.priorityTasks.map(
                    (task) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: DashboardTaskTile(
                        task: task,
                        onToggleComplete: () =>
                            dashboardController.toggleTaskCompletion(task.id),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  DashboardSectionHeader(
                    title: 'Recent Projects',
                    actionLabel: 'View All',
                    onActionTap: () => navController.setTab(1),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ...dashboardController.recentProjects.map(
                    (project) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: DashboardProjectCard(
                        project: project,
                        onTap: () {
                          final projectCtrl = context.read<ProjectController>();
                          final matched = projectCtrl.projects
                              .where((p) => p.name == project.name)
                              .firstOrNull;
                          if (matched != null) {
                            projectCtrl.selectProject(matched.id);
                          }
                          Navigator.of(context).pushNamed(
                            AppRoutes.projectOverview,
                            arguments: matched?.id,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const DashboardSectionHeader(
                    title: 'Recent Activity',
                    trailingIcon: Icons.history,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  DashboardActivityCard(
                    items: dashboardController.recentActivity,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
