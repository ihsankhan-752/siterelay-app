import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

class NoReportsEmptyCard extends StatelessWidget {
  final VoidCallback onReset;

  const NoReportsEmptyCard({super.key, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.assessment_outlined,
            size: 36,
            color: AppColors.outline,
          ),
          const SizedBox(height: AppSpacing.md),
          Text('No matching reports', style: AppTextStyles.headlineSm()),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Try clearing the status or project filters to inspect all progress checkpoints.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.md),
          TextButton(
            onPressed: onReset,
            child: Text(
              'Reset Filters',
              style: AppTextStyles.labelLg(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
