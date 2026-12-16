import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/notification_model.dart';

class NotificationTagPill extends StatelessWidget {
  final String label;
  final NotificationType type;

  const NotificationTagPill({
    super.key,
    required this.label,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final bg = switch (type) {
      NotificationType.projectAdded =>
        AppColors.tertiary.withValues(alpha: 0.12),
      NotificationType.system => AppColors.surfaceContainerHighest,
      _ => AppColors.surfaceBright,
    };
    final fg = switch (type) {
      NotificationType.projectAdded ||
      NotificationType.system =>
        AppColors.tertiary,
      NotificationType.deadline => AppColors.secondary,
      _ => AppColors.onSurfaceVariant,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (type == NotificationType.system) ...[
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.only(right: 5),
              decoration: const BoxDecoration(
                color: AppColors.tertiary,
                shape: BoxShape.circle,
              ),
            ),
          ],
          Text(label, style: AppTextStyles.labelSm(color: fg)),
        ],
      ),
    );
  }
}
