import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/membership_model.dart';

class CompanyMemberCard extends StatelessWidget {
  final MembershipModel member;
  final VoidCallback onTap;

  const CompanyMemberCard({
    super.key,
    required this.member,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final name = member.member?.name.trim() ?? '';
    final email = member.member?.email ?? '';

    final role = member.roleInCompany.toLowerCase();
    final status = member.status.toLowerCase();

    final isSuspended = status == 'suspended';
    final isOwner = role == 'owner';
    final isAdmin = role == 'admin';

    final initials = name.isEmpty
        ? '?'
        : name
              .split(RegExp(r'\s+'))
              .where((part) => part.isNotEmpty)
              .take(2)
              .map((part) => part[0].toUpperCase())
              .join();

    final (badgeLabel, badgeBg, badgeFg) = isSuspended
        ? (
            'SUSPENDED',
            AppColors.errorContainer.withValues(alpha: 0.4),
            AppColors.errorSoft,
          )
        : isOwner
        ? ('OWNER', AppColors.primary.withValues(alpha: 0.2), AppColors.primary)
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
                        initials,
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
                            name.isEmpty ? 'Unknown Member' : name,
                            style: AppTextStyles.headlineSm().copyWith(
                              fontSize: 16,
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
                        email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
    );
  }
}
