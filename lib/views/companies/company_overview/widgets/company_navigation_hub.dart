import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/company_model.dart';

/// Workspace navigation hub card on Company Overview.
class CompanyNavigationHub extends StatelessWidget {
  final CompanyModel company;
  final VoidCallback onManageMembers;
  final VoidCallback onPendingInvitations;
  final VoidCallback onEditCompany;

  const CompanyNavigationHub({
    super.key,
    required this.company,
    required this.onManageMembers,
    required this.onPendingInvitations,
    required this.onEditCompany,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            'WORKSPACE NAVIGATION',
            style: AppTextStyles.labelSm(color: AppColors.outline)
                .copyWith(letterSpacing: 0.9),
          ),
        ),
        const SizedBox(height: AppSpacing.xs + 2),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              CompanyNavRowTile(
                icon: Icons.manage_accounts_outlined,
                iconColor: AppColors.onSurface,
                title: 'Manage Members',
                subtitle: '${company.memberCount} members active across 4 pods',
                onTap: onManageMembers,
              ),
              const Divider(color: AppColors.surfaceContainerLow, height: 1),
              CompanyNavRowTile(
                icon: Icons.mark_email_unread_outlined,
                iconColor: AppColors.secondary,
                title: 'Pending Invitations',
                subtitle: 'Awaiting admin & user verification',
                badgeCount: company.pendingInvitationsCount,
                onTap: onPendingInvitations,
              ),
              const Divider(color: AppColors.surfaceContainerLow, height: 1),
              CompanyNavRowTile(
                icon: Icons.tune,
                iconColor: AppColors.onSurface,
                title: 'Edit Company Details',
                subtitle: 'Branding, telemetry hooks & domains',
                onTap: onEditCompany,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CompanyNavRowTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final int? badgeCount;
  final VoidCallback onTap;

  const CompanyNavRowTile({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.badgeCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: Icon(icon, size: 20, color: iconColor),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.labelLg()),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySm(),
                  ),
                ],
              ),
            ),
            if (badgeCount != null && badgeCount! > 0) ...[
              Container(
                width: 20,
                height: 20,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$badgeCount',
                  style: AppTextStyles.labelSm(
                    color: AppColors.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
            const Icon(
              Icons.chevron_right,
              size: 20,
              color: AppColors.outlineVariant,
            ),
          ],
        ),
      ),
    );
  }
}
