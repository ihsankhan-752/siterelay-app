import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../utils/validators.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../widgets/text_fields/app_text_field.dart';

Future<void> showJoinInviteCodeDialog(BuildContext context) async {
  final code = await showDialog<String>(
    context: context,
    builder: (_) => const JoinInviteCodeDialog(),
  );
  if (!context.mounted || code == null) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Invite code "$code" verified (mock mode).')),
  );
}

/// Modal dialog for joining a company workspace with an invite code.
class JoinInviteCodeDialog extends StatefulWidget {
  const JoinInviteCodeDialog({super.key});

  @override
  State<JoinInviteCodeDialog> createState() => _JoinInviteCodeDialogState();
}

class _JoinInviteCodeDialogState extends State<JoinInviteCodeDialog> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(_codeController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Join with Invite Code', style: AppTextStyles.headlineSm()),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Enter the workspace token shared by your organization admin.',
                style: AppTextStyles.bodySm(),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                label: 'Workspace Invite Code',
                hintText: 'e.g. SR-HYPERION-842',
                controller: _codeController,
                prefixIcon: Icons.key_outlined,
                fillColor: AppColors.surfaceContainerLow,
                validator: (value) => Validators.requiredField(
                  value,
                  fieldName: 'Invite code',
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              PrimaryButton(
                title: 'Join Workspace',
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
