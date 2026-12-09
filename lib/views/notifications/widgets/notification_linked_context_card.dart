import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/notification_model.dart';

/// Sub-surface linked project & task bento card inside Notification Details.
class NotificationLinkedContextCard extends StatelessWidget {
  final NotificationModel notification;

  const NotificationLinkedContextCard({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    final projectName = notification.linkedProjectName;
    if (projectName == null) return const SizedBox.shrink();

    final isAtRisk = notification.linkedProjectStatus == 'At Risk';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.folder_open_outlined,
                size: 20,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.xs + 2),
              Expanded(
                child: Text(
                  projectName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelLg(),
                ),
              ),
              if (notification.linkedProjectStatus != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: (isAtRisk
                            ? AppColors.errorContainer
                            : AppColors.tertiaryContainer)
                        .withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: isAtRisk
                              ? AppColors.errorSoft
                              : AppColors.tertiary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        notification.linkedProjectStatus!,
                        style: AppTextStyles.labelSm(
                          color: isAtRisk
                              ? AppColors.errorSoft
                              : AppColors.tertiary,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          if (notification.linkedTaskTitle != null) ...[
            const SizedBox(height: AppSpacing.md),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.task_alt,
                            size: 16,
                            color: AppColors.outline,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            notification.linkedTaskCode ?? 'TASK',
                            style: AppTextStyles.dataMono(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      if (notification.linkedTaskPriority != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.errorContainer.withValues(
                              alpha: 0.25,
                            ),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Text(
                            notification.linkedTaskPriority!,
                            style: AppTextStyles.labelSm(
                              color: AppColors.errorSoft,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    notification.linkedTaskTitle!,
                    style: AppTextStyles.bodyMd().copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      if (notification.linkedTaskDueDate != null)
                        Expanded(
                          child: _MetadataColumn(
                            label: 'Due Date',
                            icon: Icons.calendar_today_outlined,
                            value: notification.linkedTaskDueDate!,
                          ),
                        ),
                      if (notification.linkedTaskEffort != null)
                        Expanded(
                          child: _MetadataColumn(
                            label: 'Estimated Effort',
                            icon: Icons.bolt,
                            value: notification.linkedTaskEffort!,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MetadataColumn extends StatelessWidget {
  final String label;
  final IconData icon;
  final String value;

  const _MetadataColumn({
    required this.label,
    required this.icon,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.labelSm(color: AppColors.outline)),
        const SizedBox(height: 3),
        Row(
          children: [
            Icon(icon, size: 13, color: AppColors.outline),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                value,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodySm(color: AppColors.onSurface),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
