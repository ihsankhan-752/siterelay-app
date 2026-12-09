import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/task_model.dart';

/// Semantic status pill matching `siterelay_all_tasks` & `siterelay_task_details`.
class TaskStatusBadge extends StatelessWidget {
  final TaskStatus status;
  final bool prominent;

  const TaskStatusBadge({
    super.key,
    required this.status,
    this.prominent = false,
  });

  @override
  Widget build(BuildContext context) {
    final (bg, fg, dotColor, icon, label) = switch (status) {
      TaskStatus.todo => (
          AppColors.surfaceContainerHigh,
          AppColors.onSurfaceVariant,
          AppColors.outline,
          null,
          'To Do',
        ),
      TaskStatus.inProgress => (
          AppColors.secondaryContainer,
          AppColors.onSecondaryContainer,
          AppColors.primary,
          null,
          'In Progress',
        ),
      TaskStatus.review => (
          AppColors.primaryFixedDim.withValues(alpha: 0.2),
          AppColors.primaryFixedDim,
          null,
          Icons.visibility_outlined,
          'Review',
        ),
      TaskStatus.completed => (
          AppColors.tertiaryContainer.withValues(alpha: 0.3),
          AppColors.tertiary,
          null,
          Icons.check_circle_outline,
          'Completed',
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: prominent ? 12 : 8,
        vertical: prominent ? 5 : 3,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: prominent ? 15 : 13, color: fg),
            const SizedBox(width: 4),
          ] else if (status == TaskStatus.inProgress) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: AppTextStyles.labelSm(color: fg).copyWith(
              fontSize: prominent ? 12 : 10,
            ),
          ),
        ],
      ),
    );
  }
}

/// Semantic priority pill matching `siterelay_all_tasks` & `siterelay_task_details`.
class TaskPriorityBadge extends StatelessWidget {
  final TaskPriority priority;

  const TaskPriorityBadge({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    final (bg, fg, dotColor, label) = switch (priority) {
      TaskPriority.urgent => (
          AppColors.errorContainer.withValues(alpha: 0.4),
          AppColors.errorSoft,
          AppColors.error,
          'Urgent',
        ),
      TaskPriority.high => (
          AppColors.surfaceContainerHigh,
          AppColors.warning,
          AppColors.warning,
          'High',
        ),
      TaskPriority.medium => (
          AppColors.surfaceContainerHigh,
          AppColors.primaryFixedDim,
          AppColors.primary,
          'Medium',
        ),
      TaskPriority.low => (
          AppColors.surfaceContainerHigh,
          AppColors.outline,
          AppColors.outline,
          'Low',
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(label, style: AppTextStyles.labelSm(color: fg)),
        ],
      ),
    );
  }
}

/// Segmented All Tasks / My Tasks toggle + Create Task CTA matching `siterelay_all_tasks`.
class TasksSegmentedHeader extends StatelessWidget {
  final bool isMyTasksSelected;
  final int allTasksCount;
  final int myTasksCount;
  final VoidCallback onSelectAllTasks;
  final VoidCallback onSelectMyTasks;
  final VoidCallback onCreateTask;

  const TasksSegmentedHeader({
    super.key,
    required this.isMyTasksSelected,
    required this.allTasksCount,
    required this.myTasksCount,
    required this.onSelectAllTasks,
    required this.onSelectMyTasks,
    required this.onCreateTask,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _SegmentButton(
                    label: 'All Tasks',
                    count: allTasksCount,
                    isSelected: !isMyTasksSelected,
                    onTap: onSelectAllTasks,
                  ),
                ),
                Expanded(
                  child: _SegmentButton(
                    label: 'My Tasks',
                    count: myTasksCount,
                    isSelected: isMyTasksSelected,
                    onTap: onSelectMyTasks,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        SizedBox(
          height: 40,
          child: ElevatedButton.icon(
            onPressed: onCreateTask,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryContainer,
              foregroundColor: AppColors.onPrimaryContainer,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
            ),
            icon: const Icon(Icons.add, size: 18),
            label: Text(
              'Create Task',
              style: AppTextStyles.labelMd(
                color: AppColors.onPrimaryContainer,
              ).copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }
}

class _SegmentButton extends StatelessWidget {
  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  const _SegmentButton({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected
          ? AppColors.surfaceContainerHigh
          : AppColors.transparent,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelMd(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.16)
                      : AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  '$count',
                  style: AppTextStyles.dataMono(
                    fontSize: 10,
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
