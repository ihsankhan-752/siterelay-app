import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/project_controller.dart';
import '../../../models/project_model.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/buttons/primary_button.dart';

/// Top summary + 3-tile role mosaic + Add Member button matching `siterelay_project_members`.
class ProjectMemberStatsCard extends StatelessWidget {
  final ProjectModel project;
  final int managersCount;
  final int workersCount;
  final int clientsCount;
  final VoidCallback onAddMember;

  const ProjectMemberStatsCard({
    super.key,
    required this.project,
    required this.managersCount,
    required this.workersCount,
    required this.clientsCount,
    required this.onAddMember,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TEAM WORKSPACE',
                      style: AppTextStyles.labelSm(color: AppColors.primary)
                          .copyWith(letterSpacing: 0.8),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${project.name} • ${project.memberCount} Active Members',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyMd(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              const TelemetryStatusPill(
                label: 'Synced',
                dotColor: AppColors.tertiary,
                textColor: AppColors.tertiary,
                backgroundColor: AppColors.surfaceContainerHigh,
                useMonospace: false,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              _RoleStatTile(label: 'Managers', count: managersCount),
              const SizedBox(width: AppSpacing.xs),
              _RoleStatTile(label: 'Workers', count: workersCount),
              const SizedBox(width: AppSpacing.xs),
              _RoleStatTile(label: 'Clients', count: clientsCount),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          PrimaryButton(
            title: 'Add Member',
            leadingIcon: Icons.person_add_outlined,
            backgroundColor: AppColors.primaryContainer,
            foregroundColor: AppColors.onPrimaryContainer,
            height: AppSpacing.inputHeight,
            onPressed: onAddMember,
          ),
        ],
      ),
    );
  }
}

class _RoleStatTile extends StatelessWidget {
  final String label;
  final int count;

  const _RoleStatTile({required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTextStyles.labelSm(color: AppColors.onSurfaceVariant),
            ),
            const SizedBox(height: 2),
            Text(
              '$count',
              style: AppTextStyles.headlineSm(),
            ),
          ],
        ),
      ),
    );
  }
}

/// Horizontal scrollable role filter chips matching `siterelay_project_members`.
class ProjectMemberRoleFilterRow extends StatelessWidget {
  final ProjectMemberRoleFilter activeFilter;
  final int Function(ProjectMemberRoleFilter filter) countForFilter;
  final ValueChanged<ProjectMemberRoleFilter> onFilterChanged;

  const ProjectMemberRoleFilterRow({
    super.key,
    required this.activeFilter,
    required this.countForFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    const items = [
      (ProjectMemberRoleFilter.all, 'All'),
      (ProjectMemberRoleFilter.managers, 'Project Managers'),
      (ProjectMemberRoleFilter.workers, 'Workers'),
      (ProjectMemberRoleFilter.clients, 'Clients'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: items.map((entry) {
          final isSelected = activeFilter == entry.$1;
          final count = countForFilter(entry.$1);
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: Material(
              color: isSelected
                  ? AppColors.primaryContainer
                  : AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                onTap: () => onFilterChanged(entry.$1),
                child: SizedBox(
                  height: 34,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          entry.$2,
                          style: AppTextStyles.labelMd(
                            color: isSelected
                                ? AppColors.onPrimaryContainer
                                : AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.onPrimaryContainer
                                    .withValues(alpha: 0.2)
                                : AppColors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Text(
                            '$count',
                            style: AppTextStyles.labelSm(
                              color: isSelected
                                  ? AppColors.onPrimaryContainer
                                  : AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Project member list row card matching `siterelay_project_members`.
class ProjectMemberListCard extends StatelessWidget {
  final ProjectMemberPreviewModel member;
  final VoidCallback onTap;
  final VoidCallback onMoreTap;

  const ProjectMemberListCard({
    super.key,
    required this.member,
    required this.onTap,
    required this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    final (avatarBg, avatarFg, pillBg, pillFg) = switch (member.role) {
      ProjectMemberRole.admin => (
          member.isCurrentUser
              ? AppColors.secondaryContainer
              : AppColors.surfaceContainerHigh,
          member.isCurrentUser
              ? AppColors.onSecondaryContainer
              : AppColors.primary,
          AppColors.secondaryContainer,
          AppColors.onSecondaryContainer,
        ),
      ProjectMemberRole.worker => (
          AppColors.surfaceContainerHigh,
          AppColors.secondary,
          AppColors.surfaceContainerHighest,
          AppColors.secondaryFixed,
        ),
      ProjectMemberRole.client => (
          AppColors.tertiaryContainer,
          AppColors.onTertiaryContainer,
          AppColors.tertiaryContainer,
          AppColors.onTertiaryContainer,
        ),
    };

    return Material(
      color: AppColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: avatarBg,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          member.initials,
                          style: AppTextStyles.headlineSm(color: avatarFg),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: member.isSuspended
                                ? AppColors.errorSoft
                                : AppColors.tertiary,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.surfaceContainerLow,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                member.fullName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.headlineSm().copyWith(
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            if (member.isCurrentUser) ...[
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusDefault,
                                  ),
                                ),
                                child: Text(
                                  'YOU',
                                  style: AppTextStyles.labelSm(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          member.email,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: onMoreTap,
                    icon: const Icon(
                      Icons.more_vert,
                      size: 20,
                      color: AppColors.outline,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 36,
                      minHeight: 36,
                    ),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: pillBg,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusFull,
                          ),
                        ),
                        child: Text(
                          member.projectRoleTitle,
                          style: AppTextStyles.labelSm(color: pillFg),
                        ),
                      ),
                      if (member.isSuspended) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.errorContainer.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Text(
                            'Suspended',
                            style: AppTextStyles.labelSm(
                              color: AppColors.errorSoft,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (member.role == ProjectMemberRole.client)
                    Row(
                      children: [
                        const Icon(
                          Icons.visibility_outlined,
                          size: 16,
                          color: AppColors.tertiary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Read-only tasks',
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    )
                  else
                    Row(
                      children: [
                        Icon(
                          Icons.assignment_turned_in_outlined,
                          size: 16,
                          color: member.role == ProjectMemberRole.admin
                              ? AppColors.primary
                              : AppColors.secondary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '${member.assignedTasksCount} Tasks',
                          style: AppTextStyles.dataMono(
                            fontSize: 12,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
