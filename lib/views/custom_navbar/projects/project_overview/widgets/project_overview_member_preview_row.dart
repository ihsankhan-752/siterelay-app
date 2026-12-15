import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/project_model.dart';

class ProjectOverviewMemberPreviewRow extends StatelessWidget {
  final ProjectMemberPreviewModel member;

  const ProjectOverviewMemberPreviewRow({super.key, required this.member});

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
          decoration: BoxDecoration(color: avatarBg, shape: BoxShape.circle),
          child: Text(
            member.initials,
            style: AppTextStyles.labelMd(
              color: avatarFg,
            ).copyWith(fontWeight: FontWeight.w700),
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
