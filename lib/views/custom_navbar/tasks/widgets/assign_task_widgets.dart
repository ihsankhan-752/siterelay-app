import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/project_model.dart';
import '../../../models/task_model.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';

/// Top context card on `siterelay_assign_task`.
class AssignTaskContextBanner extends StatelessWidget {
  final TaskModel task;

  const AssignTaskContextBanner({super.key, required this.task});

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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.terminal,
                      size: 13,
                      color: AppColors.onSecondaryContainer,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      task.code,
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: AppColors.onSecondaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
              const TelemetryStatusPill(
                label: 'Active Scope',
                dotColor: AppColors.tertiary,
                textColor: AppColors.onSurfaceVariant,
                backgroundColor: AppColors.surfaceContainerHigh,
                useMonospace: false,
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(task.title, style: AppTextStyles.headlineSm()),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                Icons.folder_open,
                size: 15,
                color: AppColors.primary,
              ),
              const SizedBox(width: 6),
              Text(
                task.projectName,
                style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.verified_user_outlined,
                  size: 16,
                  color: AppColors.primaryFixedDim,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Strict isolation: Only active project team members are eligible for triage & dispatch.',
                    style: AppTextStyles.labelSm(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Active handler banner showing current assignee or pending unassignment.
class CurrentAssigneeBanner extends StatelessWidget {
  final ProjectMemberPreviewModel? selectedMember;
  final bool isUnassigning;
  final bool hasOriginalAssignee;
  final VoidCallback onToggleUnassign;

  const CurrentAssigneeBanner({
    super.key,
    required this.selectedMember,
    required this.isUnassigning,
    required this.hasOriginalAssignee,
    required this.onToggleUnassign,
  });

  @override
  Widget build(BuildContext context) {
    final displayInitials =
        isUnassigning ? '--' : (selectedMember?.initials ?? '--');
    final displayName = isUnassigning
        ? 'Unassigned'
        : (selectedMember?.fullName ?? 'Unassigned');
    final displayDetails = isUnassigning
        ? 'Will be placed in ready pool for self-pickup'
        : selectedMember != null
            ? '${selectedMember!.email} • ${selectedMember!.projectRoleTitle}'
            : 'Select an eligible member below to assign';

    return AnimatedOpacity(
      duration: AppSpacing.motionFast,
      opacity: isUnassigning ? 0.65 : 1.0,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isUnassigning
                            ? AppColors.outline
                            : AppColors.tertiary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Active Handler',
                      style: AppTextStyles.labelMd(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                if (hasOriginalAssignee || selectedMember != null)
                  InkWell(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    onTap: onToggleUnassign,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: isUnassigning
                            ? AppColors.surfaceContainerHigh
                            : AppColors.errorContainer.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusLg,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isUnassigning ? Icons.undo : Icons.person_remove,
                            size: 14,
                            color: isUnassigning
                                ? AppColors.onSurface
                                : AppColors.errorSoft,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            isUnassigning ? 'Undo' : 'Unassign Task',
                            style: AppTextStyles.labelSm(
                              color: isUnassigning
                                  ? AppColors.onSurface
                                  : AppColors.errorSoft,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isUnassigning
                        ? AppColors.surfaceContainerHigh
                        : AppColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    displayInitials,
                    style: AppTextStyles.headlineSm(
                      color: isUnassigning
                          ? AppColors.outline
                          : AppColors.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(displayName, style: AppTextStyles.labelLg()),
                      Text(
                        displayDetails,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodySm(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Radio selection row for project members inside `AssignTaskScreen`.
class ProjectMemberDispatchTile extends StatelessWidget {
  final ProjectMemberPreviewModel member;
  final bool isSelected;
  final bool isCurrentlyAssigned;
  final VoidCallback? onTap;

  const ProjectMemberDispatchTile({
    super.key,
    required this.member,
    required this.isSelected,
    required this.isCurrentlyAssigned,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isClient = member.role == ProjectMemberRole.client;

    if (isClient) {
      return Opacity(
        opacity: 0.6,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.surfaceContainerHighest,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  member.initials,
                  style: AppTextStyles.labelLg(color: AppColors.outline),
                ),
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
                            style: AppTextStyles.labelLg(
                              color: AppColors.outline,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusDefault,
                            ),
                          ),
                          child: Text(
                            'CLIENT',
                            style: AppTextStyles.labelSm(
                              color: AppColors.outline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      member.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySm(color: AppColors.outline),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      size: 12,
                      color: AppColors.outline,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      'No Dispatch',
                      style: AppTextStyles.labelSm(color: AppColors.outline),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Material(
      color: isSelected
          ? AppColors.surfaceContainerHigh
          : AppColors.surfaceContainer,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryContainer
                      : AppColors.surfaceContainerHighest,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  member.initials,
                  style: AppTextStyles.labelLg(
                    color: isSelected
                        ? AppColors.onPrimaryContainer
                        : AppColors.secondary,
                  ),
                ),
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
                            member.isCurrentUser
                                ? '${member.fullName} (You)'
                                : member.fullName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelLg(),
                          ),
                        ),
                        if (member.isLead) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerLowest,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusDefault,
                              ),
                            ),
                            child: Text(
                              'Lead',
                              style: AppTextStyles.labelSm(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ] else if (isCurrentlyAssigned) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusDefault,
                              ),
                            ),
                            child: Text(
                              'ASSIGNED',
                              style: AppTextStyles.labelSm(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    Text(
                      '${member.email} • ${member.projectRoleTitle}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.14)
                      : AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
                ),
                child: Text(
                  '${member.assignedTasksCount} Active',
                  style: AppTextStyles.dataMono(
                    fontSize: 10,
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Container(
                width: 20,
                height: 20,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.surfaceContainerHigh,
                  shape: BoxShape.circle,
                ),
                child: isSelected
                    ? Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.onPrimary,
                          shape: BoxShape.circle,
                        ),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
