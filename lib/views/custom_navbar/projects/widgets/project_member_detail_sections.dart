import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/project_model.dart';
import '../../../../widgets/buttons/primary_button.dart';

class ProjectMemberProfileCard extends StatelessWidget {
  final ProjectMemberPreviewModel member;
  final VoidCallback onCopyEmail;

  const ProjectMemberProfileCard({
    super.key,
    required this.member,
    required this.onCopyEmail,
  });

  @override
  Widget build(BuildContext context) {
    final isSuspended = member.isSuspended;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.secondaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      member.initials,
                      style: AppTextStyles.headlineSm(
                        color: AppColors.onSecondaryContainer,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 16,
                      height: 16,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSuspended
                            ? AppColors.errorSoft
                            : AppColors.tertiary,
                        shape: BoxShape.circle,
                      ),
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.surfaceContainerLowest,
                          shape: BoxShape.circle,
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
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppSpacing.sm,
                      runSpacing: 4,
                      children: [
                        Text(
                          member.fullName,
                          style: AppTextStyles.headlineSm(),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Text(
                            member.projectRoleTitle.toUpperCase(),
                            style: AppTextStyles.labelSm(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    InkWell(
                      onTap: onCopyEmail,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusDefault,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              member.email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.bodySm(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.content_copy,
                            size: 15,
                            color: AppColors.outline,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isSuspended
                                ? AppColors.errorSoft
                                : AppColors.tertiary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          isSuspended
                              ? 'Project Access Suspended'
                              : 'Active in Project',
                          style: AppTextStyles.labelMd(
                            color: isSuspended
                                ? AppColors.errorSoft
                                : AppColors.tertiary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.verified_user_outlined,
                  size: 16,
                  color: AppColors.outline,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    member.addedByNote,
                    style: AppTextStyles.bodySm(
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

/// 2-column operational contribution Bento grid on Project Member Details.
class ProjectMemberStatsGrid extends StatelessWidget {
  final ProjectMemberPreviewModel member;

  const ProjectMemberStatsGrid({super.key, required this.member});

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
                color: AppColors.surfaceContainerLow,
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
                        'Assigned Tasks',
                        style: AppTextStyles.labelMd(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const Icon(
                        Icons.assignment_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${member.assignedTasksCount}',
                    style: AppTextStyles.dataMono(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusDefault,
                          ),
                        ),
                        child: Text(
                          '${member.inProgressTasksCount} in-prog',
                          style: AppTextStyles.labelSm(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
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
                          '${member.doneTasksCount} done',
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
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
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
                        'Story Points',
                        style: AppTextStyles.labelMd(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const Icon(
                        Icons.speed,
                        size: 18,
                        color: AppColors.tertiary,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${member.storyPoints}',
                    style: AppTextStyles.dataMono(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      const Icon(
                        Icons.trending_up,
                        size: 14,
                        color: AppColors.tertiary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${member.onTimePercent}%',
                        style: AppTextStyles.labelSm(color: AppColors.tertiary),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'on-time',
                        style: AppTextStyles.labelSm(
                          color: AppColors.onSurfaceVariant,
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

/// Recent project activity card on `siterelay_project_member_details`.
class ProjectMemberActivityCard extends StatelessWidget {
  final VoidCallback onViewAll;

  const ProjectMemberActivityCard({super.key, required this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.history, size: 18, color: AppColors.primary),
                  const SizedBox(width: 6),
                  Text(
                    'Recent Project Activity',
                    style: AppTextStyles.labelLg(),
                  ),
                ],
              ),
              InkWell(
                onTap: onViewAll,
                child: Text(
                  'View All',
                  style: AppTextStyles.labelSm(color: AppColors.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const _MemberActivityRow(
            icon: Icons.check,
            iconColor: AppColors.tertiary,
            title: 'Completed PR-204: Telemetry Vector Schema',
            timeAgo: '4h ago',
            repoTag: 'telemetry-core',
          ),
          const SizedBox(height: AppSpacing.sm),
          const _MemberActivityRow(
            icon: Icons.play_arrow,
            iconColor: AppColors.primary,
            title: 'Started SR-103: Flutter State Management',
            timeAgo: 'Yesterday',
            repoTag: 'mobile-client',
          ),
        ],
      ),
    );
  }
}

class _MemberActivityRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String timeAgo;
  final String repoTag;

  const _MemberActivityRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.timeAgo,
    required this.repoTag,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: iconColor),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelMd(color: AppColors.onSurface),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(
                      Icons.schedule,
                      size: 12,
                      color: AppColors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      timeAgo,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      ' • ',
                      style: AppTextStyles.bodySm(color: AppColors.outline),
                    ),
                    Text(
                      repoTag,
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Authorized Project Governance cards on `siterelay_project_member_details`.
class ProjectMemberGovernanceSection extends StatelessWidget {
  final ProjectModel project;
  final ProjectMemberPreviewModel member;
  final VoidCallback onChangeRole;
  final VoidCallback onToggleSuspend;
  final VoidCallback onRemove;

  const ProjectMemberGovernanceSection({
    super.key,
    required this.project,
    required this.member,
    required this.onChangeRole,
    required this.onToggleSuspend,
    required this.onRemove,
  });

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
                'PROJECT GOVERNANCE',
                style: AppTextStyles.labelSm(
                  color: AppColors.outline,
                ).copyWith(letterSpacing: 0.8),
              ),
              Text(
                'PM / Admin Scope',
                style: AppTextStyles.labelSm(color: AppColors.outlineVariant),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Material(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: onChangeRole,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: const Icon(
                      Icons.admin_panel_settings_outlined,
                      size: 20,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Change Project Role',
                          style: AppTextStyles.labelLg(),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Currently ${member.projectRoleTitle} • Shift access tier',
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: AppColors.outline,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Material(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: onToggleSuspend,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: Icon(
                      member.isSuspended
                          ? Icons.play_circle_outline
                          : Icons.pause_circle_outline,
                      size: 20,
                      color: member.isSuspended
                          ? AppColors.tertiary
                          : AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          member.isSuspended
                              ? 'Restore Project Access'
                              : 'Suspend Project Access',
                          style: AppTextStyles.labelLg(),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          member.isSuspended
                              ? 'Resume assigned tickets inside ${project.name}'
                              : 'Hold tickets while keeping company access',
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: AppColors.outline,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Material(
          color: AppColors.errorContainer.withValues(alpha: 0.22),
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: onRemove,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.errorContainer.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: const Icon(
                      Icons.person_remove_outlined,
                      size: 20,
                      color: AppColors.errorSoft,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Remove from Project',
                              style: AppTextStyles.labelLg(
                                color: AppColors.errorSoft,
                              ),
                            ),
                            const Icon(
                              Icons.arrow_forward,
                              size: 18,
                              color: AppColors.errorSoft,
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Unassign all ${member.assignedTasksCount} tasks and revoke access to ${project.name}. Requires confirmation.',
                          style: AppTextStyles.bodySm(
                            color: AppColors.onErrorContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Bottom sheet modal for changing project member role.
class ProjectMemberRoleSheet extends StatefulWidget {
  final ProjectMemberRole currentRole;
  final ValueChanged<ProjectMemberRole> onApply;

  const ProjectMemberRoleSheet({
    super.key,
    required this.currentRole,
    required this.onApply,
  });

  @override
  State<ProjectMemberRoleSheet> createState() => _ProjectMemberRoleSheetState();
}

class _ProjectMemberRoleSheetState extends State<ProjectMemberRoleSheet> {
  late ProjectMemberRole _selectedRole;

  @override
  void initState() {
    super.initState();
    _selectedRole = widget.currentRole;
  }

  @override
  Widget build(BuildContext context) {
    final options = [
      (
        ProjectMemberRole.admin,
        'Project Lead',
        'Full deploy and triage authority',
        Icons.workspace_premium_outlined,
        AppColors.primary,
      ),
      (
        ProjectMemberRole.worker,
        'Worker',
        'Execute tasks and push pull requests',
        Icons.engineering_outlined,
        AppColors.tertiary,
      ),
      (
        ProjectMemberRole.client,
        'Observer',
        'Read-only view of boards & metrics',
        Icons.visibility_outlined,
        AppColors.outline,
      ),
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.outline.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Select Project Role', style: AppTextStyles.headlineSm()),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(
                    Icons.close,
                    size: 18,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            ...options.map((entry) {
              final isSelected = _selectedRole == entry.$1;
              final isCurrent = widget.currentRole == entry.$1;
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Material(
                  color: isSelected
                      ? AppColors.surfaceContainerHigh
                      : AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    onTap: () => setState(() => _selectedRole = entry.$1),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Row(
                        children: [
                          Icon(entry.$4, size: 22, color: entry.$5),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isCurrent
                                      ? '${entry.$2} (Current)'
                                      : entry.$2,
                                  style: AppTextStyles.labelLg(),
                                ),
                                Text(
                                  entry.$3,
                                  style: AppTextStyles.bodySm(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.outline,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: AppSpacing.sm),
            PrimaryButton(
              title: 'Apply Role Update',
              height: AppSpacing.inputHeight,
              onPressed: () {
                widget.onApply(_selectedRole);
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
