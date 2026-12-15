import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';

class ProjectsOptionsSheetWidget extends StatelessWidget {
  final VoidCallback onCreateProject;
  final VoidCallback onOpenProgressReports;
  final VoidCallback onPreviewEmptyState;
  final VoidCallback onResetFilters;

  const ProjectsOptionsSheetWidget({
    super.key,
    required this.onCreateProject,
    required this.onOpenProgressReports,
    required this.onPreviewEmptyState,
    required this.onResetFilters,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.add_circle_outline,
                color: AppColors.primary,
              ),
              title: Text('Create New Project', style: AppTextStyles.labelLg()),
              onTap: onCreateProject,
            ),
            ListTile(
              leading: const Icon(
                Icons.assessment_outlined,
                color: AppColors.tertiary,
              ),
              title: Text(
                'View Progress Reports',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onOpenProgressReports,
            ),
            ListTile(
              leading: const Icon(
                Icons.layers_clear_outlined,
                color: AppColors.tertiary,
              ),
              title: Text(
                'Preview Project Empty State',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewEmptyState,
            ),
            ListTile(
              leading: const Icon(
                Icons.filter_alt_off_outlined,
                color: AppColors.secondary,
              ),
              title: Text(
                'Reset Search & Filters',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onResetFilters,
            ),
          ],
        ),
      ),
    );
  }
}
