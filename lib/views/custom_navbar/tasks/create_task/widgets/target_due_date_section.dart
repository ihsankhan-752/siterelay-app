import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';

class TargetDueDateSection extends StatelessWidget {
  final String dateLabel;
  final bool hasSelection;
  final String selectedPreset;
  final VoidCallback onPickDate;
  final void Function(String preset, int daysAhead) onSelectPreset;

  const TargetDueDateSection({
    super.key,
    required this.dateLabel,
    required this.hasSelection,
    required this.selectedPreset,
    required this.onPickDate,
    required this.onSelectPreset,
  });

  @override
  Widget build(BuildContext context) {
    const presets = [('Tomorrow', 1), ('End of sprint', 5), ('Next week', 7)];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Target Due Date (Optional)', style: AppTextStyles.labelLg()),
        const SizedBox(height: AppSpacing.xs),
        Material(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: onPickDate,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 14,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 19,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      dateLabel,
                      style: AppTextStyles.bodyMd(
                        color: hasSelection
                            ? AppColors.onSurface
                            : AppColors.outline,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: AppColors.outline,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: presets.map((preset) {
            final isSelected = hasSelection && selectedPreset == preset.$1;
            return ChoiceChip(
              label: Text(
                preset.$1,
                style: AppTextStyles.labelSm(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.onSurfaceVariant,
                ),
              ),
              selected: isSelected,
              showCheckmark: false,
              backgroundColor: AppColors.surfaceContainer,
              selectedColor: AppColors.primaryContainer.withValues(alpha: 0.25),
              side: BorderSide(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.outlineVariant.withValues(alpha: 0.3),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              onSelected: (_) => onSelectPreset(preset.$1, preset.$2),
            );
          }).toList(),
        ),
      ],
    );
  }
}
