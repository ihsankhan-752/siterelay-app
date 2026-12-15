import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';

class ProjectMemberRoleStatTile extends StatelessWidget {
  final String label;
  final int count;

  const ProjectMemberRoleStatTile({
    super.key,
    required this.label,
    required this.count,
  });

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
            Text('$count', style: AppTextStyles.headlineSm()),
          ],
        ),
      ),
    );
  }
}
