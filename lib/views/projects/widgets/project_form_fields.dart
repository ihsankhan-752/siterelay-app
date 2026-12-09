import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';

/// Shared multiline description field with live 300-char counter for Create/Edit Project.
class ProjectDescriptionField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final int maxLines;
  final String? helperNote;
  final Color? fillColor;

  const ProjectDescriptionField({
    super.key,
    required this.controller,
    this.onChanged,
    this.maxLines = 3,
    this.helperNote,
    this.fillColor,
  });

  @override
  Widget build(BuildContext context) {
    final len = controller.text.length;
    final nearLimit = len >= 280;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Project Description', style: AppTextStyles.labelLg()),
            Text(
              '$len / 300',
              style: AppTextStyles.dataMono(
                fontSize: 11,
                color: nearLimit
                    ? AppColors.errorSoft
                    : AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          maxLength: 300,
          maxLines: maxLines,
          onChanged: onChanged,
          style: AppTextStyles.bodyMd(),
          buildCounter: (_, {required currentLength, required isFocused, maxLength}) =>
              null,
          decoration: InputDecoration(
            hintText:
                'Briefly describe the project goals, milestones, and deliverables...',
            hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
            filled: true,
            fillColor: fillColor ?? AppColors.surfaceContainer,
            contentPadding: const EdgeInsets.all(AppSpacing.md),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              borderSide: BorderSide(
                color: AppColors.primary.withValues(alpha: 0.4),
              ),
            ),
          ),
        ),
        if (helperNote != null) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(
                Icons.info_outline,
                size: 14,
                color: AppColors.outline,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  helperNote!,
                  style: AppTextStyles.bodySm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Shared date selector field used for Start Date and Target End Date.
class ProjectDatePickerField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final bool iconLeading;
  final Color? fillColor;
  final VoidCallback onPickDate;
  final String? Function(String?)? validator;

  const ProjectDatePickerField({
    super.key,
    required this.label,
    required this.controller,
    required this.icon,
    this.iconLeading = true,
    this.fillColor,
    required this.onPickDate,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: AppTextStyles.labelMd(color: AppColors.onSurface),
            children: [
              TextSpan(text: '$label '),
              const TextSpan(
                text: '*',
                style: TextStyle(color: AppColors.primary),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          readOnly: true,
          validator: validator,
          onTap: onPickDate,
          style: AppTextStyles.bodySm(color: AppColors.onSurface).copyWith(
            fontSize: 13,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: fillColor ?? AppColors.surfaceContainer,
            prefixIcon: iconLeading
                ? Icon(icon, size: 18, color: AppColors.onSurfaceVariant)
                : null,
            suffixIcon: !iconLeading
                ? Icon(icon, size: 18, color: AppColors.outline)
                : null,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}

/// Helper formatting `DateTime` to `MMM dd, yyyy` without requiring intl.
String formatProjectDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final day = date.day.toString().padLeft(2, '0');
  return '${months[date.month - 1]} $day, ${date.year}';
}
