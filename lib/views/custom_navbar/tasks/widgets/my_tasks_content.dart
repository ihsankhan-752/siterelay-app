import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/auth_controller.dart';
import '../../../controllers/task_controller.dart';
import '../../../models/task_model.dart';
import 'my_tasks_widgets.dart';

/// Shared scrollable body for `MyTasksScreen` and the My Tasks view inside `AllTasksScreen`.
class MyTasksContent extends StatelessWidget {
  final VoidCallback onOpenEmptyState;

  const MyTasksContent({
    super.key,
    required this.onOpenEmptyState,
  });

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<TaskController>();
    final userName = context.select<AuthController, String>(
      (auth) => auth.currentUser?.fullName ?? 'Alex Morgan',
    );

    final todayTasks = controller.myTasksForBucket(TaskScheduleBucket.today);
    final upcomingTasks =
        controller.myTasksForBucket(TaskScheduleBucket.upcoming);
    final overdueTasks = controller.myTasksForBucket(TaskScheduleBucket.overdue);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyTasksProfileBanner(
          userName: userName,
          onNewTask: () =>
              Navigator.of(context).pushNamed(AppRoutes.createTask),
        ),
        const SizedBox(height: AppSpacing.xl),
        MyTasksSummaryGrid(
          assignedCount: controller.myAssignedCount,
          inProgressCount: controller.myInProgressCount,
          dueSoonCount: controller.myDueSoonCount,
          completedCount: controller.myCompletedCount,
        ),
        const SizedBox(height: AppSpacing.xl),
        MyTasksFocusAreaRow(
          activeArea: controller.focusAreaFilter,
          totalCount: controller.myTasks.length,
          onSelected: controller.setFocusAreaFilter,
        ),
        const SizedBox(height: AppSpacing.xl),
        if (controller.myTasks.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
            ),
            child: Column(
              children: [
                Text(
                  'No assigned tasks in this focus area',
                  style: AppTextStyles.headlineSm(),
                ),
                const SizedBox(height: AppSpacing.sm),
                TextButton(
                  onPressed: onOpenEmptyState,
                  child: Text(
                    'Preview My Tasks Empty State →',
                    style: AppTextStyles.labelLg(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          )
        else ...[
          if (todayTasks.isNotEmpty) ...[
            MyTaskGroupHeader(
              title: 'Today',
              badgeLabel:
                  '${todayTasks.length} ${todayTasks.length == 1 ? 'Task due' : 'Tasks due'}',
              badgeBg: AppColors.errorContainer,
              badgeFg: AppColors.onErrorContainer,
              dotColor: AppColors.error,
              trailingHint: 'Priority queue',
            ),
            const SizedBox(height: AppSpacing.md),
            ...todayTasks.map(
              (task) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: MyTaskItemCard(
                  task: task,
                  onToggleComplete: () => _handleToggle(context, controller, task),
                  onTap: () {
                    controller.selectTask(task.id);
                    Navigator.of(context).pushNamed(
                      AppRoutes.taskDetails,
                      arguments: task.id,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          if (upcomingTasks.isNotEmpty) ...[
            MyTaskGroupHeader(
              title: 'Upcoming',
              badgeLabel:
                  '${upcomingTasks.length} ${upcomingTasks.length == 1 ? 'Task' : 'Tasks'}',
              badgeBg: AppColors.surfaceContainerHigh,
              badgeFg: AppColors.onSurfaceVariant,
              trailingHint: 'Next 48–72h',
            ),
            const SizedBox(height: AppSpacing.md),
            ...upcomingTasks.map(
              (task) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: MyTaskItemCard(
                  task: task,
                  onToggleComplete: () => _handleToggle(context, controller, task),
                  onTap: () {
                    controller.selectTask(task.id);
                    Navigator.of(context).pushNamed(
                      AppRoutes.taskDetails,
                      arguments: task.id,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          if (overdueTasks.isNotEmpty) ...[
            MyTaskGroupHeader(
              title: 'Overdue',
              badgeLabel: 'Needs attention',
              badgeBg: AppColors.surfaceContainerHigh,
              badgeFg: AppColors.warning,
              badgeIcon: Icons.info_outline,
              trailingHint:
                  '${overdueTasks.length} ${overdueTasks.length == 1 ? 'item' : 'items'}',
            ),
            const SizedBox(height: AppSpacing.md),
            ...overdueTasks.map(
              (task) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: MyTaskItemCard(
                  task: task,
                  onToggleComplete: () => _handleToggle(context, controller, task),
                  onTap: () {
                    controller.selectTask(task.id);
                    Navigator.of(context).pushNamed(
                      AppRoutes.taskDetails,
                      arguments: task.id,
                    );
                  },
                ),
              ),
            ),
          ],
        ],
      ],
    );
  }

  void _handleToggle(
    BuildContext context,
    TaskController controller,
    TaskModel task,
  ) {
    final willComplete = !task.isCompleted;
    controller.toggleComplete(task.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            willComplete
                ? 'Task ${task.code} completed! Great work.'
                : 'Task ${task.code} reopened.',
          ),
          action: SnackBarAction(
            label: 'Undo',
            textColor: AppColors.primary,
            onPressed: () => controller.toggleComplete(task.id),
          ),
        ),
      );
  }
}
