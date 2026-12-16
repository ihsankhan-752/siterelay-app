import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/company_model.dart';

/// Member roster list item matching `siterelay_company_members/code.html`.
class CompanyMemberCard extends StatelessWidget {
  final CompanyMemberModel member;
  final VoidCallback onTap;
  final VoidCallback onMoreTap;

  const CompanyMemberCard({
    super.key,
    required this.member,
    required this.onTap,
    required this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSuspended = member.isSuspended;
    final isOwner = member.role == CompanyRole.owner;
    final isAdmin = member.role == CompanyRole.admin;

    final (badgeLabel, badgeBg, badgeFg) = isSuspended
        ? (
            'SUSPENDED',
            AppColors.errorContainer.withValues(alpha: 0.4),
            AppColors.errorSoft,
          )
        : isOwner
            ? (
                'OWNER',
                AppColors.primary.withValues(alpha: 0.2),
                AppColors.primary,
              )
            : isAdmin
                ? (
                    'ADMIN',
                    AppColors.secondaryContainer.withValues(alpha: 0.4),
                    AppColors.secondary,
                  )
                : (
                    'MEMBER',
                    AppColors.surfaceContainerHigh,
                    AppColors.onSurfaceVariant,
                  );

    return Opacity(
      opacity: isSuspended ? 0.85 : 1.0,
      child: Material(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: isOwner
                            ? const LinearGradient(
                                begin: Alignment.bottomLeft,
                                end: Alignment.topRight,
                                colors: [
                                  AppColors.secondaryContainer,
                                  AppColors.primaryContainer,
                                  AppColors.primary,
                                ],
                              )
                            : null,
                        color: isOwner
                            ? null
                            : (isAdmin
                                ? AppColors.surfaceContainerHigh
                                : AppColors.surfaceContainerLow),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      child: Text(
                        member.initials,
                        style: AppTextStyles.headlineSm(
                          color: isOwner
                              ? AppColors.onPrimary
                              : isAdmin
                                  ? AppColors.secondary
                                  : isSuspended
                                      ? AppColors.outline
                                      : AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: Container(
                        width: 14,
                        height: 14,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: AppColors.surfaceContainer,
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: isSuspended
                                ? AppColors.errorSoft
                                : AppColors.tertiary,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            member.fullName,
                            style: AppTextStyles.headlineSm().copyWith(
                              fontSize: 16,
                            ),
                          ),
                          if (member.isCurrentUser)
                            Text(
                              '(You)',
                              style: AppTextStyles.labelSm(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: badgeBg,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              badgeLabel,
                              style: AppTextStyles.labelSm(color: badgeFg),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        member.email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodySm(),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Member options',
                  onPressed: onMoreTap,
                  icon: const Icon(
                    Icons.more_vert,
                    size: 20,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
