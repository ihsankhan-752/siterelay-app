import 'package:flutter/material.dart';

import '../../../../../../constants/app_colors.dart';
import '../../../../../../constants/app_spacing.dart';
import '../../../../../../constants/app_text_styles.dart';
import '../../../../../../models/project_model.dart';

class ProjectActivitySnapshotCardWidget extends StatelessWidget {
  final ProjectModel project;

  const ProjectActivitySnapshotCardWidget({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.history, size: 18, color: AppColors.primary),
              const SizedBox(width: AppSpacing.sm),
              Text('Recent Telemetry Events', style: AppTextStyles.labelLg()),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            '• ${project.leadName} updated sprint target (${project.milestoneNote})',
            style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '• Build tag ${project.versionTag} verified across staging nodes',
            style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '• ${project.doneTasks} of ${project.totalTasks} tasks closed in current cycle',
            style: AppTextStyles.bodyMd(color: AppColors.tertiary),
          ),
        ],
      ),
    );
  }
}
