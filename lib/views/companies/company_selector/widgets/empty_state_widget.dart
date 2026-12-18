import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

Widget emptyStateWidget({
  required IconData icon,
  required String title,
  required String description,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
    child: Center(
      child: Column(
        children: [
          Icon(icon, size: 42, color: AppColors.outline),
          const SizedBox(height: AppSpacing.md),
          Text(title, style: AppTextStyles.bodyMd()),
          const SizedBox(height: AppSpacing.xs),
          Text(
            description,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm(),
          ),
        ],
      ),
    ),
  );
}
