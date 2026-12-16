import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/company_model.dart';

Future<bool> showRemoveMemberDialog(
  BuildContext context,
  CompanyMemberModel member,
) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: AppColors.surfaceContainerHigh,
      title: Text('Remove from Company', style: AppTextStyles.headlineSm()),
      content: Text(
        'Revoke all access for ${member.fullName} (${member.email})? This action takes effect immediately.',
        style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(
            'Cancel',
            style: AppTextStyles.labelLg(color: AppColors.onSurfaceVariant),
          ),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.errorSoft,
            foregroundColor: AppColors.onError,
          ),
          child: Text(
            'Remove Member',
            style: AppTextStyles.labelLg(color: AppColors.onError),
          ),
        ),
      ],
    ),
  );
  return confirmed == true;
}

/// Administrative governance cards (role switcher, suspend, remove) on Member Details.
class MemberGovernanceSection extends StatelessWidget {
  final CompanyMemberModel member;
  final bool roleDrawerOpen;
  final VoidCallback onToggleRoleDrawer;
  final ValueChanged<CompanyRole> onRoleSelected;
  final VoidCallback onToggleSuspend;
  final VoidCallback onRemoveHighlight;

  const MemberGovernanceSection({
    super.key,
    required this.member,
    required this.roleDrawerOpen,
    required this.onToggleRoleDrawer,
    required this.onRoleSelected,
    required this.onToggleSuspend,
    required this.onRemoveHighlight,
  });

  @override
  Widget build(BuildContext context) {
    final isOwner = member.role == CompanyRole.owner;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            children: [
              const Icon(
                Icons.admin_panel_settings_outlined,
                size: 15,
                color: AppColors.outline,
              ),
              const SizedBox(width: 6),
              Text(
                'ADMINISTRATIVE GOVERNANCE',
                style: AppTextStyles.labelSm(color: AppColors.outline)
                    .copyWith(letterSpacing: 0.8),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Material(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: isOwner ? null : onToggleRoleDrawer,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer.withValues(
                        alpha: 0.5,
                      ),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: const Icon(
                      Icons.verified_user_outlined,
                      size: 20,
                      color: AppColors.secondary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Change Company Role',
                          style: AppTextStyles.headlineSm().copyWith(
                            fontSize: 16,
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            style: AppTextStyles.bodySm(),
                            children: [
                              const TextSpan(text: 'Currently assigned as '),
                              TextSpan(
                                text: member.roleLabel,
                                style: AppTextStyles.labelMd(
                                  color: AppColors.secondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!isOwner) ...[
                    Text(
                      'Manage',
                      style: AppTextStyles.labelMd(color: AppColors.outline),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      roleDrawerOpen
                          ? Icons.keyboard_arrow_down
                          : Icons.chevron_right,
                      size: 18,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        if (roleDrawerOpen && !isOwner) ...[
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SELECT ACCESS LEVEL',
                  style: AppTextStyles.labelSm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                InlineRoleOption(
                  icon: Icons.verified_outlined,
                  iconColor: AppColors.secondary,
                  title: 'Admin',
                  subtitle: 'Full project, member & deployment control',
                  selected: member.role == CompanyRole.admin,
                  onTap: () => onRoleSelected(CompanyRole.admin),
                ),
                const SizedBox(height: 6),
                InlineRoleOption(
                  icon: Icons.badge_outlined,
                  iconColor: AppColors.outline,
                  title: 'Member',
                  subtitle: 'Scoped runbook and incident triage access',
                  selected: member.role == CompanyRole.member,
                  onTap: () => onRoleSelected(CompanyRole.member),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        Material(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: member.isCurrentUser ? null : onToggleSuspend,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Icon(
                      member.isSuspended
                          ? Icons.play_circle_outline
                          : Icons.pause_circle_outline,
                      size: 20,
                      color: AppColors.warning,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                member.isSuspended
                                    ? 'Reinstate Membership'
                                    : 'Suspend Membership',
                                style: AppTextStyles.headlineSm().copyWith(
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusDefault,
                                ),
                              ),
                              child: Text(
                                'Safe',
                                style: AppTextStyles.labelSm(
                                  color: AppColors.warning,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Temporarily revokes company access and disables project tasks without revoking telemetry records.',
                          style: AppTextStyles.bodySm(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Material(
          color: AppColors.errorContainer.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: member.isCurrentUser ? null : onRemoveHighlight,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.errorContainer.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: const Icon(
                      Icons.person_remove_outlined,
                      size: 20,
                      color: AppColors.errorSoft,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                'Remove Member from Company',
                                style: AppTextStyles.headlineSm(
                                  color: AppColors.errorSoft,
                                ).copyWith(fontSize: 16),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.errorContainer.withValues(
                                  alpha: 0.5,
                                ),
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusDefault,
                                ),
                              ),
                              child: Text(
                                'High Impact',
                                style: AppTextStyles.labelSm(
                                  color: AppColors.errorSoft,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Permanently unassigns user from all ${member.assignedProjectsCount} projects and revokes telemetry access. Requires explicit confirmation.',
                          style: AppTextStyles.bodySm(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class InlineRoleOption extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  const InlineRoleOption({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? AppColors.surfaceContainer
          : AppColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm + 2),
          child: Row(
            children: [
              Icon(icon, size: 18, color: iconColor),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.labelLg()),
                    Text(subtitle, style: AppTextStyles.bodySm()),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                size: 18,
                color: selected ? AppColors.primary : AppColors.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
