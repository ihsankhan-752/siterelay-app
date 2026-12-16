import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../widgets/buttons/primary_button.dart';
import 'project_tasks_playbook_tile.dart';

class ProjectTasksEmptyCard extends StatelessWidget {
  final VoidCallback onCreateTask;

  const ProjectTasksEmptyCard({super.key, required this.onCreateTask});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          SizedBox(
            width: 112,
            height: 112,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 112,
                  height: 112,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh.withValues(
                      alpha: 0.6,
                    ),
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 96,
                  height: 96,
                  decoration: const BoxDecoration(
                    color: AppColors.surfaceContainerHighest,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.assignment_turned_in_outlined,
                        size: 34,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 8,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: AppColors.tertiaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.done_all,
                      size: 14,
                      color: AppColors.onTertiaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text('No Tasks Yet', style: AppTextStyles.headlineMd()),
          const SizedBox(height: AppSpacing.xs),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 280),
            child: Text(
              'Start organizing your project by creating its first task. Assign members, define priorities, and monitor burndown velocity in real time.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          PrimaryButton(
            title: 'Create Task',
            leadingIcon: Icons.add,
            height: AppSpacing.inputHeight,
            onPressed: onCreateTask,
          ),
        ],
      ),
    );
  }
}

/// Sprint Playbook onboarding cards shown on `siterelay_project_tasks_empty`.
class ProjectTasksPlaybookSection extends StatelessWidget {
  final String projectName;

  const ProjectTasksPlaybookSection({super.key, required this.projectName});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'SPRINT PLAYBOOK',
                style: AppTextStyles.labelMd(
                  color: AppColors.onSurfaceVariant,
                ).copyWith(letterSpacing: 0.8),
              ),
              Text(
                'v2.0-SOP',
                style: AppTextStyles.dataMono(
                  fontSize: 11,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        const ProjectTasksPlaybookTile(
          icon: Icons.sync_alt,
          iconColor: AppColors.primary,
          title: 'Task Lifecycle Flow',
          tag: 'Telemetry',
          subtitle:
              'Tasks progress through To Do → In Progress → Review → Completed with automated burndown calculations.',
        ),
        const SizedBox(height: AppSpacing.sm),
        ProjectTasksPlaybookTile(
          icon: Icons.qr_code_2,
          iconColor: AppColors.secondary,
          title: 'Isolated Team Assignment',
          tag: 'RBAC',
          subtitle:
              'Only verified collaborators assigned to $projectName are eligible for direct task ownership.',
        ),
        const SizedBox(height: AppSpacing.sm),
        const ProjectTasksPlaybookTile(
          icon: Icons.notification_important_outlined,
          iconColor: AppColors.errorSoft,
          title: 'Triage SLA & Priority',
          tag: 'Incident SLA',
          subtitle:
              'Tag tasks with Urgent, High, Medium, or Low priority vectors to notify duty leads instantly.',
        ),
      ],
    );
  }
}
