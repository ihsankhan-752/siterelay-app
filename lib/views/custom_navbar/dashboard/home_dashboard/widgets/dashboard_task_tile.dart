import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/dashboard_models.dart';

class DashboardTaskTile extends StatelessWidget {
  final DashboardTaskItem task;
  final VoidCallback onToggleComplete;

  const DashboardTaskTile({
    super.key,
    required this.task,
    required this.onToggleComplete,
  });

  @override
  Widget build(BuildContext context) {
    final (priorityLabel, priorityBg, priorityFg) = switch (task.priority) {
      DashboardTaskPriority.high => (
        'High',
        AppColors.errorContainer.withValues(alpha: 0.35),
        AppColors.errorSoft,
      ),
      DashboardTaskPriority.medium => (
        'Medium',
        AppColors.secondaryContainer.withValues(alpha: 0.5),
        AppColors.secondary,
      ),
      DashboardTaskPriority.urgent => (
        'Urgent',
        AppColors.errorContainer,
        AppColors.errorSoft,
      ),
    };

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onToggleComplete,
            child: AnimatedContainer(
              duration: AppSpacing.motionFast,
              width: 20,
              height: 20,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                color: task.isCompleted
                    ? AppColors.tertiary
                    : AppColors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: task.isCompleted
                  ? const Icon(
                      Icons.check,
                      size: 14,
                      color: AppColors.onTertiary,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        task.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style:
                            AppTextStyles.bodyMd(
                              color: task.isCompleted
                                  ? AppColors.onSurfaceVariant
                                  : AppColors.onSurface,
                            ).copyWith(
                              fontWeight: FontWeight.w500,
                              decoration: task.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: priorityBg,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                      ),
                      child: Text(
                        priorityLabel,
                        style: AppTextStyles.dataMono(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: priorityFg,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: AppSpacing.md,
                  runSpacing: 4,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          task.projectIcon,
                          size: 14,
                          color: task.projectAccentColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          task.projectName,
                          style: AppTextStyles.labelSm(
                            color: task.projectAccentColor,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          task.isDueUrgent
                              ? Icons.schedule
                              : Icons.calendar_today_outlined,
                          size: 13,
                          color: task.isDueUrgent
                              ? AppColors.errorSoft
                              : AppColors.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          task.dueLabel,
                          style: AppTextStyles.labelSm(
                            color: task.isDueUrgent
                                ? AppColors.errorSoft
                                : AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
