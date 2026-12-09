import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/project_controller.dart';
import '../../../controllers/task_controller.dart';
import '../../../models/task_model.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/task_details_sections.dart';
import '../widgets/task_status_and_priority_badges.dart';
import '../widgets/update_task_status_sheet.dart';

/// Detailed task telemetry, assignment, audit trail, and status actions (`siterelay_task_details`).
class TaskDetailsScreen extends StatelessWidget {
  final String? taskId;

  const TaskDetailsScreen({super.key, this.taskId});

  void _openStatusSheet(
    BuildContext context,
    TaskModel task,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.screenMargin,
            AppSpacing.lg,
            AppSpacing.screenMargin,
            AppSpacing.lg + MediaQuery.of(sheetContext).viewInsets.bottom,
          ),
          child: UpdateTaskStatusSheet(
            task: task,
            onSaved: () {
              Navigator.of(sheetContext).pop();
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(content: Text('${task.code} status updated')),
                );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<TaskController>();
    final task = (taskId != null ? controller.getById(taskId!) : null) ??
        controller.selectedTask;

    if (task == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Task Details', showBackButton: true),
              Expanded(child: Center(child: Text('Task record unavailable'))),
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
            const AppTopBar(
              title: 'Task Details',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusLg,
                                ),
                              ),
                              child: Text(
                                task.code,
                                style: AppTextStyles.dataMono(
                                  fontSize: 11,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            TaskPriorityBadge(priority: task.priority),
                          ],
                        ),
                        TaskStatusBadge(status: task.status, prominent: true),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TaskSpecCard(task: task),
                    const SizedBox(height: AppSpacing.lg),
                    TaskOverviewMetaCard(
                      task: task,
                      onProjectTap: () {
                        context
                            .read<ProjectController>()
                            .selectProject(task.projectId);
                        Navigator.of(context).pushNamed(
                          AppRoutes.projectOverview,
                          arguments: task.projectId,
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    TaskAssignmentCard(
                      task: task,
                      onReassignTap: () => Navigator.of(context).pushNamed(
                        AppRoutes.assignTask,
                        arguments: task.id,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    TaskActivityTrailCard(
                      entries: task.auditTrail,
                      onFullLogTap: () {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                '${task.auditTrail.length} audit entries synchronized',
                              ),
                            ),
                          );
                      },
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.md,
                AppSpacing.screenMargin,
                AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.94),
                border: Border(
                  top: BorderSide(
                    color: AppColors.outlineVariant.withValues(alpha: 0.2),
                  ),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PrimaryButton(
                    title: 'Change Status',
                    leadingIcon: Icons.play_circle_outline,
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.onPrimaryContainer,
                    height: AppSpacing.inputHeight,
                    onPressed: () => _openStatusSheet(context, task),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Expanded(
                        child: SecondaryButton(
                          title: 'Edit Task',
                          height: 40,
                          backgroundColor: AppColors.surfaceContainer,
                          foregroundColor: AppColors.onSurface,
                          leading: const Icon(
                            Icons.edit_outlined,
                            size: 17,
                            color: AppColors.primary,
                          ),
                          onPressed: () => Navigator.of(context).pushNamed(
                            AppRoutes.editTask,
                            arguments: task.id,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: SecondaryButton(
                          title: 'Assign Task',
                          height: 40,
                          backgroundColor: AppColors.surfaceContainer,
                          foregroundColor: AppColors.onSurface,
                          leading: const Icon(
                            Icons.person_add_outlined,
                            size: 17,
                            color: AppColors.tertiary,
                          ),
                          onPressed: () => Navigator.of(context).pushNamed(
                            AppRoutes.assignTask,
                            arguments: task.id,
                          ),
                        ),
                      ),
                    ],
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
