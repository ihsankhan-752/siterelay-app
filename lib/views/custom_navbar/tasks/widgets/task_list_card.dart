import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/task_model.dart';
import 'task_status_and_priority_badges.dart';

/// Task card item displayed in `AllTasksScreen` matching `siterelay_all_tasks`.
class AllTaskListCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onTap;
  final VoidCallback onMoreTap;
  final VoidCallback onAssignTap;

  const AllTaskListCard({
    super.key,
    required this.task,
    required this.onTap,
    required this.onMoreTap,
    required this.onAssignTap,
  });

  @override
  Widget build(BuildContext context) {
    final codeColor = task.isCompleted
        ? AppColors.outline
        : task.priority == TaskPriority.urgent
            ? AppColors.errorSoft
            : AppColors.primary;

    return Opacity(
      opacity: task.isCompleted ? 0.85 : 1.0,
      child: Material(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                task.code,
                                style: AppTextStyles.dataMono(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: codeColor,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                ),
                                child: Text(
                                  '•',
                                  style: AppTextStyles.labelSm(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  task.projectName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.labelSm(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            task.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.headlineSm().copyWith(
                              fontSize: 16,
                              decoration: task.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                              decorationColor: AppColors.outline,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: onMoreTap,
                      icon: const Icon(
                        Icons.more_vert,
                        size: 20,
                        color: AppColors.onSurfaceVariant,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        TaskStatusBadge(status: task.status),
                        TaskPriorityBadge(priority: task.priority),
                      ],
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            task.isDueUrgent
                                ? Icons.priority_high
                                : task.isCompleted
                                    ? Icons.done_all
                                    : Icons.schedule,
                            size: 14,
                            color: task.isDueUrgent
                                ? AppColors.warning
                                : AppColors.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              task.dueLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.labelSm(
                                color: task.isDueUrgent
                                    ? AppColors.warning
                                    : AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          _AssigneeIndicator(
                            task: task,
                            onAssignTap: onAssignTap,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AssigneeIndicator extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onAssignTap;

  const _AssigneeIndicator({
    required this.task,
    required this.onAssignTap,
  });

  @override
  Widget build(BuildContext context) {
    if (task.isAssignedToCurrentUser) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: AppColors.tertiary,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 5),
            Text('You', style: AppTextStyles.labelSm(color: AppColors.onSurface)),
          ],
        ),
      );
    }

    if (task.isUnassigned) {
      return InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        onTap: onAssignTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.person_add_outlined,
                size: 13,
                color: AppColors.onSurfaceVariant,
              ),
              const SizedBox(width: 4),
              Text(
                'Assign',
                style: AppTextStyles.labelSm(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        shape: BoxShape.circle,
      ),
      child: Text(
        task.assigneeInitials ?? '?',
        style: AppTextStyles.labelSm(color: AppColors.onSurface),
      ),
    );
  }
}
