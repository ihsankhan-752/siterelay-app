import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/task_model.dart';
import '../../../../utils/lists/app_lists.dart';
import 'my_tasks_widgets.dart';

class MyTasksContent extends StatefulWidget {
  final VoidCallback onOpenEmptyState;

  const MyTasksContent({super.key, required this.onOpenEmptyState});

  @override
  State<MyTasksContent> createState() => _MyTasksContentState();
}

class _MyTasksContentState extends State<MyTasksContent> {
  final List<TaskModel> _tasks = List<TaskModel>.from(AppLists.tasks);
  String _focusAreaFilter = 'All Focus Areas';

  List<TaskModel> get _myTasks {
    return _tasks.where((task) {
      if (!task.isAssignedToCurrentUser) return false;
      if (_focusAreaFilter == 'All Focus Areas') return true;
      return task.focusAreaTag == _focusAreaFilter;
    }).toList();
  }

  List<TaskModel> _myTasksForBucket(TaskScheduleBucket bucket) {
    return _myTasks.where((task) => task.bucket == bucket).toList();
  }

  int get _myAssignedCount =>
      _tasks.where((t) => t.isAssignedToCurrentUser && !t.isCompleted).length;

  int get _myInProgressCount => _tasks
      .where(
        (t) => t.isAssignedToCurrentUser && t.status == TaskStatus.inProgress,
      )
      .length;

  int get _myDueSoonCount => _tasks
      .where(
        (t) =>
            t.isAssignedToCurrentUser &&
            !t.isCompleted &&
            (t.isDueUrgent || t.isOverdue),
      )
      .length;

  int get _myCompletedCount =>
      34 +
      _tasks.where((t) => t.isAssignedToCurrentUser && t.isCompleted).length;

  void _onFocusAreaSelected(String area) {
    setState(() => _focusAreaFilter = area);
  }

  void _openCreateTask() {
    Navigator.of(context).pushNamed(AppRoutes.createTask);
  }

  void _openTaskDetails(String taskId) {
    Navigator.of(context).pushNamed(AppRoutes.taskDetails, arguments: taskId);
  }

  void _toggleComplete(String taskId) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;
    final current = _tasks[index];
    setState(() {
      _tasks[index] = current.copyWith(
        status: current.isCompleted
            ? TaskStatus.inProgress
            : TaskStatus.completed,
      );
    });
  }

  void _handleToggle(TaskModel task) {
    final willComplete = !task.isCompleted;
    _toggleComplete(task.id);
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
            onPressed: () => _toggleComplete(task.id),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final myTasks = _myTasks;
    final todayTasks = _myTasksForBucket(TaskScheduleBucket.today);
    final upcomingTasks = _myTasksForBucket(TaskScheduleBucket.upcoming);
    final overdueTasks = _myTasksForBucket(TaskScheduleBucket.overdue);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyTasksProfileBanner(
          userName: 'Alex Morgan',
          onNewTask: _openCreateTask,
        ),
        const SizedBox(height: AppSpacing.xl),
        MyTasksSummaryGrid(
          assignedCount: _myAssignedCount,
          inProgressCount: _myInProgressCount,
          dueSoonCount: _myDueSoonCount,
          completedCount: _myCompletedCount,
        ),
        const SizedBox(height: AppSpacing.xl),
        MyTasksFocusAreaRow(
          activeArea: _focusAreaFilter,
          totalCount: myTasks.length,
          onSelected: _onFocusAreaSelected,
        ),
        const SizedBox(height: AppSpacing.xl),
        if (myTasks.isEmpty)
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
                  onPressed: widget.onOpenEmptyState,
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
                  onToggleComplete: () => _handleToggle(task),
                  onTap: () => _openTaskDetails(task.id),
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
                  onToggleComplete: () => _handleToggle(task),
                  onTap: () => _openTaskDetails(task.id),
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
                  onToggleComplete: () => _handleToggle(task),
                  onTap: () => _openTaskDetails(task.id),
                ),
              ),
            ),
          ],
        ],
      ],
    );
  }
}
