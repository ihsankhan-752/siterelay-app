import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';

/// Empty Members card ("State A: No Other Members") matching `siterelay_company_empty_states`.
class CompanyEmptyMembersCard extends StatelessWidget {
  final bool isDimmed;
  final VoidCallback onInviteMember;

  const CompanyEmptyMembersCard({
    super.key,
    required this.isDimmed,
    required this.onInviteMember,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: AppSpacing.motionStandard,
      opacity: isDimmed ? 0.45 : 1.0,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const TelemetryStatusPill(
                  label: 'STATE A: NO OTHER MEMBERS',
                  dotColor: AppColors.primary,
                  textColor: AppColors.primary,
                  useMonospace: false,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                ),
                Text(
                  'WORKSPACE: SOLO',
                  style: AppTextStyles.dataMono(
                    fontSize: 10,
                    color: AppColors.outline,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  width: 108,
                  height: 108,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.outlineVariant.withValues(alpha: 0.35),
                    ),
                  ),
                ),
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
                  ),
                  child: const Icon(
                    Icons.group_add,
                    size: 32,
                    color: AppColors.primary,
                  ),
                ),
                Positioned(
                  right: 14,
                  bottom: 12,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.shield_outlined,
                      size: 14,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('No Members Yet', style: AppTextStyles.headlineSm()),
            const SizedBox(height: AppSpacing.xs),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 310),
              child: Text(
                'This company currently has no other members. Invite engineers, '
                'managers, and contributors to start collaborating on projects.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm + 2),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: const Icon(
                      Icons.verified_user_outlined,
                      size: 18,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Seat Tier Default',
                          style: AppTextStyles.labelMd(
                            color: AppColors.onSurface,
                          ),
                        ),
                        Text(
                          '1 of 10 Allocated',
                          style: AppTextStyles.bodySm(color: AppColors.outline),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusDefault,
                      ),
                    ),
                    child: Text(
                      'FREE SEATS',
                      style: AppTextStyles.dataMono(
                        fontSize: 10,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              title: '+ Invite Member',
              leadingIcon: Icons.person_add_outlined,
              height: AppSpacing.inputHeight,
              onPressed: onInviteMember,
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            Text(
              'Supports SSO, GitHub, and corporate email invites',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySm(color: AppColors.outline),
            ),
          ],
        ),
      ),
    );
  }
}

/// Empty Invitations card ("State B: Invitations Up To Date") matching `siterelay_company_empty_states`.
class CompanyEmptyInvitesCard extends StatelessWidget {
  final bool isDimmed;
  final VoidCallback onSendInvitation;
  final VoidCallback onViewAudit;

  const CompanyEmptyInvitesCard({
    super.key,
    required this.isDimmed,
    required this.onSendInvitation,
    required this.onViewAudit,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: AppSpacing.motionStandard,
      opacity: isDimmed ? 0.45 : 1.0,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const TelemetryStatusPill(
                  label: 'STATE B: INVITATIONS UP TO DATE',
                  dotColor: AppColors.tertiary,
                  textColor: AppColors.tertiary,
                  useMonospace: false,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                ),
                Text(
                  'QUEUE: 0',
                  style: AppTextStyles.dataMono(
                    fontSize: 10,
                    color: AppColors.outline,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
                    border: Border.all(
                      color: AppColors.outlineVariant.withValues(alpha: 0.45),
                    ),
                  ),
                ),
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
                  ),
                  child: const Icon(
                    Icons.mark_email_read,
                    size: 32,
                    color: AppColors.tertiary,
                  ),
                ),
                Positioned(
                  right: 6,
                  bottom: 6,
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.verified,
                      size: 16,
                      color: AppColors.tertiary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('No Pending Invitations', style: AppTextStyles.headlineSm()),
            const SizedBox(height: AppSpacing.xs),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 310),
              child: Text(
                'All invitations have been accepted or there are no invitations '
                'pending review. New invitation dispatches will appear here.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: DiagnosticBox(
                      label: 'DISPATCH LOG',
                      value: '0 Active',
                    ),
                  ),
                  SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: DiagnosticBox(
                      label: 'AUTO-EXPIRE',
                      value: '72 Hours',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            SecondaryButton(
              title: '+ Send New Invitation',
              leading: const Icon(
                Icons.send,
                size: 18,
                color: AppColors.tertiary,
              ),
              backgroundColor: AppColors.surfaceContainerHigh,
              foregroundColor: AppColors.onSurface,
              onPressed: onSendInvitation,
            ),
            const SizedBox(height: AppSpacing.xs),
            TextButton.icon(
              onPressed: onViewAudit,
              icon: const Icon(Icons.history, size: 16),
              label: const Text('View Expired Audit Trail'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.outline,
                textStyle: AppTextStyles.labelMd(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DiagnosticBox extends StatelessWidget {
  final String label;
  final String value;

  const DiagnosticBox({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.labelSm()),
          const SizedBox(height: 2),
          Text(
            value,
            style: AppTextStyles.dataMono(
              fontSize: 13,
              color: AppColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
