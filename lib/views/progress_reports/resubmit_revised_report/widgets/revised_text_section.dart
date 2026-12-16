import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

class RevisedTextSection extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String badgeLabel;
  final int maxLines;
  final String? Function(String?)? validator;

  const RevisedTextSection({
    super.key,
    required this.controller,
    required this.label,
    required this.badgeLabel,
    required this.maxLines,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: AppTextStyles.labelMd(color: AppColors.onSurface)
                  .copyWith(fontWeight: FontWeight.w600),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.tertiaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
              child: Text(
                badgeLabel,
                style: AppTextStyles.labelSm(color: AppColors.tertiary),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: validator,
          style: AppTextStyles.bodyMd(),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.surfaceContainer,
            contentPadding: const EdgeInsets.all(AppSpacing.md),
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
