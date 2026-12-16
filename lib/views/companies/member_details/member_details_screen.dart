import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/company_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import 'widgets/member_detail_sections.dart';
import 'widgets/member_governance_section.dart';

/// Company member profile & governance actions (`siterelay_member_details`).
class MemberDetailsScreen extends StatefulWidget {
  final String? memberId;

  const MemberDetailsScreen({super.key, this.memberId});

  @override
  State<MemberDetailsScreen> createState() => _MemberDetailsScreenState();
}

class _MemberDetailsScreenState extends State<MemberDetailsScreen> {
  CompanyMemberModel? _member;
  bool _emailCopied = false;
  bool _roleDrawerOpen = false;

  @override
  void initState() {
    super.initState();
    _member = _resolveInitialMember();
  }

  CompanyMemberModel? _resolveInitialMember() {
    if (AppLists.companyMembers.isEmpty) return null;
    if (widget.memberId == null) return AppLists.companyMembers.first;
    for (final member in AppLists.companyMembers) {
      if (member.id == widget.memberId) return member;
    }
    return AppLists.companyMembers.first;
  }

  Future<void> _copyEmail(String email) async {
    await Clipboard.setData(ClipboardData(text: email));
    if (!mounted) return;
    setState(() => _emailCopied = true);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Copied $email to clipboard')));
  }

  void _toggleRoleDrawer() {
    setState(() => _roleDrawerOpen = !_roleDrawerOpen);
  }

  void _showOwnerProtectedNotice() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Owner role requires manual ownership transfer.'),
        ),
      );
  }

  void _updateMemberRole(CompanyRole nextRole) {
    final current = _member;
    if (current == null || current.role == CompanyRole.owner) return;
    setState(() {
      _member = current.copyWith(role: nextRole);
      _roleDrawerOpen = false;
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '${current.fullName} role updated to ${nextRole.name.toUpperCase()}',
          ),
        ),
      );
  }

  void _toggleSuspend() {
    final current = _member;
    if (current == null || current.role == CompanyRole.owner) return;
    final wasSuspended = current.isSuspended;
    setState(() {
      _member = current.copyWith(
        status: wasSuspended ? MemberStatus.active : MemberStatus.suspended,
      );
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            wasSuspended
                ? '${current.fullName} access restored'
                : '${current.fullName} membership suspended',
          ),
        ),
      );
  }

  Future<void> _confirmRemove(CompanyMemberModel member) async {
    if (member.role == CompanyRole.owner) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              'Company Owner cannot be removed until ownership is transferred.',
            ),
          ),
        );
      return;
    }

    final confirmed = await showRemoveMemberDialog(context, member);
    if (!confirmed || !mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${member.fullName} removed from workspace')),
      );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final member = _member;

    if (member == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Member Details', showBackButton: true),
              Expanded(
                child: Center(child: Text('Member record unavailable')),
              ),
            ],
          ),
        ),
      );
    }

    final isOwner = member.role == CompanyRole.owner;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Member Details',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.md,
                  AppSpacing.screenMargin,
                  AppSpacing.xl,
                ),
                child: Column(
                  children: [
                    MemberIdentityCard(
                      member: member,
                      emailCopied: _emailCopied,
                      onCopyEmail: () => _copyEmail(member.email),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    MemberFootprintSection(member: member),
                    const SizedBox(height: AppSpacing.xl),
                    MemberGovernanceSection(
                      member: member,
                      roleDrawerOpen: _roleDrawerOpen,
                      onToggleRoleDrawer: _toggleRoleDrawer,
                      onRoleSelected: _updateMemberRole,
                      onToggleSuspend: _toggleSuspend,
                      onRemoveHighlight: () => _confirmRemove(member),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.md,
                AppSpacing.screenMargin,
                AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.96),
                border: Border(
                  top: BorderSide(
                    color: AppColors.outlineVariant.withValues(alpha: 0.2),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      title: 'Change Role',
                      onPressed: isOwner
                          ? _showOwnerProtectedNotice
                          : _toggleRoleDrawer,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: SizedBox(
                      height: AppSpacing.secondaryButtonHeight,
                      child: ElevatedButton(
                        onPressed: () => _confirmRemove(member),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.errorSoft,
                          foregroundColor: AppColors.onError,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusXl,
                            ),
                          ),
                        ),
                        child: Text(
                          'Remove from Company',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.labelMd(
                            color: AppColors.onError,
                          ).copyWith(fontWeight: FontWeight.w700),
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
