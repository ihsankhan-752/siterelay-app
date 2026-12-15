import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/project_model.dart';

class ProjectOverviewTaskCard extends StatelessWidget {
  final ProjectTaskPreviewModel task;

  const ProjectOverviewTaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final codeColor = task.isDone
        ? AppColors.tertiary
        : task.isUrgent
        ? AppColors.errorSoft
        : AppColors.primary;

    final badgeBg = task.isDone
        ? AppColors.tertiaryContainer.withValues(alpha: 0.3)
        : task.isUrgent
        ? AppColors.errorSoft
        : AppColors.errorContainer.withValues(alpha: 0.4);
    final badgeFg = task.isDone
        ? AppColors.tertiary
        : task.isUrgent
        ? AppColors.onError
        : AppColors.errorSoft;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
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
                    Text(
                      task.code,
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: codeColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      task.title,
                      style: AppTextStyles.bodyMd().copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (task.isDone) ...[
                      Icon(Icons.done, size: 12, color: badgeFg),
                      const SizedBox(width: 3),
                    ],
                    Text(
                      task.priorityLabel,
                      style: AppTextStyles.labelSm(color: badgeFg),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (task.isDone)
                Row(
                  children: [
                    const Icon(
                      Icons.verified_outlined,
                      size: 14,
                      color: AppColors.tertiary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      task.statusLabel,
                      style: AppTextStyles.bodySm(color: AppColors.tertiary),
                    ),
                  ],
                )
              else if (task.isInReview)
                Row(
                  children: [
                    const Icon(
                      Icons.rate_review_outlined,
                      size: 15,
                      color: AppColors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      task.statusLabel,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        task.assigneeInitials,
                        style: AppTextStyles.labelSm(
                          color: AppColors.onPrimaryContainer,
                        ).copyWith(fontSize: 9, fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      task.assigneeName,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              Row(
                children: [
                  if (!task.isDone && !task.isInReview) ...[
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      task.statusLabel,
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: AppColors.secondary,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    task.dueLabel,
                    style: AppTextStyles.dataMono(
                      fontSize: 11,
                      color: task.isUrgent
                          ? AppColors.errorSoft
                          : AppColors.outline,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
