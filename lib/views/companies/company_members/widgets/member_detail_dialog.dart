import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siterelay/utils/custom_msg.dart';
import 'package:siterelay/widgets/buttons/primary_button.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../controllers/company_controller.dart';
import '../../../../models/membership_model.dart';

class MemberDetailsDialog extends StatelessWidget {
  final MembershipModel member;
  final String companyId;

  const MemberDetailsDialog({
    super.key,
    required this.member,
    required this.companyId,
  });

  @override
  Widget build(BuildContext context) {
    final name = member.member?.name.trim() ?? '';
    final email = member.member?.email ?? '';

    return AlertDialog(
      backgroundColor: AppColors.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      title: Row(
        children: [
          Text('Member Details', style: AppTextStyles.headlineSm()),
          Spacer(),
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.close, color: AppColors.primary),
          ),
        ],
      ),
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
        SizedBox(
          height: 40,
          width: 140,
          child: Consumer<CompanyController>(
            builder: (context, controller, child) {
              return PrimaryButton(
                title: controller.isLoading ? "Removing...." : "Remove",
                foregroundColor: AppColors.primaryWhite,
                onPressed: controller.isLoading
                    ? null
                    : () async {
                        debugPrint("Member ID: ${member.id}");
                        debugPrint("Company ID: $companyId");
                        final success = await controller.removeMember(
                          companyId: companyId,
                          memberId: member.id,
                        );

                        if (!context.mounted) return;

                        if (success) {
                          showCustomMsg("Member Removed", context);
                          Navigator.pop(context);
                        } else {
                          showCustomErrorMsg(
                            controller.errorMessage ??
                                "Failed to remove member",
                            context,
                          );
                        }
                      },
              );
            },
          ),
        ),
      ],
    );
  }
}
