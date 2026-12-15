import 'package:flutter/material.dart';

import '../../../../../../constants/app_colors.dart';
import '../../../../../../constants/app_spacing.dart';
import '../../../../../../constants/app_text_styles.dart';

class ProjectFilterChip extends StatelessWidget {
  final String label;
  final int count;
  final Color inactiveCountColor;
  final bool isSelected;
  final VoidCallback onTap;

  const ProjectFilterChip({
    super.key,
    required this.label,
    required this.count,
    required this.inactiveCountColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isSelected
        ? AppColors.primaryContainer
        : AppColors.surfaceContainer;
    final fg = isSelected
        ? AppColors.onPrimaryContainer
        : AppColors.onSurfaceVariant;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primaryContainer.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: AppTextStyles.labelMd(color: fg).copyWith(
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.surfaceContainerLowest.withValues(alpha: 0.28)
                      : AppColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  '$count',
                  style: AppTextStyles.dataMono(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: isSelected
                        ? AppColors.onPrimaryContainer
                        : inactiveCountColor,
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
