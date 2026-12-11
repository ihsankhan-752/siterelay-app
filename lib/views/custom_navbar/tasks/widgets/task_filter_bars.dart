import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/task_model.dart';

/// Horizontal task status filter row matching `siterelay_all_tasks`.
class TaskStatusFilterRow extends StatelessWidget {
  final TaskStatus? activeStatus;
  final int Function(TaskStatus? status) countForStatus;
  final ValueChanged<TaskStatus?> onStatusSelected;

  const TaskStatusFilterRow({
    super.key,
    required this.activeStatus,
    required this.countForStatus,
    required this.onStatusSelected,
  });

  @override
  Widget build(BuildContext context) {
    const items = [
      (null, 'All'),
      (TaskStatus.todo, 'To Do'),
      (TaskStatus.inProgress, 'In Progress'),
      (TaskStatus.review, 'Review'),
      (TaskStatus.completed, 'Completed'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: items.map((item) {
          final isSelected = activeStatus == item.$1;
          final count = countForStatus(item.$1);
          final isInProgressChip = item.$1 == TaskStatus.inProgress;

          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs + 2),
            child: Material(
              color: isSelected
                  ? AppColors.primary
                  : AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                onTap: () => onStatusSelected(item.$1),
                child: SizedBox(
                  height: 34,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.$2,
                          style: AppTextStyles.labelMd(
                            color: isSelected
                                ? AppColors.onPrimary
                                : AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.onPrimary.withValues(alpha: 0.2)
                                : isInProgressChip
                                    ? AppColors.secondaryContainer
                                    : AppColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Text(
                            '$count',
                            style: AppTextStyles.dataMono(
                              fontSize: 10,
                              color: isSelected
                                  ? AppColors.onPrimary
                                  : isInProgressChip
                                      ? AppColors.onSecondaryContainer
                                      : AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Horizontal task priority filter row matching `siterelay_all_tasks`.
class TaskPriorityFilterRow extends StatelessWidget {
  final TaskPriority? activePriority;
  final int Function(TaskPriority? priority) countForPriority;
  final ValueChanged<TaskPriority?> onPrioritySelected;

  const TaskPriorityFilterRow({
    super.key,
    required this.activePriority,
    required this.countForPriority,
    required this.onPrioritySelected,
  });

  @override
  Widget build(BuildContext context) {
    const items = [
      (null, 'All Priorities', null),
      (TaskPriority.urgent, 'Urgent', AppColors.error),
      (TaskPriority.high, 'High', AppColors.warning),
      (TaskPriority.medium, 'Medium', AppColors.primary),
      (TaskPriority.low, 'Low', AppColors.outline),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: items.map((entry) {
          final isSelected = activePriority == entry.$1;
          final dotColor = entry.$3;
          final count = entry.$1 == null ? null : countForPriority(entry.$1);

          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs + 2),
            child: Material(
              color: isSelected
                  ? AppColors.surfaceContainerHigh
                  : AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                onTap: () => onPrioritySelected(entry.$1),
                child: SizedBox(
                  height: 30,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (dotColor != null) ...[
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: dotColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Text(
                          entry.$2,
                          style: AppTextStyles.labelSm(
                            color: isSelected
                                ? AppColors.onSurface
                                : AppColors.onSurfaceVariant,
                          ),
                        ),
                        if (count != null) ...[
                          const SizedBox(width: 5),
                          Text(
                            '$count',
                            style: AppTextStyles.dataMono(
                              fontSize: 10,
                              color: AppColors.outline,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
