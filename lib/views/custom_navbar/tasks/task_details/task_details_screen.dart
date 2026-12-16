import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/task_model.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../widgets/buttons/secondary_button.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../widgets/task_status_and_priority_badges.dart';
import '../widgets/update_task_status_sheet.dart';
import 'widgets/task_details_sections.dart';

class TaskDetailsScreen extends StatefulWidget {
  final String? taskId;

  const TaskDetailsScreen({super.key, this.taskId});

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  TaskModel? _task;

  @override
  void initState() {
    super.initState();
    _task = _resolveInitialTask();
  }

  TaskModel? _resolveInitialTask() {
    if (AppLists.tasks.isEmpty) return null;
    if (widget.taskId == null) return AppLists.tasks.first;
    for (final task in AppLists.tasks) {
      if (task.id == widget.taskId) return task;
    }
    return AppLists.tasks.first;
  }

  void _handleStatusChanged(TaskStatus nextStatus) {
    setState(() {
      _task = _task?.copyWith(status: nextStatus);
    });
  }

  void _openProjectOverview(String projectId) {
    Navigator.of(
      context,
    ).pushNamed(AppRoutes.projectOverview, arguments: projectId);
  }

  void _openEditTask(String taskId) {
    Navigator.of(context).pushNamed(AppRoutes.editTask, arguments: taskId);
  }

  void _openAssignTask(String taskId) {
    Navigator.of(context).pushNamed(AppRoutes.assignTask, arguments: taskId);
  }

  void _showAuditTrailSyncedSnackBar(int count) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$count audit entries synchronized')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final task = _task;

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
            const AppTopBar(title: 'Task Details', showBackButton: true),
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
                      onProjectTap: () => _openProjectOverview(task.projectId),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    TaskAssignmentCard(
                      task: task,
                      onReassignTap: () => _openAssignTask(task.id),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    TaskActivityTrailCard(
                      entries: task.auditTrail,
                      onFullLogTap: () =>
                          _showAuditTrailSyncedSnackBar(task.auditTrail.length),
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
                    onPressed: () => showUpdateTaskStatusModal(
                      context,
                      task,
                      onStatusChanged: _handleStatusChanged,
                    ),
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
                          onPressed: () => _openEditTask(task.id),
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
                          onPressed: () => _openAssignTask(task.id),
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
