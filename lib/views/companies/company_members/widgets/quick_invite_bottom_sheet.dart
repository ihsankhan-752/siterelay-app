import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/company_model.dart';
import '../../../../utils/validators.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../widgets/text_fields/app_text_field.dart';

void showQuickInviteBottomSheet(
  BuildContext context, {
  required String companyShortName,
  required void Function(String email, CompanyRole role) onSendInvite,
}) {
  final messenger = ScaffoldMessenger.of(context);
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusXxl),
      ),
    ),
    builder: (sheetContext) => QuickInviteBottomSheet(
      companyShortName: companyShortName,
      onSendInvite: (email, role) {
        onSendInvite(email, role);
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text('Invitation sent to $email')),
          );
      },
    ),
  );
}

/// Quick invite modal bottom sheet triggered from Company Members.
class QuickInviteBottomSheet extends StatefulWidget {
  final String companyShortName;
  final void Function(String email, CompanyRole role) onSendInvite;

  const QuickInviteBottomSheet({
    super.key,
    required this.companyShortName,
    required this.onSendInvite,
  });

  @override
  State<QuickInviteBottomSheet> createState() => _QuickInviteBottomSheetState();
}

class _QuickInviteBottomSheetState extends State<QuickInviteBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  CompanyRole _selectedRole = CompanyRole.member;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.onSendInvite(_emailController.text.trim(), _selectedRole);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.lg + MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.outline,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Invite to ${widget.companyShortName}',
                    style: AppTextStyles.headlineSm(),
                  ),
                  Material(
                    color: AppColors.surfaceContainer,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Navigator.of(context).pop(),
                      child: const SizedBox(
                        width: 32,
                        height: 32,
                        child: Icon(
                          Icons.close,
                          size: 18,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: 'Email Address',
                hintText: 'colleague@acme-corp.com',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                fillColor: AppColors.surfaceContainer,
                validator: Validators.email,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Select Role',
                style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: SheetRoleToggle(
                      icon: Icons.shield_outlined,
                      label: 'Member',
                      isSelected: _selectedRole == CompanyRole.member,
                      onTap: () =>
                          setState(() => _selectedRole = CompanyRole.member),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs + 2),
                  Expanded(
                    child: SheetRoleToggle(
                      icon: Icons.security,
                      label: 'Admin',
                      isSelected: _selectedRole == CompanyRole.admin,
                      onTap: () =>
                          setState(() => _selectedRole = CompanyRole.admin),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                title: 'Send Invitation',
                leadingIcon: Icons.send,
                height: AppSpacing.inputHeight,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SheetRoleToggle extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const SheetRoleToggle({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isSelected ? AppColors.primary : AppColors.surfaceContainer;
    final fg = isSelected ? AppColors.onPrimary : AppColors.onSurfaceVariant;
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: SizedBox(
          height: 44,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: fg),
              const SizedBox(width: 6),
              Text(label, style: AppTextStyles.labelMd(color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}
