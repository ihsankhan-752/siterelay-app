import 'package:flutter/material.dart';

import '../../../../../../constants/app_colors.dart';
import '../../../../../../constants/app_spacing.dart';
import '../../../../../../constants/app_text_styles.dart';

class EmptyProjectsMatchCardProjectMainScreen extends StatelessWidget {
  final bool hasTotalProjects;
  final VoidCallback onResetFilters;
  final VoidCallback onOpenEmptyShowcase;

  const EmptyProjectsMatchCardProjectMainScreen({
    super.key,
    required this.hasTotalProjects,
    required this.onResetFilters,
    required this.onOpenEmptyShowcase,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xxl,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.folder_off_outlined,
            size: 36,
            color: AppColors.outline,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            hasTotalProjects ? 'No Matching Projects' : 'No Active Projects',
            style: AppTextStyles.headlineSm(),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            hasTotalProjects
                ? 'Adjust your search query or lifecycle status filter.'
                : 'Preview the empty workspace setup or create a new project.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.md),
          TextButton(
            onPressed: hasTotalProjects ? onResetFilters : onOpenEmptyShowcase,
            child: Text(
              hasTotalProjects ? 'Reset Filters' : 'Open Empty State Guide',
              style: AppTextStyles.labelLg(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
