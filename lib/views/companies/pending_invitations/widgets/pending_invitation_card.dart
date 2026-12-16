import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/company_model.dart';

void showRevokeInvitationSheet(
  BuildContext context,
  PendingInvitationModel invitation, {
  required VoidCallback onConfirmRevoke,
}) {
  final messenger = ScaffoldMessenger.of(context);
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
        onConfirmRevoke();
        messenger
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

/// Outbound pending invitation card matching `siterelay_pending_invitations`.
class PendingInvitationCard extends StatelessWidget {
  final PendingInvitationModel invitation;
  final VoidCallback onResend;
  final VoidCallback onRevoke;

  const PendingInvitationCard({
    super.key,
    required this.invitation,
    required this.onResend,
    required this.onRevoke,
  });

  @override
  Widget build(BuildContext context) {
    final isAdmin = invitation.roleLabel.toLowerCase() == 'admin';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Icon(
                  isAdmin
                      ? Icons.mark_email_unread_outlined
                      : Icons.person_outline,
                  size: 20,
                  color: isAdmin ? AppColors.primary : AppColors.secondary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      invitation.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyMd().copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    RichText(
                      text: TextSpan(
                        style: AppTextStyles.bodySm(color: AppColors.outline),
                        children: [
                          const TextSpan(text: 'Invited by '),
                          TextSpan(
                            text: invitation.invitedBy,
                            style: AppTextStyles.labelMd(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: isAdmin
                      ? AppColors.secondaryContainer
                      : AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  invitation.roleLabel,
                  style: AppTextStyles.labelSm(
                    color: isAdmin
                        ? AppColors.onSecondaryContainer
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'Pending',
                      style: AppTextStyles.labelSm(color: AppColors.primary),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      invitation.sentLabel,
                      style: AppTextStyles.bodySm(color: AppColors.outline),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Text(
                      invitation.expiresLabel,
                      style: AppTextStyles.bodySm(
                        color: invitation.isExpiringSoon
                            ? AppColors.errorSoft
                            : AppColors.onSurfaceVariant,
                      ).copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: ElevatedButton.icon(
                    onPressed: onResend,
                    icon: const Icon(Icons.forward_to_inbox, size: 16),
                    label: const Text('Resend'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.surfaceContainerHigh,
                      foregroundColor: AppColors.onSurface,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusLg,
                        ),
                      ),
                      textStyle: AppTextStyles.labelMd(
                        color: AppColors.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: ElevatedButton.icon(
                    onPressed: onRevoke,
                    icon: const Icon(Icons.cancel_outlined, size: 16),
                    label: const Text('Revoke'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.errorContainer.withValues(
                        alpha: 0.25,
                      ),
                      foregroundColor: AppColors.errorSoft,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusLg,
                        ),
                      ),
                      textStyle: AppTextStyles.labelMd(
                        color: AppColors.errorSoft,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Revoke invitation confirmation bottom sheet matching `siterelay_pending_invitations`.
class RevokeInvitationSheet extends StatelessWidget {
  final PendingInvitationModel invitation;
  final VoidCallback onConfirmRevoke;

  const RevokeInvitationSheet({
    super.key,
    required this.invitation,
    required this.onConfirmRevoke,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.outlineVariant,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.errorContainer.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  child: const Icon(
                    Icons.warning_amber_rounded,
                    size: 26,
                    color: AppColors.errorSoft,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Revoke Invitation?',
                      style: AppTextStyles.headlineSm(),
                    ),
                    Text(
                      'DESTRUCTIVE ACTION',
                      style: AppTextStyles.labelSm(color: AppColors.errorSoft)
                          .copyWith(letterSpacing: 0.8),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      style: AppTextStyles.bodySm(),
                      children: [
                        const TextSpan(
                          text:
                              'Are you sure you want to revoke the invitation sent to ',
                        ),
                        TextSpan(
                          text: invitation.email,
                          style: AppTextStyles.dataMono(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const TextSpan(text: '?'),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      const Icon(
                        Icons.link_off,
                        size: 15,
                        color: AppColors.outline,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'The activation link will be invalidated immediately.',
                          style: AppTextStyles.bodySm(color: AppColors.outline),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              height: AppSpacing.inputHeight,
              child: ElevatedButton.icon(
                onPressed: () {
                  onConfirmRevoke();
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.person_remove_outlined, size: 18),
                label: const Text('Revoke Invitation'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.errorSoft,
                  foregroundColor: AppColors.onError,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  textStyle: AppTextStyles.labelLg(color: AppColors.onError),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              width: double.infinity,
              height: AppSpacing.inputHeight,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.surfaceContainer,
                  foregroundColor: AppColors.onSurface,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  textStyle: AppTextStyles.labelLg(),
                ),
                child: const Text('Keep Invitation'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
