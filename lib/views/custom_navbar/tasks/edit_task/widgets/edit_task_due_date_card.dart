import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';

class EditTaskDueDateCard extends StatelessWidget {
  final String dateText;
  final bool hasDueDate;
  final VoidCallback onClear;
  final VoidCallback onPickDate;

  const EditTaskDueDateCard({
    super.key,
    required this.dateText,
    required this.hasDueDate,
    required this.onClear,
    required this.onPickDate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Target Due Date', style: AppTextStyles.labelLg()),
        const SizedBox(height: AppSpacing.xs),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.event_outlined,
                size: 20,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  dateText,
                  style: AppTextStyles.bodyMd(
                    color: hasDueDate ? AppColors.onSurface : AppColors.outline,
                  ),
                ),
              ),
              if (hasDueDate)
                TextButton(
                  onPressed: onClear,
                  style: TextButton.styleFrom(
                    minimumSize: const Size(0, 32),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  child: Text(
                    'Clear X',
                    style: AppTextStyles.labelSm(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              const SizedBox(width: 4),
              FilledButton.tonal(
                onPressed: onPickDate,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.surfaceContainerHigh,
                  foregroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  minimumSize: const Size(0, 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                ),
                child: Text(
                  'Change',
                  style: AppTextStyles.labelSm(color: AppColors.primary),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
