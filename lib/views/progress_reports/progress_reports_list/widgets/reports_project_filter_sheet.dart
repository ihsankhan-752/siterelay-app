import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/project_model.dart';

class ReportsProjectFilterSheet extends StatelessWidget {
  final List<ProjectModel> projects;
  final String? selectedProjectId;
  final ValueChanged<String?> onSelectProject;
  final VoidCallback onResetAll;

  const ReportsProjectFilterSheet({
    super.key,
    required this.projects,
    required this.selectedProjectId,
    required this.onSelectProject,
    required this.onResetAll,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Filter by Project', style: AppTextStyles.headlineSm()),
                TextButton(
                  onPressed: onResetAll,
                  child: Text(
                    'Reset All',
                    style: AppTextStyles.labelMd(color: AppColors.primary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            ListTile(
              leading: const Icon(Icons.layers_outlined, color: AppColors.primary),
              title: Text('All Projects', style: AppTextStyles.labelLg()),
              trailing: selectedProjectId == null
                  ? const Icon(Icons.check, color: AppColors.tertiary)
                  : null,
              onTap: () => onSelectProject(null),
            ),
            ...projects.map(
              (project) => ListTile(
                leading: const Icon(
                  Icons.folder_outlined,
                  color: AppColors.onSurfaceVariant,
                ),
                title: Text(project.name, style: AppTextStyles.labelLg()),
                trailing: selectedProjectId == project.id
                    ? const Icon(Icons.check, color: AppColors.tertiary)
                    : null,
                onTap: () => onSelectProject(project.id),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
