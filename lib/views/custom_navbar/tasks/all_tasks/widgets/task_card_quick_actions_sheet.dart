import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_routes.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/task_model.dart';
import '../../widgets/update_task_status_sheet.dart';

void showTaskCardQuickActionsSheet(
  BuildContext context,
  TaskModel task, {
  required ValueChanged<TaskStatus> onStatusChanged,
  required VoidCallback onToggleComplete,
}) {
  final navigator = Navigator.of(context);
  final messenger = ScaffoldMessenger.of(context);
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusXxl),
      ),
    ),
    builder: (sheetContext) => TaskCardQuickActionsSheet(
      task: task,
      onViewDetails: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.taskDetails, arguments: task.id);
      },
      onEditTask: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.editTask, arguments: task.id);
      },
      onAssignTask: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.assignTask, arguments: task.id);
      },
      onUpdateStatus: () {
        Navigator.of(sheetContext).pop();
        showUpdateTaskStatusModal(
          context,
          task,
          onStatusChanged: onStatusChanged,
        );
      },
      onToggleComplete: () {
        Navigator.of(sheetContext).pop();
        final wasCompleted = task.isCompleted;
        onToggleComplete();
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                wasCompleted
                    ? '${task.code} reopened'
                    : '${task.code} marked completed',
              ),
            ),
          );
      },
    ),
  );
}

class TaskCardQuickActionsSheet extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onViewDetails;
  final VoidCallback onEditTask;
  final VoidCallback onAssignTask;
  final VoidCallback onUpdateStatus;
  final VoidCallback onToggleComplete;

  const TaskCardQuickActionsSheet({
    super.key,
    required this.task,
    required this.onViewDetails,
    required this.onEditTask,
    required this.onAssignTask,
    required this.onUpdateStatus,
    required this.onToggleComplete,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.open_in_new, color: AppColors.primary),
              title: Text('Open Task Details', style: AppTextStyles.labelLg()),
              subtitle: Text(
                '${task.code} • ${task.projectName}',
                style: AppTextStyles.dataMono(
                  fontSize: 11,
                  color: AppColors.outline,
                ),
              ),
              onTap: onViewDetails,
            ),
            ListTile(
              leading: const Icon(
                Icons.edit_outlined,
                color: AppColors.primary,
              ),
              title: Text('Edit Task', style: AppTextStyles.labelLg()),
              onTap: onEditTask,
            ),
            ListTile(
              leading: const Icon(
                Icons.person_add_outlined,
                color: AppColors.secondary,
              ),
              title: Text('Assign Task', style: AppTextStyles.labelLg()),
              onTap: onAssignTask,
            ),
            ListTile(
              leading: const Icon(Icons.sync, color: AppColors.tertiary),
              title: Text('Update Status', style: AppTextStyles.labelLg()),
              onTap: onUpdateStatus,
            ),
            ListTile(
              leading: Icon(
                task.isCompleted
                    ? Icons.replay_outlined
                    : Icons.check_circle_outline,
                color: AppColors.tertiary,
              ),
              title: Text(
                task.isCompleted ? 'Reopen Task' : 'Mark Completed',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onToggleComplete,
            ),
          ],
        ),
      ),
    );
  }
}
