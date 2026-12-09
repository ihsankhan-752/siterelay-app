import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';

/// Section header shared across My Tasks, Recent Projects, and Recent Activity.
class DashboardSectionHeader extends StatelessWidget {
  final String title;
  final int? countBadge;
  final String? actionLabel;
  final VoidCallback? onActionTap;
  final IconData? trailingIcon;

  const DashboardSectionHeader({
    super.key,
    required this.title,
    this.countBadge,
    this.actionLabel,
    this.onActionTap,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(title, style: AppTextStyles.headlineSm()),
            if (countBadge != null) ...[
              const SizedBox(width: 6),
              Container(
                width: 20,
                height: 20,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.surfaceContainerHighest,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$countBadge',
                  style: AppTextStyles.dataMono(
                    fontSize: 10,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ],
        ),
        if (actionLabel != null && onActionTap != null)
          InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            onTap: onActionTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    actionLabel!,
                    style: AppTextStyles.labelMd(color: AppColors.primary),
                  ),
                  const SizedBox(width: 2),
                  const Icon(
                    Icons.arrow_forward,
                    size: 15,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),
          )
        else if (trailingIcon != null)
          Icon(trailingIcon, size: 18, color: AppColors.outline),
      ],
    );
  }
}
