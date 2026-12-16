import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/company_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/company_empty_state_card.dart';
import 'widgets/pending_invitation_card.dart';
import 'widgets/pending_overview_panel.dart';

/// Outbound pending invitations manager (`siterelay_pending_invitations`).
class PendingInvitationsScreen extends StatefulWidget {
  const PendingInvitationsScreen({super.key});

  @override
  State<PendingInvitationsScreen> createState() =>
      _PendingInvitationsScreenState();
}

class _PendingInvitationsScreenState extends State<PendingInvitationsScreen> {
  late List<PendingInvitationModel> _invitations;

  @override
  void initState() {
    super.initState();
    _invitations = List<PendingInvitationModel>.from(
      AppLists.pendingCompanyInvitations,
    );
  }

  void _openInviteMember() {
    Navigator.of(context).pushNamed(AppRoutes.inviteMember);
  }

  void _resendInvitation(PendingInvitationModel invitation) {
    final idx = _invitations.indexWhere((i) => i.id == invitation.id);
    if (idx != -1) {
      setState(() {
        _invitations[idx] = _invitations[idx].copyWith(
          sentLabel: 'Resent just now',
          expiresLabel: 'Expires in 7d',
          isExpiringSoon: false,
        );
      });
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Invitation resent to ${invitation.email}')),
      );
  }

  void _revokeInvitation(String invitationId) {
    setState(() {
      _invitations.removeWhere((i) => i.id == invitationId);
    });
  }

  void _showEmptyAuditNotice() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('No pending audit events in queue.')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final company = AppLists.companies.first;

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
                        onPressed: _openInviteMember,
                        style: TextButton.styleFrom(
                          backgroundColor: AppColors.primary.withValues(
                            alpha: 0.14,
                          ),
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
                  PendingOverviewPanel(
                    company: company,
                    pendingCount: _invitations.length,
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
                  if (_invitations.isEmpty)
                    CompanyEmptyInvitesCard(
                      isDimmed: false,
                      onSendInvitation: _openInviteMember,
                      onViewAudit: _showEmptyAuditNotice,
                    )
                  else
                    ..._invitations.map(
                      (invitation) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: PendingInvitationCard(
                          invitation: invitation,
                          onResend: () => _resendInvitation(invitation),
                          onRevoke: () => showRevokeInvitationSheet(
                            context,
                            invitation,
                            onConfirmRevoke: () =>
                                _revokeInvitation(invitation.id),
                          ),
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
