import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/project_model.dart';

class ProjectCardActionsSheetWidget extends StatelessWidget {
  final ProjectModel project;
  final VoidCallback onViewOverview;
  final VoidCallback onEditProject;
  final VoidCallback onArchiveProject;

  const ProjectCardActionsSheetWidget({
    super.key,
    required this.project,
    required this.onViewOverview,
    required this.onEditProject,
    required this.onArchiveProject,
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
                Icons.visibility_outlined,
                color: AppColors.primary,
              ),
              title: Text(
                'Open Project Overview',
                style: AppTextStyles.labelLg(),
              ),
              subtitle: Text(
                project.code,
                style: AppTextStyles.dataMono(
                  fontSize: 11,
                  color: AppColors.outline,
                ),
              ),
              onTap: onViewOverview,
            ),
            ListTile(
              leading: const Icon(
                Icons.edit_outlined,
                color: AppColors.secondary,
              ),
              title: Text(
                'Edit Project Details',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onEditProject,
            ),
            ListTile(
              leading: const Icon(
                Icons.archive_outlined,
                color: AppColors.errorSoft,
              ),
              title: Text(
                'Archive Project',
                style: AppTextStyles.labelLg(color: AppColors.errorSoft),
              ),
              onTap: onArchiveProject,
            ),
          ],
        ),
      ),
    );
  }
}
