import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/project_model.dart';

class ProjectMemberQuickSheet extends StatelessWidget {
  final ProjectMemberPreviewModel member;
  final VoidCallback onViewDetails;
  final VoidCallback onToggleSuspend;

  const ProjectMemberQuickSheet({
    super.key,
    required this.member,
    required this.onViewDetails,
    required this.onToggleSuspend,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.badge_outlined,
                color: AppColors.primary,
              ),
              title: Text(
                'View Project Member Details',
                style: AppTextStyles.labelLg(),
              ),
              subtitle: Text(
                member.email,
                style: AppTextStyles.bodySm(color: AppColors.outline),
              ),
              onTap: onViewDetails,
            ),
            ListTile(
              leading: Icon(
                member.isSuspended
                    ? Icons.play_circle_outline
                    : Icons.pause_circle_outline,
                color: member.isSuspended
                    ? AppColors.tertiary
                    : AppColors.warning,
              ),
              title: Text(
                member.isSuspended
                    ? 'Restore Project Access'
                    : 'Suspend Project Access',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onToggleSuspend,
            ),
          ],
        ),
      ),
    );
  }
}
