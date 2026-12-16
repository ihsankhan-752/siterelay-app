import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/task_model.dart';

class TaskAssigneeIndicator extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onAssignTap;

  const TaskAssigneeIndicator({
    super.key,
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
            Text(
              'You',
              style: AppTextStyles.labelSm(color: AppColors.onSurface),
            ),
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
                style: AppTextStyles.labelSm(color: AppColors.onSurfaceVariant),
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
