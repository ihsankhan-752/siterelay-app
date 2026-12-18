import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siterelay/controllers/company_controller.dart';

import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../models/dashboard_models.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import 'widgets/dashboard_metrics_grid.dart';
import 'widgets/dashboard_project_card.dart';
import 'widgets/dashboard_section_header.dart';
import 'widgets/dashboard_task_tile.dart';
import 'widgets/dashboard_tenant_header.dart';

class HomeDashboardScreen extends StatefulWidget {
  final VoidCallback? onViewAllTasksTap;
  final VoidCallback? onViewAllProjectsTap;

  const HomeDashboardScreen({
    super.key,
    this.onViewAllTasksTap,
    this.onViewAllProjectsTap,
  });

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  static const int _totalProjectsCount = 12;
  static const int _activeProjectsCount = 8;
  static const int _totalTasksCount = 48;
  static const int _baseCompletedTasksCount = 34;

  final List<DashboardTaskItem> _priorityTasks = List<DashboardTaskItem>.from(
    AppLists.dashboardPriorityTasks,
  );

  void _toggleTaskCompletion(int index) {
    setState(() {
      _priorityTasks[index] = _priorityTasks[index].copyWith(
        isCompleted: !_priorityTasks[index].isCompleted,
      );
    });
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<CompanyController>().getMyCompanies();
    });
  }

  @override
  Widget build(BuildContext context) {
    final companyController = context.watch<CompanyController>();

    final memberships = companyController.memberships;

    final company = memberships.isNotEmpty ? memberships.first.company : null;

    final completedTasksCount =
        _baseCompletedTasksCount +
        _priorityTasks.where((task) => task.isCompleted).length;
    final completionPercent = ((completedTasksCount / _totalTasksCount) * 100)
        .round();

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          AppTopBar(
            title: 'Home',
            showHubBadge: true,
            unreadNotificationCount: 2,
            onNotificationsTap: () {
              Navigator.of(context).pushNamed(AppRoutes.notifications);
            },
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
                  if (companyController.isLoading && company == null)
                    const Center(child: CircularProgressIndicator())
                  else if (company != null)
                    DashboardTenantHeader(
                      companyName: company.name,
                      companyInitials: company.name
                          .split(' ')
                          .where((word) => word.isNotEmpty)
                          .take(2)
                          .map((word) => word[0].toUpperCase())
                          .join(),
                      userFirstName: 'Alex',
                      onCompanyTap: () {
                        Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.companySelector);
                      },
                    )
                  else
                    const Text('No company found'),
                  const SizedBox(height: AppSpacing.xl),
                  DashboardMetricsGrid(
                    totalProjects: _totalProjectsCount,
                    activeProjects: _activeProjectsCount,
                    totalTasks: _totalTasksCount,
                    completedTasks: completedTasksCount,
                    completionPercent: completionPercent,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  DashboardSectionHeader(
                    title: 'My Tasks',
                    countBadge: _priorityTasks.length,
                    actionLabel: 'View All (6)',
                    onActionTap: widget.onViewAllTasksTap ?? () {},
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ...List.generate(
                    _priorityTasks.length,
                    (index) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: DashboardTaskTile(
                        task: _priorityTasks[index],
                        onToggleComplete: () => _toggleTaskCompletion(index),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  DashboardSectionHeader(
                    title: 'Recent Projects',
                    actionLabel: 'View All',
                    onActionTap: widget.onViewAllProjectsTap ?? () {},
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ...AppLists.dashboardRecentProjects.map(
                    (project) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: DashboardProjectCard(
                        project: project,
                        onTap: () {
                          Navigator.of(context).pushNamed(
                            AppRoutes.projectOverview,
                            arguments: project.id,
                          );
                        },
                      ),
                    ),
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
