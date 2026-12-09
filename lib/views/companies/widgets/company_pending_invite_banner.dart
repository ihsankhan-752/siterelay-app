import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/company_model.dart';

/// Pending workspace invitation banner inside the Company Selector.
class CompanyPendingInviteBanner extends StatelessWidget {
  final CompanyInviteModel invite;
  final int totalPending;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  const CompanyPendingInviteBanner({
    super.key,
    required this.invite,
    required this.totalPending,
    required this.onAccept,
    required this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md + 2),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.tertiary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    '$totalPending PENDING INVITATION',
                    style: AppTextStyles.labelSm(color: AppColors.tertiary)
                        .copyWith(letterSpacing: 0.7),
                  ),
                ],
              ),
              Text(
                invite.timeAgo,
                style: AppTextStyles.labelSm(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: const Icon(
                  Icons.domain_verification_outlined,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.sm + 2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      invite.companyName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelMd(color: AppColors.onSurface),
                    ),
                    RichText(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      text: TextSpan(
                        style: AppTextStyles.bodySm(),
                        children: [
                          const TextSpan(text: 'Invited you as '),
                          TextSpan(
                            text: invite.invitedRole,
                            style: AppTextStyles.labelMd(
                              color: AppColors.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              _BannerActionButton(
                label: 'Decline',
                isPrimary: false,
                onTap: onDecline,
              ),
              const SizedBox(width: 6),
              _BannerActionButton(
                label: 'Accept',
                isPrimary: true,
                onTap: onAccept,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BannerActionButton extends StatelessWidget {
  final String label;
  final bool isPrimary;
  final VoidCallback onTap;

  const _BannerActionButton({
    required this.label,
    required this.isPrimary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isPrimary ? AppColors.primary : AppColors.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Text(
            label,
            style: AppTextStyles.labelSm(
              color: isPrimary ? AppColors.onPrimary : AppColors.errorSoft,
            ),
          ),
        ),
      ),
    );
  }
}
