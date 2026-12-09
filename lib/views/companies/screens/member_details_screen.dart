import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../models/company_model.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/member_detail_sections.dart';
import '../widgets/member_governance_section.dart';

/// Company member profile & governance actions (`siterelay_member_details`).
class MemberDetailsScreen extends StatefulWidget {
  final String? memberId;

  const MemberDetailsScreen({super.key, this.memberId});

  @override
  State<MemberDetailsScreen> createState() => _MemberDetailsScreenState();
}

class _MemberDetailsScreenState extends State<MemberDetailsScreen> {
  bool _emailCopied = false;
  bool _roleDrawerOpen = false;

  Future<void> _copyEmail(String email) async {
    await Clipboard.setData(ClipboardData(text: email));
    if (!mounted) return;
    setState(() => _emailCopied = true);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Copied $email to clipboard')),
      );
  }

  Future<void> _confirmRemove(
    BuildContext context,
    CompanyController controller,
    CompanyMemberModel member,
  ) async {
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

    if (confirmed != true || !context.mounted) return;
    controller.removeMember(member.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${member.fullName} removed from workspace')),
      );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CompanyController>();
    final member = controller.getMemberById(widget.memberId ?? '') ??
        (controller.members.isNotEmpty ? controller.members.first : null);

    if (member == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Member Details', showBackButton: true),
              Expanded(
                child: Center(
                  child: Text('Member record unavailable'),
                ),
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
                      onToggleRoleDrawer: () {
                        setState(() => _roleDrawerOpen = !_roleDrawerOpen);
                      },
                      onRoleSelected: (nextRole) {
                        controller.updateMemberRole(member.id, nextRole);
                        setState(() => _roleDrawerOpen = false);
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                '${member.fullName} role updated to ${nextRole.name.toUpperCase()}',
                              ),
                            ),
                          );
                      },
                      onToggleSuspend: () {
                        controller.toggleSuspendMember(member.id);
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                member.isSuspended
                                    ? '${member.fullName} access restored'
                                    : '${member.fullName} membership suspended',
                              ),
                            ),
                          );
                      },
                      onRemoveHighlight: () =>
                          _confirmRemove(context, controller, member),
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
                          ? () {
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Owner role requires manual ownership transfer.',
                                    ),
                                  ),
                                );
                            }
                          : () {
                              setState(
                                () => _roleDrawerOpen = !_roleDrawerOpen,
                              );
                            },
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: SizedBox(
                      height: AppSpacing.secondaryButtonHeight,
                      child: ElevatedButton(
                        onPressed: () =>
                            _confirmRemove(context, controller, member),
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
