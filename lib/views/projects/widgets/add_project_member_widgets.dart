import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/project_model.dart';

/// Role option radio card inside `siterelay_add_project_member`.
class ProjectRoleOptionCard extends StatelessWidget {
  final String title;
  final String? badgeLabel;
  final bool isRecommended;
  final IconData icon;
  final Color iconColor;
  final String description;
  final String? extraNote;
  final bool isSelected;
  final VoidCallback onTap;

  const ProjectRoleOptionCard({
    super.key,
    required this.title,
    this.badgeLabel,
    this.isRecommended = false,
    required this.icon,
    required this.iconColor,
    required this.description,
    this.extraNote,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected
          ? AppColors.surfaceContainer
          : AppColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryContainer
                                : AppColors.surfaceContainerHighest,
                            shape: BoxShape.circle,
                          ),
                          child: isSelected
                              ? const Icon(
                                  Icons.check,
                                  size: 14,
                                  color: AppColors.onPrimaryContainer,
                                )
                              : null,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Flexible(
                          child: Text(
                            title,
                            style: AppTextStyles.labelLg(),
                          ),
                        ),
                        if (badgeLabel != null) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isRecommended
                                  ? AppColors.secondaryContainer
                                  : AppColors.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              badgeLabel!,
                              style: AppTextStyles.dataMono(
                                fontSize: 10,
                                color: isRecommended
                                    ? AppColors.onSecondaryContainer
                                    : AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Icon(icon, size: 20, color: iconColor),
                ],
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      description,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    if (extraNote != null) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.lock_open_outlined,
                            size: 14,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            extraNote!,
                            style: AppTextStyles.labelSm(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Selectable or already-assigned company member row on Add Project Member.
class EligibleMemberSelectTile extends StatelessWidget {
  final EligibleCompanyMember candidate;
  final bool isSelected;
  final bool alreadyInProject;
  final String? existingProjectRoleTitle;
  final VoidCallback? onTap;

  const EligibleMemberSelectTile({
    super.key,
    required this.candidate,
    required this.isSelected,
    required this.alreadyInProject,
    this.existingProjectRoleTitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = alreadyInProject
        ? AppColors.surfaceContainerLowest
        : isSelected
            ? AppColors.surfaceContainer
            : AppColors.surfaceContainerLow;

    return Opacity(
      opacity: alreadyInProject ? 0.55 : 1.0,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          onTap: alreadyInProject ? null : onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: alreadyInProject
                        ? AppColors.surfaceContainerHigh
                        : isSelected
                            ? AppColors.primaryContainer
                            : AppColors.surfaceContainerHighest,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    candidate.initials,
                    style: AppTextStyles.labelLg(
                      color: alreadyInProject
                          ? AppColors.outline
                          : isSelected
                              ? AppColors.onPrimaryContainer
                              : AppColors.onSurface,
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
                              candidate.fullName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.labelLg(),
                            ),
                          ),
                          if (candidate.tagBadge != null) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusDefault,
                                ),
                              ),
                              child: Text(
                                candidate.tagBadge!,
                                style: AppTextStyles.dataMono(
                                  fontSize: 10,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ] else if (!alreadyInProject && isSelected) ...[
                            const SizedBox(width: 6),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.tertiary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        candidate.email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.dataMono(
                          fontSize: 11,
                          color: alreadyInProject
                              ? AppColors.outline
                              : AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 2),
                      if (alreadyInProject)
                        Row(
                          children: [
                            const Icon(
                              Icons.verified_user_outlined,
                              size: 13,
                              color: AppColors.tertiary,
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                'Already in Project (${existingProjectRoleTitle ?? 'Member'})',
                                style: AppTextStyles.labelSm(
                                  color: AppColors.tertiary,
                                ),
                              ),
                            ),
                          ],
                        )
                      else
                        Text(
                          candidate.companyRoleSubtitle,
                          style: AppTextStyles.bodySm(color: AppColors.outline),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: alreadyInProject
                        ? AppColors.surfaceContainer
                        : isSelected
                            ? AppColors.primary
                            : AppColors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: alreadyInProject
                      ? const Icon(
                          Icons.done_all,
                          size: 15,
                          color: AppColors.outline,
                        )
                      : isSelected
                          ? const Icon(
                              Icons.check,
                              size: 16,
                              color: AppColors.onPrimary,
                            )
                          : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
