import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/company_model.dart';

void showMembersMoreSheet(BuildContext context) {
  final navigator = Navigator.of(context);
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusXxl),
      ),
    ),
    builder: (sheetContext) => MembersMoreSheet(
      onInviteFullScreen: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.inviteMember);
      },
      onOpenPendingInvitations: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.pendingInvitations);
      },
      onPreviewEmptyStates: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.companyEmptyStates);
      },
    ),
  );
}

void showMemberQuickActionsSheet(
  BuildContext context,
  CompanyMemberModel member, {
  required VoidCallback onToggleSuspend,
}) {
  final navigator = Navigator.of(context);
  final messenger = ScaffoldMessenger.of(context);
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusXxl),
      ),
    ),
    builder: (sheetContext) => MemberQuickActionsSheet(
      member: member,
      onViewDetails: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.memberDetails, arguments: member.id);
      },
      onToggleSuspend: () {
        Navigator.of(sheetContext).pop();
        final wasSuspended = member.isSuspended;
        onToggleSuspend();
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                wasSuspended
                    ? '${member.fullName} access restored'
                    : '${member.fullName} suspended',
              ),
            ),
          );
      },
    ),
  );
}

class CompanyMembersSummaryHeader extends StatelessWidget {
  final CompanyModel company;
  final VoidCallback onPendingTap;

  const CompanyMembersSummaryHeader({
    super.key,
    required this.company,
    required this.onPendingTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.secondaryContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Text(
              company.initials,
              style: AppTextStyles.labelLg(color: AppColors.primaryFixed),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        company.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.headlineSm().copyWith(
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusDefault,
                        ),
                      ),
                      child: Text(
                        '${company.planLabel.toUpperCase()} TIER',
                        style: AppTextStyles.dataMono(
                          fontSize: 10,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: onPendingTap,
                  child: Row(
                    children: [
                      Text(
                        '${company.memberCount} Total Members',
                        style: AppTextStyles.bodySm(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        '  •  ',
                        style: AppTextStyles.bodySm(color: AppColors.outline),
                      ),
                      Text(
                        '${company.pendingInvitationsCount} Pending',
                        style: AppTextStyles.labelMd(
                          color: AppColors.primary,
                        ).copyWith(fontSize: 12),
                      ),
                    ],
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

class ScaleUnitBanner extends StatelessWidget {
  final String companyShortName;
  final VoidCallback onQuickInvite;
  final VoidCallback onFullInvite;

  const ScaleUnitBanner({
    super.key,
    required this.companyShortName,
    required this.onQuickInvite,
    required this.onFullInvite,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: const Icon(
              Icons.group_add_outlined,
              size: 20,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: InkWell(
              onTap: onFullInvite,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Scale your SRE unit', style: AppTextStyles.labelLg()),
                  const SizedBox(height: 2),
                  Text(
                    'Invite responders to $companyShortName',
                    style: AppTextStyles.bodySm(color: AppColors.outline),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          ElevatedButton(
            onPressed: onQuickInvite,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryContainer,
              foregroundColor: AppColors.onPrimaryContainer,
              elevation: 0,
              minimumSize: const Size(0, 44),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 10,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
            ),
            child: Text(
              '+ Invite',
              style: AppTextStyles.labelMd(
                color: AppColors.onPrimaryContainer,
              ).copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class MemberSearchField extends StatelessWidget {
  final TextEditingController controller;
  final bool hasQuery;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const MemberSearchField({
    super.key,
    required this.controller,
    required this.hasQuery,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: AppTextStyles.bodyMd(),
      decoration: InputDecoration(
        hintText: 'Search by name or email...',
        hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
        filled: true,
        fillColor: AppColors.surfaceContainerLow,
        prefixIcon: const Icon(
          Icons.search,
          color: AppColors.outline,
          size: 20,
        ),
        suffixIcon: hasQuery
            ? IconButton(
                onPressed: onClear,
                icon: const Icon(
                  Icons.close,
                  size: 18,
                  color: AppColors.outline,
                ),
              )
            : null,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          borderSide: BorderSide(
            color: AppColors.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          borderSide: BorderSide(
            color: AppColors.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
      ),
    );
  }
}

class EmptyMembersSearchState extends StatelessWidget {
  final VoidCallback onResetFilters;

  const EmptyMembersSearchState({super.key, required this.onResetFilters});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xxl,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: const Icon(
              Icons.group_off,
              size: 26,
              color: AppColors.outline,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text('No members found', style: AppTextStyles.headlineSm()),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'No company members match your current search or role filter.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.lg),
          TextButton(
            onPressed: onResetFilters,
            child: Text(
              'Reset Filters',
              style: AppTextStyles.labelLg(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class MembersMoreSheet extends StatelessWidget {
  final VoidCallback onInviteFullScreen;
  final VoidCallback onOpenPendingInvitations;
  final VoidCallback onPreviewEmptyStates;

  const MembersMoreSheet({
    super.key,
    required this.onInviteFullScreen,
    required this.onOpenPendingInvitations,
    required this.onPreviewEmptyStates,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.person_add_outlined,
                color: AppColors.primary,
              ),
              title: Text(
                'Invite Member (Full Form)',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onInviteFullScreen,
            ),
            ListTile(
              leading: const Icon(
                Icons.mark_email_unread_outlined,
                color: AppColors.secondary,
              ),
              title: Text(
                'Pending Invitations',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onOpenPendingInvitations,
            ),
            ListTile(
              leading: const Icon(
                Icons.layers_clear_outlined,
                color: AppColors.tertiary,
              ),
              title: Text(
                'Preview Empty States',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewEmptyStates,
            ),
          ],
        ),
      ),
    );
  }
}

class MemberQuickActionsSheet extends StatelessWidget {
  final CompanyMemberModel member;
  final VoidCallback onViewDetails;
  final VoidCallback onToggleSuspend;

  const MemberQuickActionsSheet({
    super.key,
    required this.member,
    required this.onViewDetails,
    required this.onToggleSuspend,
  });

  @override
  Widget build(BuildContext context) {
    final isOwner = member.role == CompanyRole.owner;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.badge_outlined,
                color: AppColors.primary,
              ),
              title: Text(
                'View Member Details',
                style: AppTextStyles.labelLg(),
              ),
              subtitle: Text(
                member.email,
                style: AppTextStyles.bodySm(color: AppColors.outline),
              ),
              onTap: onViewDetails,
            ),
            if (!isOwner)
              ListTile(
                leading: Icon(
                  member.isSuspended
                      ? Icons.check_circle_outline
                      : Icons.pause_circle_outline,
                  color: member.isSuspended
                      ? AppColors.tertiary
                      : AppColors.warning,
                ),
                title: Text(
                  member.isSuspended
                      ? 'Restore Member Access'
                      : 'Suspend Member',
                  style: AppTextStyles.labelLg(),
                ),
                onTap: onToggleSuspend,
              ),
          ],
        ),
      ),
    );
  }
}
