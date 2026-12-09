import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/project_model.dart';

/// Project leadership / PM card on `siterelay_project_overview`.
class ProjectLeadershipCard extends StatelessWidget {
  final ProjectModel project;
  final VoidCallback onMessageLead;

  const ProjectLeadershipCard({
    super.key,
    required this.project,
    required this.onMessageLead,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'LEADERSHIP',
          style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant)
              .copyWith(letterSpacing: 0.8),
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Row(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Text(
                      project.leadInitials,
                      style: AppTextStyles.headlineSm(color: AppColors.secondary),
                    ),
                  ),
                  Positioned(
                    right: -3,
                    bottom: -3,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: AppColors.tertiary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.surface,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.check,
                        size: 10,
                        color: AppColors.onTertiary,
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
                            project.leadName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelLg(),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryContainer
                                .withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusDefault,
                            ),
                          ),
                          child: Text(
                            'Project Lead',
                            style: AppTextStyles.labelSm(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      project.leadRoleSubtitle,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      project.leadEmail,
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              InkWell(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                onTap: onMessageLead,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: const Icon(
                    Icons.chat_outlined,
                    size: 18,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Recent tasks preview section inside Project Overview.
class ProjectRecentTasksSection extends StatelessWidget {
  final List<ProjectTaskPreviewModel> tasks;
  final VoidCallback onViewAllTasks;

  const ProjectRecentTasksSection({
    super.key,
    required this.tasks,
    required this.onViewAllTasks,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Recent Tasks', style: AppTextStyles.labelLg()),
            InkWell(
              onTap: onViewAllTasks,
              borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      'View All Tasks',
                      style: AppTextStyles.labelMd(color: AppColors.primary),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward,
                      size: 14,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        if (tasks.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Text(
              'No tasks scheduled in this project yet.',
              style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
            ),
          )
        else
          ...tasks.map(
            (task) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: _ProjectOverviewTaskCard(task: task),
            ),
          ),
      ],
    );
  }
}

class _ProjectOverviewTaskCard extends StatelessWidget {
  final ProjectTaskPreviewModel task;

  const _ProjectOverviewTaskCard({required this.task});

  @override
  Widget build(BuildContext context) {
    final codeColor = task.isDone
        ? AppColors.tertiary
        : task.isUrgent
            ? AppColors.errorSoft
            : AppColors.primary;

    final badgeBg = task.isDone
        ? AppColors.tertiaryContainer.withValues(alpha: 0.3)
        : task.isUrgent
            ? AppColors.errorSoft
            : AppColors.errorContainer.withValues(alpha: 0.4);
    final badgeFg = task.isDone
        ? AppColors.tertiary
        : task.isUrgent
            ? AppColors.onError
            : AppColors.errorSoft;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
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
                      task.code,
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: codeColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      task.title,
                      style: AppTextStyles.bodyMd().copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (task.isDone) ...[
                      Icon(Icons.done, size: 12, color: badgeFg),
                      const SizedBox(width: 3),
                    ],
                    Text(
                      task.priorityLabel,
                      style: AppTextStyles.labelSm(color: badgeFg),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (task.isDone)
                Row(
                  children: [
                    const Icon(
                      Icons.verified_outlined,
                      size: 14,
                      color: AppColors.tertiary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      task.statusLabel,
                      style: AppTextStyles.bodySm(color: AppColors.tertiary),
                    ),
                  ],
                )
              else if (task.isInReview)
                Row(
                  children: [
                    const Icon(
                      Icons.rate_review_outlined,
                      size: 15,
                      color: AppColors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      task.statusLabel,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        task.assigneeInitials,
                        style: AppTextStyles.labelSm(
                          color: AppColors.onPrimaryContainer,
                        ).copyWith(fontSize: 9, fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      task.assigneeName,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              Row(
                children: [
                  if (!task.isDone && !task.isInReview) ...[
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      task.statusLabel,
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: AppColors.secondary,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    task.dueLabel,
                    style: AppTextStyles.dataMono(
                      fontSize: 11,
                      color: task.isUrgent
                          ? AppColors.errorSoft
                          : AppColors.outline,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Team members preview section inside Project Overview.
class ProjectMembersPreviewSection extends StatelessWidget {
  final int memberCount;
  final List<ProjectMemberPreviewModel> members;
  final VoidCallback onViewMembers;

  const ProjectMembersPreviewSection({
    super.key,
    required this.memberCount,
    required this.members,
    required this.onViewMembers,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Project Members ($memberCount)',
              style: AppTextStyles.labelLg(),
            ),
            InkWell(
              onTap: onViewMembers,
              borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      'View Members',
                      style: AppTextStyles.labelMd(color: AppColors.primary),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward,
                      size: 14,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
          ),
          child: Column(
            children: List.generate(members.length, (index) {
              final member = members[index];
              final isLast = index == members.length - 1;
              return Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.md),
                child: _MemberPreviewRow(member: member),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _MemberPreviewRow extends StatelessWidget {
  final ProjectMemberPreviewModel member;

  const _MemberPreviewRow({required this.member});

  @override
  Widget build(BuildContext context) {
    final (avatarBg, avatarFg, badgeFg) = switch (member.role) {
      ProjectMemberRole.admin => (
          AppColors.primaryContainer,
          AppColors.onPrimaryContainer,
          AppColors.primary,
        ),
      ProjectMemberRole.worker => (
          AppColors.secondaryContainer,
          AppColors.onSecondaryContainer,
          AppColors.onSurfaceVariant,
        ),
      ProjectMemberRole.client => (
          AppColors.tertiaryContainer.withValues(alpha: 0.35),
          AppColors.tertiary,
          AppColors.tertiary,
        ),
    };

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: avatarBg,
            shape: BoxShape.circle,
          ),
          child: Text(
            member.initials,
            style: AppTextStyles.labelMd(color: avatarFg).copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                member.fullName,
                style: AppTextStyles.bodyMd().copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                member.subtitle,
                style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
          ),
          child: Text(
            member.roleBadge,
            style: AppTextStyles.labelSm(color: badgeFg),
          ),
        ),
      ],
    );
  }
}
