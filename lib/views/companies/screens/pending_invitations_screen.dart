import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../models/company_model.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/company_empty_state_card.dart';
import '../widgets/pending_invitation_card.dart';

/// Outbound pending invitations manager (`siterelay_pending_invitations`).
class PendingInvitationsScreen extends StatelessWidget {
  const PendingInvitationsScreen({super.key});

  void _openRevokeSheet(
    BuildContext context,
    CompanyController controller,
    PendingInvitationModel invitation,
  ) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (_) => RevokeInvitationSheet(
        invitation: invitation,
        onConfirmRevoke: () {
          controller.revokePendingInvitation(invitation.id);
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text('Revoked invitation for ${invitation.email}'),
              ),
            );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CompanyController>();
    final company = controller.activeCompany;
    final invitations = controller.pendingInvitations;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Pending Invitations',
              showBackButton: true,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'ACCESS CONTROL',
                        style: AppTextStyles.dataMono(
                          fontSize: 11,
                          color: AppColors.outline,
                          letterSpacing: 1.0,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          Navigator.of(context).pushNamed(AppRoutes.inviteMember);
                        },
                        style: TextButton.styleFrom(
                          backgroundColor:
                              AppColors.primary.withValues(alpha: 0.14),
                          foregroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusXl,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.add, size: 16),
                        label: Text(
                          'Invite',
                          style: AppTextStyles.labelMd(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _PendingOverviewPanel(
                    company: company,
                    pendingCount: invitations.length,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Awaiting Response',
                        style: AppTextStyles.headlineSm().copyWith(
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        'Updated just now',
                        style: AppTextStyles.labelSm(
                          color: AppColors.outline,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (invitations.isEmpty)
                    CompanyEmptyInvitesCard(
                      isDimmed: false,
                      onSendInvitation: () {
                        Navigator.of(context).pushNamed(AppRoutes.inviteMember);
                      },
                      onViewAudit: () {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text('No pending audit events in queue.'),
                            ),
                          );
                      },
                    )
                  else
                    ...invitations.map(
                      (invitation) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: PendingInvitationCard(
                          invitation: invitation,
                          onResend: () {
                            controller.resendPendingInvitation(invitation.id);
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Invitation resent to ${invitation.email}',
                                  ),
                                ),
                              );
                          },
                          onRevoke: () =>
                              _openRevokeSheet(context, controller, invitation),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PendingOverviewPanel extends StatelessWidget {
  final CompanyModel company;
  final int pendingCount;

  const _PendingOverviewPanel({
    required this.company,
    required this.pendingCount,
  });

  @override
  Widget build(BuildContext context) {
    final label = pendingCount == 1
        ? '1 Pending Invitation'
        : '$pendingCount Pending Invitations';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        company.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelLg(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.verified,
                      size: 16,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  'SRE Team',
                  style: AppTextStyles.labelSm(color: AppColors.secondary),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            label,
            style: AppTextStyles.headlineMd(),
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 1),
                  child: Icon(
                    Icons.schedule,
                    size: 16,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Invitations expire automatically after 7 days if not accepted by the recipient.',
                    style: AppTextStyles.bodySm(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
