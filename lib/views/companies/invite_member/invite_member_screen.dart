import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/company_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../utils/validators.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import 'widgets/invite_role_selector_card.dart';

/// Full-screen company member invitation flow (`siterelay_invite_member`).
class InviteMemberScreen extends StatefulWidget {
  const InviteMemberScreen({super.key});

  @override
  State<InviteMemberScreen> createState() => _InviteMemberScreenState();
}

class _InviteMemberScreenState extends State<InviteMemberScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  CompanyRole _selectedRole = CompanyRole.member;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onEmailChanged(String _) {
    setState(() {});
  }

  void _clearEmail() {
    _emailController.clear();
    setState(() {});
  }

  void _selectRole(CompanyRole role) {
    setState(() => _selectedRole = role);
  }

  void _cancel() {
    Navigator.of(context).pop();
  }

  Future<void> _submitInvite() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isSubmitting = true);

    final email = _emailController.text.trim();
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Invitation sent to $email')),
      );
    Navigator.of(context).pop();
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
              title: 'Invite Member',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const TelemetryStatusPill(
                            label: 'Workspace Live',
                            dotColor: AppColors.tertiary,
                            textColor: AppColors.tertiary,
                            useMonospace: false,
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                          ),
                          TextButton(
                            onPressed: _cancel,
                            child: Text(
                              'Cancel',
                              style: AppTextStyles.labelLg(
                                color: AppColors.outline,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusXl,
                          ),
                          border: Border.all(
                            color: AppColors.outlineVariant.withValues(
                              alpha: 0.25,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.verified_user_outlined,
                              size: 16,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                '${company.name} • Production SRE',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.labelMd(
                                  color: AppColors.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'Invite to Organization',
                        style: AppTextStyles.headlineMd(),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Grant secure workspace access to telemetry streams, active incidents, and operational coordination.',
                        style: AppTextStyles.bodyMd(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      AppTextField(
                        label: 'Email Address *',
                        trailingLabel: Text(
                          'Corporate SSO preferred',
                          style: AppTextStyles.labelSm(
                            color: AppColors.outline,
                          ),
                        ),
                        hintText: 'colleague@company.com',
                        controller: _emailController,
                        validator: Validators.email,
                        prefixIcon: Icons.mail_outline,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        onChanged: _onEmailChanged,
                        suffixIcon: _emailController.text.isNotEmpty
                            ? IconButton(
                                onPressed: _clearEmail,
                                icon: const Icon(
                                  Icons.close,
                                  size: 18,
                                  color: AppColors.outline,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.check_circle_outline,
                            size: 14,
                            color: AppColors.tertiary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Email domain verified with your identity provider',
                              style: AppTextStyles.bodySm(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        'Company Role *',
                        style: AppTextStyles.labelLg(),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      InviteRoleSelectorCard(
                        title: 'Member',
                        badgeLabel: 'Recommended',
                        isRecommended: true,
                        icon: Icons.person_outline,
                        description:
                            'Standard access to assigned services, telemetry dashboards, and incident response.',
                        isSelected: _selectedRole == CompanyRole.member,
                        onTap: () => _selectRole(CompanyRole.member),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      InviteRoleSelectorCard(
                        title: 'Admin',
                        badgeLabel: 'Elevated',
                        icon: Icons.shield_outlined,
                        description:
                            'Full control over workspace settings, billing, member permissions, and integrations.',
                        isSelected: _selectedRole == CompanyRole.admin,
                        onTap: () => _selectRole(CompanyRole.admin),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: Icon(
                              Icons.info_outline,
                              size: 15,
                              color: AppColors.outline,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Owner role cannot be assigned via invitation. Ownership must be transferred manually from workspace governance settings.',
                              style: AppTextStyles.bodySm(
                                color: AppColors.outline,
                              ),
                            ),
                          ),
                        ],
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
                                    'Invitation Link Expiry: 7 days',
                                    style: AppTextStyles.labelLg(),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Unaccepted invitations expire automatically to maintain workspace security.',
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
                      PrimaryButton(
                        title: 'Send Invitation',
                        leadingIcon: Icons.send_outlined,
                        backgroundColor: AppColors.primaryContainer,
                        foregroundColor: AppColors.onPrimaryContainer,
                        height: AppSpacing.inputHeight,
                        isLoading: _isSubmitting,
                        onPressed: _submitInvite,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SecondaryButton(
                        title: 'Cancel',
                        backgroundColor: AppColors.surfaceContainer,
                        foregroundColor: AppColors.onSurface,
                        onPressed: _cancel,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
