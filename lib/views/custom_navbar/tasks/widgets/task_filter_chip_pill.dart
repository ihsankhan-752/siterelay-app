import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

class TaskFilterChipPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool showCheck;
  final IconData? icon;
  final Color? dotColor;
  final Color? selectedColor;
  final Color? selectedTextColor;
  final VoidCallback onTap;

  const TaskFilterChipPill({
    super.key,
    required this.label,
    required this.isSelected,
    this.showCheck = false,
    this.icon,
    this.dotColor,
    this.selectedColor,
    this.selectedTextColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isSelected
        ? (selectedColor ?? AppColors.primaryContainer)
        : AppColors.surfaceContainerHigh;
    final fg = isSelected
        ? (selectedTextColor ?? AppColors.onPrimaryContainer)
        : AppColors.onSurfaceVariant;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isSelected && showCheck) ...[
                Icon(Icons.check, size: 14, color: fg),
                const SizedBox(width: 5),
              ] else if (icon != null) ...[
                Icon(icon, size: 14, color: fg),
                const SizedBox(width: 5),
              ] else if (dotColor != null) ...[
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: AppTextStyles.labelMd(color: fg).copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
