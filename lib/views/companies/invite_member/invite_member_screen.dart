import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siterelay/utils/custom_msg.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/invitation_controller.dart';
import '../../../models/company_model.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import 'widgets/invite_role_selector_card.dart';

class InviteMemberScreen extends StatefulWidget {
  final CompanyBackEndModel company;
  const InviteMemberScreen({super.key, required this.company});

  @override
  State<InviteMemberScreen> createState() => _InviteMemberScreenState();
}

class _InviteMemberScreenState extends State<InviteMemberScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  CompanyRole _selectedRole = CompanyRole.member;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _selectRole(CompanyRole role) {
    setState(() => _selectedRole = role);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Invite Member', showBackButton: true),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.lg,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Invite a Team Member',
                      style: AppTextStyles.headlineMd(),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Send an invitation to join your company on SiteRelay.',
                      style: AppTextStyles.bodyMd(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    AppTextField(
                      label: 'Email Address',
                      hintText: 'colleague@example.com',
                      controller: _emailController,

                      prefixIcon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    Text('Company Role', style: AppTextStyles.labelLg()),
                    const SizedBox(height: AppSpacing.sm),

                    InviteRoleSelectorCard(
                      title: 'Member',
                      badgeLabel: 'Recommended',
                      isRecommended: true,
                      icon: Icons.person_outline,
                      description:
                          'Standard access to company projects and assigned tasks.',
                      isSelected: _selectedRole == CompanyRole.member,
                      onTap: () => _selectRole(CompanyRole.member),
                    ),

                    const SizedBox(height: AppSpacing.md),

                    InviteRoleSelectorCard(
                      title: 'Admin',
                      badgeLabel: 'Elevated',
                      icon: Icons.shield_outlined,
                      description:
                          'Manage company members, projects, and company settings.',
                      isSelected: _selectedRole == CompanyRole.admin,
                      onTap: () => _selectRole(CompanyRole.admin),
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusLg,
                              ),
                            ),
                            child: const Icon(
                              Icons.timer_outlined,
                              size: 18,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Invitation expires in 7 days',
                                  style: AppTextStyles.labelLg(),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Unaccepted invitations expire automatically.',
                                  style: AppTextStyles.bodySm(
                                    color: AppColors.outline,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Consumer<InvitationController>(
        builder: (context, controller, child) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: PrimaryButton(
              title: 'Send Invitation',
              foregroundColor: AppColors.primaryWhite,
              height: AppSpacing.inputHeight,
              isLoading: controller.isSending,
              onPressed: controller.isSending
                  ? null
                  : () async {
                      final success = await controller.sendInvitation(
                        companyId: widget.company.id,
                        email: _emailController.text.trim(),
                        role: _selectedRole.name,
                      );

                      if (!context.mounted) return;

                      if (success) {
                        showCustomMsg(
                          controller.emailSent == true
                              ? 'Invitation sent successfully.'
                              : 'Invitation created, but email could not be sent.',
                          context,
                        );

                        Navigator.pop(context);
                      } else {
                        showCustomErrorMsg(
                          controller.errorMessage ??
                              'Failed to send invitation.',
                          context,
                        );
                      }
                    },
            ),
          );
        },
      ),
    );
  }
}
