import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/project_model.dart';
import '../../../widgets/avatars/stacked_avatar_group.dart';

/// Project summary card matching `siterelay_projects_list/code.html`.
class ProjectListCard extends StatelessWidget {
  final ProjectModel project;
  final VoidCallback onTap;
  final VoidCallback onMoreTap;

  const ProjectListCard({
    super.key,
    required this.project,
    required this.onTap,
    required this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    final (badgeBg, badgeFg, statusIcon, isDot) = switch (project.status) {
      ProjectLifecycleStatus.active => (
          AppColors.tertiary.withValues(alpha: 0.15),
          AppColors.tertiary,
          Icons.circle,
          true,
        ),
      ProjectLifecycleStatus.planning => (
          AppColors.primaryContainer.withValues(alpha: 0.2),
          AppColors.primaryFixedDim,
          Icons.circle,
          true,
        ),
      ProjectLifecycleStatus.completed => (
          AppColors.tertiaryContainer.withValues(alpha: 0.2),
          AppColors.tertiaryFixedDim,
          Icons.check_circle,
          false,
        ),
      ProjectLifecycleStatus.onHold => (
          AppColors.errorContainer.withValues(alpha: 0.4),
          AppColors.errorSoft,
          Icons.pause_circle,
          false,
        ),
      ProjectLifecycleStatus.archived => (
          AppColors.surfaceContainerHighest,
          AppColors.outline,
          Icons.lock_outline,
          false,
        ),
    };

    final (progressColor, phaseIcon, glowColor) = switch (project.status) {
      ProjectLifecycleStatus.active => (
          AppColors.primary,
          Icons.speed,
          AppColors.primary.withValues(alpha: 0.5),
        ),
      ProjectLifecycleStatus.planning => (
          AppColors.secondary,
          Icons.layers_outlined,
          AppColors.transparent,
        ),
      ProjectLifecycleStatus.completed => (
          AppColors.tertiary,
          Icons.verified_outlined,
          AppColors.tertiary.withValues(alpha: 0.45),
        ),
      ProjectLifecycleStatus.onHold => (
          AppColors.errorSoft,
          Icons.pending_outlined,
          AppColors.transparent,
        ),
      ProjectLifecycleStatus.archived => (
          AppColors.outline,
          Icons.archive_outlined,
          AppColors.transparent,
        ),
    };

    final fraction = (project.progressPercent.clamp(0, 100)) / 100.0;

    return Material(
      color: AppColors.surfaceContainer,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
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
                        Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: AppSpacing.sm,
                          runSpacing: 6,
                          children: [
                            Text(
                              project.name,
                              style: AppTextStyles.headlineSm(),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: badgeBg,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (isDot)
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        color: badgeFg,
                                        shape: BoxShape.circle,
                                      ),
                                    )
                                  else
                                    Icon(
                                      statusIcon,
                                      size: 12,
                                      color: badgeFg,
                                    ),
                                  const SizedBox(width: 5),
                                  Text(
                                    project.statusLabel,
                                    style: AppTextStyles.labelSm(color: badgeFg),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          project.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodyMd(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  InkWell(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    onTap: onMoreTap,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      ),
                      child: const Icon(
                        Icons.more_vert,
                        size: 18,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.all(10),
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
                            Icon(phaseIcon, size: 14, color: progressColor),
                            const SizedBox(width: 5),
                            Text(
                              project.phaseLabel,
                              style: AppTextStyles.labelSm(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '${project.progressPercent}%',
                          style: AppTextStyles.dataMono(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: progressColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 8,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: fraction,
                        child: Container(
                          decoration: BoxDecoration(
                            color: project.status ==
                                    ProjectLifecycleStatus.planning
                                ? AppColors.secondaryContainer
                                : progressColor,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                            boxShadow: glowColor == AppColors.transparent
                                ? null
                                : [
                                    BoxShadow(
                                      color: glowColor,
                                      blurRadius: 8,
                                    ),
                                  ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      StackedAvatarGroup(
                        initials: project.memberInitials,
                        extraBadge: project.extraMembersBadge.isNotEmpty
                            ? project.extraMembersBadge
                            : null,
                        avatarSize: 28,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        '${project.memberCount} ${project.memberCount == 1 ? 'member' : 'members'}',
                        style: AppTextStyles.labelSm(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 13,
                        color: AppColors.outline,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        project.dateRangeCompact,
                        style: AppTextStyles.dataMono(
                          fontSize: 11,
                          color: AppColors.outline,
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
