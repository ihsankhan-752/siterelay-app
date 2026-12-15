import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';

class ProjectMembersOptionsSheet extends StatelessWidget {
  final VoidCallback onAddMember;
  final VoidCallback onPreviewRestricted;
  final VoidCallback onResetFilters;

  const ProjectMembersOptionsSheet({
    super.key,
    required this.onAddMember,
    required this.onPreviewRestricted,
    required this.onResetFilters,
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
                Icons.person_add_outlined,
                color: AppColors.primary,
              ),
              title: Text('Add Project Member', style: AppTextStyles.labelLg()),
              onTap: onAddMember,
            ),
            ListTile(
              leading: const Icon(
                Icons.lock_outline,
                color: AppColors.errorSoft,
              ),
              title: Text(
                'Preview Access Restricted State',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewRestricted,
            ),
            ListTile(
              leading: const Icon(
                Icons.filter_alt_off_outlined,
                color: AppColors.secondary,
              ),
              title: Text('Reset Filters', style: AppTextStyles.labelLg()),
              onTap: onResetFilters,
            ),
          ],
        ),
      ),
    );
  }
}
