import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/membership_model.dart';

class MemberDetailsDialog extends StatelessWidget {
  final MembershipModel member;

  const MemberDetailsDialog({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    final name = member.member?.name.trim() ?? '';
    final email = member.member?.email ?? '';

    return AlertDialog(
      backgroundColor: AppColors.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      title: Text('Member Details', style: AppTextStyles.headlineSm()),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name.isEmpty ? 'Unknown Member' : name,
            style: AppTextStyles.headlineSm(),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            email,
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Company role: ${member.roleInCompany.toUpperCase()}',
            style: AppTextStyles.bodyMd(),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Status: ${member.status.toUpperCase()}',
            style: AppTextStyles.bodyMd(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
