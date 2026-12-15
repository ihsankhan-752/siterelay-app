import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siterelay/views/custom_navbar/projects/screens/project_overview/widgets/project_activity_snapshot_card_widget.dart';
import 'package:siterelay/views/custom_navbar/projects/screens/project_overview/widgets/project_overview_more_sheet_widget.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_routes.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../controllers/navigation_controller.dart';
import '../../../../../controllers/project_controller.dart';
import '../../../../../models/project_model.dart';
import '../../../../../widgets/buttons/primary_button.dart';
import '../../../../../widgets/buttons/secondary_button.dart';
import '../../../../../widgets/navigation/app_top_bar.dart';
import '../../widgets/project_overview_details.dart';
import '../../widgets/project_overview_sections.dart';

class ProjectOverviewScreen extends StatefulWidget {
  final String? projectId;

  const ProjectOverviewScreen({super.key, this.projectId});

  @override
  State<ProjectOverviewScreen> createState() => _ProjectOverviewScreenState();
}

class _ProjectOverviewScreenState extends State<ProjectOverviewScreen> {
  int _activeTab = 0;

  void _openOptionsSheet(BuildContext context, ProjectModel project) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => ProjectOverviewMoreSheetWidget(
        onEdit: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(
            context,
          ).pushNamed(AppRoutes.editProject, arguments: project.id);
        },
        onCreateNew: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(AppRoutes.createProject);
        },
        onPreviewEmpty: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(AppRoutes.projectEmpty);
        },
        onPreviewRestricted: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(
            context,
          ).pushNamed(AppRoutes.projectAccessRestricted, arguments: project.id);
        },
        onPreviewTasksEmpty: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(
            context,
          ).pushNamed(AppRoutes.projectTasksEmpty, arguments: project.id);
        },
        onOpenProgressReports: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(
            context,
          ).pushNamed(AppRoutes.progressReports, arguments: project.id);
        },
      ),
    );
  }

  void _goToTasksTab(BuildContext context, ProjectModel project) {
    if (project.totalTasks == 0) {
      Navigator.of(
        context,
      ).pushNamed(AppRoutes.projectTasksEmpty, arguments: project.id);
      return;
    }
    context.read<NavigationController>().setTab(2);
    Navigator.of(context).popUntil(
      (route) => route.settings.name == AppRoutes.mainShell || route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProjectController>();
    final project =
        (widget.projectId != null
            ? controller.getById(widget.projectId!)
            : null) ??
        controller.selectedProject;

    if (project == null) {
      return Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              const AppTopBar(title: 'Project Overview', showBackButton: true),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'No project selected',
                        style: AppTextStyles.headlineSm(),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextButton(
                        onPressed: () {
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(AppRoutes.projectEmpty);
                        },
                        child: Text(
                          'Open Empty State Guide',
                          style: AppTextStyles.labelLg(
                            color: AppColors.primary,
                          ),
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

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Project Overview',
              showBackButton: true,
              onMoreTap: () => _openOptionsSheet(context, project),
            ),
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
                    ProjectOverviewHeader(project: project),
                    const SizedBox(height: AppSpacing.xl),
                    ProjectQuickTabRow(
                      activeTab: _activeTab,
                      taskCount: project.totalTasks,
                      memberCount: project.memberCount,
                      onTabSelected: (index) =>
                          setState(() => _activeTab = index),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    if (_activeTab == 0) ...[
                      ProjectVelocityCard(project: project),
                      const SizedBox(height: AppSpacing.lg),
                      ProjectMetricsBento(project: project),
                      const SizedBox(height: AppSpacing.xl),
                      ProjectLeadershipCard(
                        project: project,
                        onMessageLead: () {
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Opening direct thread with ${project.leadName}...',
                                ),
                              ),
                            );
                        },
                      ),
                    ] else if (_activeTab == 1) ...[
                      ProjectRecentTasksSection(
                        tasks: project.recentTasks,
                        onViewAllTasks: () => _goToTasksTab(context, project),
                      ),
                    ] else if (_activeTab == 2) ...[
                      ProjectMembersPreviewSection(
                        memberCount: project.memberCount,
                        members: project.members,
                        onViewMembers: () {
                          Navigator.of(context).pushNamed(
                            AppRoutes.projectMembers,
                            arguments: project.id,
                          );
                        },
                      ),
                    ] else ...[
                      ProjectActivitySnapshotCardWidget(project: project),
                    ],
                    const SizedBox(height: AppSpacing.xl),
                    PrimaryButton(
                      title: 'View All Tasks',
                      leadingIcon: Icons.assignment_outlined,
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimaryContainer,
                      height: AppSpacing.inputHeight,
                      onPressed: () => _goToTasksTab(context, project),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    SecondaryButton(
                      title: 'Manage Project Members',
                      backgroundColor: AppColors.surfaceContainer,
                      foregroundColor: AppColors.onSurface,
                      leading: const Icon(
                        Icons.group_add_outlined,
                        size: 20,
                        color: AppColors.secondary,
                      ),
                      onPressed: () {
                        Navigator.of(context).pushNamed(
                          AppRoutes.projectMembers,
                          arguments: project.id,
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    SecondaryButton(
                      title: 'View Progress Reports',
                      backgroundColor: AppColors.surfaceContainer,
                      foregroundColor: AppColors.onSurface,
                      leading: const Icon(
                        Icons.assessment_outlined,
                        size: 20,
                        color: AppColors.tertiary,
                      ),
                      onPressed: () {
                        Navigator.of(context).pushNamed(
                          AppRoutes.progressReports,
                          arguments: project.id,
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: TextButton.icon(
                        onPressed: () {
                          Navigator.of(context).pushNamed(
                            AppRoutes.editProject,
                            arguments: project.id,
                          );
                        },
                        icon: const Icon(
                          Icons.edit_note,
                          size: 18,
                          color: AppColors.onSurfaceVariant,
                        ),
                        label: Text(
                          'Edit Project Details',
                          style: AppTextStyles.labelMd(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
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
