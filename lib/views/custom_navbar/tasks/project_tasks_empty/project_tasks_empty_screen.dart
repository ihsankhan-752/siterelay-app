import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/project_model.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import 'widgets/project_tasks_empty_widgets.dart';

class ProjectTasksEmptyScreen extends StatelessWidget {
  final String? projectId;

  const ProjectTasksEmptyScreen({super.key, this.projectId});

  ProjectModel? _resolveProject() {
    if (AppLists.projects.isEmpty) return null;
    if (projectId == null) return AppLists.projects.first;
    for (final project in AppLists.projects) {
      if (project.id == projectId) return project;
    }
    return AppLists.projects.first;
  }

  void _openCreateTask(BuildContext context, String? resolvedProjectId) {
    Navigator.of(
      context,
    ).pushNamed(AppRoutes.createTask, arguments: resolvedProjectId);
  }

  @override
  Widget build(BuildContext context) {
    final project = _resolveProject();
    final projectName = project?.name ?? 'SiteRelay Mobile v2.0';

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Project Tasks', showBackButton: true),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                Flexible(
                                  child: Text(
                                    projectName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.dataMono(fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              'Sprint 42',
                              style: AppTextStyles.labelSm(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.tertiaryContainer.withValues(
                                alpha: 0.25,
                              ),
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              '0 Tasks',
                              style: AppTextStyles.labelSm(
                                color: AppColors.tertiary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ProjectTasksEmptyCard(
                      onCreateTask: () => _openCreateTask(context, project?.id),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    ProjectTasksPlaybookSection(projectName: projectName),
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
