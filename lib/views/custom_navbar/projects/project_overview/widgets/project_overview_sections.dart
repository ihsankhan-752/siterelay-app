import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/project_model.dart';
import '../../../../../widgets/avatars/stacked_avatar_group.dart';
import '../../../../../widgets/badges/telemetry_status_pill.dart';

class ProjectOverviewHeader extends StatelessWidget {
  final ProjectModel project;

  const ProjectOverviewHeader({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (project.status) {
      ProjectLifecycleStatus.active => AppColors.tertiary,
      ProjectLifecycleStatus.planning => AppColors.primary,
      ProjectLifecycleStatus.completed => AppColors.tertiary,
      ProjectLifecycleStatus.onHold => AppColors.errorSoft,
      ProjectLifecycleStatus.archived => AppColors.outline,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TelemetryStatusPill(
              label: project.statusLabel,
              dotColor: statusColor,
              textColor: statusColor,
              backgroundColor: statusColor.withValues(alpha: 0.14),
              useMonospace: false,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            ),
            Row(
              children: [
                Icon(Icons.hub_outlined, size: 16, color: statusColor),
                const SizedBox(width: 4),
                Text(
                  project.versionTag,
                  style: AppTextStyles.dataMono(
                    fontSize: 12,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Flexible(
              child: Text(project.name, style: AppTextStyles.headlineMd()),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.verified, size: 20, color: AppColors.primary),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          project.description,
          style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.date_range_outlined,
                size: 18,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  '${project.startDateLabel.split(',').first} → ${project.endDateLabel}',
                  style: AppTextStyles.dataMono(fontSize: 12),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  project.daysLeftLabel,
                  style: AppTextStyles.labelSm(color: AppColors.primary),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Horizontal quick section switcher tabs inside Project Overview.
class ProjectQuickTabRow extends StatelessWidget {
  final int activeTab;
  final int taskCount;
  final int memberCount;
  final ValueChanged<int> onTabSelected;

  const ProjectQuickTabRow({
    super.key,
    required this.activeTab,
    required this.taskCount,
    required this.memberCount,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final labels = [
      'Overview',
      'Tasks ($taskCount)',
      'Members ($memberCount)',
      'Activity',
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(labels.length, (index) {
          final isSelected = activeTab == index;
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: Material(
              color: isSelected
                  ? AppColors.primaryContainer
                  : AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                onTap: () => onTabSelected(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  child: Text(
                    labels[index],
                    style:
                        AppTextStyles.labelMd(
                          color: isSelected
                              ? AppColors.onPrimaryContainer
                              : AppColors.onSurfaceVariant,
                        ).copyWith(
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Sprint Velocity & Overall Progress card on Project Overview.
class ProjectVelocityCard extends StatelessWidget {
  final ProjectModel project;

  const ProjectVelocityCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final fraction = (project.progressPercent.clamp(0, 100)) / 100.0;
    final firstHalf = fraction.clamp(0.0, 0.72);
    final secondHalf = (fraction - firstHalf).clamp(0.0, 0.28);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.donut_large,
                    size: 20,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text('Sprint Velocity', style: AppTextStyles.labelLg()),
                ],
              ),
              TelemetryStatusPill(
                label: project.sprintLabel,
                dotColor: AppColors.tertiary,
                textColor: AppColors.tertiary,
                backgroundColor: AppColors.surfaceContainerHigh,
                useMonospace: false,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'Overall Progress',
                style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
              ),
              Text(
                '${project.progressPercent}%',
                style: AppTextStyles.dataMono(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            height: 12,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: Row(
              children: [
                if (firstHalf > 0)
                  Flexible(
                    flex: (firstHalf * 100).round().clamp(1, 100),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primaryContainer,
                        borderRadius: BorderRadius.horizontal(
                          left: const Radius.circular(AppSpacing.radiusFull),
                          right: secondHalf == 0
                              ? const Radius.circular(AppSpacing.radiusFull)
                              : Radius.zero,
                        ),
                      ),
                    ),
                  ),
                if (secondHalf > 0)
                  Flexible(
                    flex: (secondHalf * 100).round().clamp(1, 100),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.horizontal(
                          right: Radius.circular(AppSpacing.radiusFull),
                        ),
                      ),
                    ),
                  ),
                if (fraction < 1.0)
                  Spacer(flex: ((1.0 - fraction) * 100).round().clamp(1, 100)),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                project.phaseLabel,
                style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
              ),
              Text(
                project.milestoneNote,
                style: AppTextStyles.labelSm(color: AppColors.tertiary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Three-column Bento metrics grid on Project Overview (Tasks / Team / Target).
class ProjectMetricsBento extends StatelessWidget {
  final ProjectModel project;

  const ProjectMetricsBento({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'TASKS',
                        style: AppTextStyles.labelSm(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const Icon(
                        Icons.task_alt,
                        size: 16,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    '${project.totalTasks}',
                    style: AppTextStyles.headlineMd(),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.tertiary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusDefault,
                      ),
                    ),
                    child: Text(
                      '${project.doneTasks} Done',
                      style: AppTextStyles.labelSm(color: AppColors.tertiary),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusDefault,
                      ),
                    ),
                    child: Text(
                      '${project.pendingTasks} Pending',
                      style: AppTextStyles.labelSm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'TEAM',
                        style: AppTextStyles.labelSm(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const Icon(
                        Icons.group_outlined,
                        size: 16,
                        color: AppColors.secondary,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    '${project.memberCount}',
                    style: AppTextStyles.headlineMd(),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  StackedAvatarGroup(
                    initials: project.memberInitials,
                    extraBadge: project.extraMembersBadge.isNotEmpty
                        ? project.extraMembersBadge
                        : null,
                    avatarSize: 22,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'TARGET',
                        style: AppTextStyles.labelSm(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const Icon(
                        Icons.flag_outlined,
                        size: 16,
                        color: AppColors.tertiary,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    project.daysLeftLabel.replaceAll(' left', ''),
                    style: AppTextStyles.headlineMd(),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      const Icon(
                        Icons.check_circle,
                        size: 12,
                        color: AppColors.tertiary,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          'On cadence',
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.labelSm(
                            color: AppColors.tertiary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
