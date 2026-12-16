import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/task_model.dart';

class TaskAuditEntryRow extends StatelessWidget {
  final TaskAuditEntry entry;

  const TaskAuditEntryRow({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    final (icon, iconBg, iconFg) = switch (entry.kind) {
      'commit' => (
        Icons.commit,
        AppColors.primaryContainer.withValues(alpha: 0.2),
        AppColors.primary,
      ),
      'status' => (
        Icons.motion_photos_on_outlined,
        AppColors.secondaryContainer.withValues(alpha: 0.35),
        AppColors.onSecondaryContainer,
      ),
      _ => (
        Icons.person_add_outlined,
        AppColors.surfaceContainerHigh,
        AppColors.onSurfaceVariant,
      ),
    };

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
          child: Icon(icon, size: 17, color: iconFg),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      entry.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelMd(color: AppColors.onSurface),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    entry.timeAgo,
                    style: AppTextStyles.labelSm(color: AppColors.outline),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                entry.description,
                style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
