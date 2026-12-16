import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/project_model.dart';

class ReportProjectPickerSheet extends StatelessWidget {
  final List<ProjectModel> projects;
  final String? selectedProjectId;
  final ValueChanged<String> onSelect;

  const ReportProjectPickerSheet({
    super.key,
    required this.projects,
    required this.selectedProjectId,
    required this.onSelect,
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
            Text('Select Project', style: AppTextStyles.headlineSm()),
            const SizedBox(height: AppSpacing.md),
            ...projects.map(
              (project) => ListTile(
                leading: const Icon(
                  Icons.folder_outlined,
                  color: AppColors.primary,
                ),
                title: Text(project.name, style: AppTextStyles.labelLg()),
                subtitle: Text(
                  project.sprintLabel,
                  style: AppTextStyles.bodySm(color: AppColors.outline),
                ),
                trailing: project.id == selectedProjectId
                    ? const Icon(Icons.check_circle, color: AppColors.tertiary)
                    : null,
                onTap: () => onSelect(project.id),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
