import 'package:flutter/material.dart';

import '../../../../../../constants/app_colors.dart';
import '../../../../../../constants/app_spacing.dart';
import '../../../../../../constants/app_text_styles.dart';

class ProjectOverviewMoreSheetWidget extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onCreateNew;
  final VoidCallback onPreviewEmpty;
  final VoidCallback onPreviewRestricted;
  final VoidCallback onPreviewTasksEmpty;
  final VoidCallback onOpenProgressReports;

  const ProjectOverviewMoreSheetWidget({
    super.key,
    required this.onEdit,
    required this.onCreateNew,
    required this.onPreviewEmpty,
    required this.onPreviewRestricted,
    required this.onPreviewTasksEmpty,
    required this.onOpenProgressReports,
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
                Icons.edit_outlined,
                color: AppColors.primary,
              ),
              title: Text(
                'Edit Project Details',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onEdit,
            ),
            ListTile(
              leading: const Icon(
                Icons.add_circle_outline,
                color: AppColors.secondary,
              ),
              title: Text('Create New Project', style: AppTextStyles.labelLg()),
              onTap: onCreateNew,
            ),
            ListTile(
              leading: const Icon(
                Icons.layers_clear_outlined,
                color: AppColors.tertiary,
              ),
              title: Text(
                'Preview Empty Project State',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewEmpty,
            ),
            ListTile(
              leading: const Icon(
                Icons.playlist_remove_outlined,
                color: AppColors.primaryFixedDim,
              ),
              title: Text(
                'Preview Empty Project Tasks',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewTasksEmpty,
            ),
            ListTile(
              leading: const Icon(
                Icons.assessment_outlined,
                color: AppColors.tertiary,
              ),
              title: Text('Progress Reports', style: AppTextStyles.labelLg()),
              onTap: onOpenProgressReports,
            ),
            ListTile(
              leading: const Icon(
                Icons.lock_outline,
                color: AppColors.errorSoft,
              ),
              title: Text(
                'Preview Access Restricted',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewRestricted,
            ),
          ],
        ),
      ),
    );
  }
}
