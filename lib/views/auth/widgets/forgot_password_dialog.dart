import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/text_fields/app_text_field.dart';

/// Frontend-only password recovery modal dialog for the Login screen.
class ForgotPasswordDialog extends StatefulWidget {
  final String initialEmail;
  final Future<void> Function(String email) onSubmit;

  const ForgotPasswordDialog({
    super.key,
    required this.initialEmail,
    required this.onSubmit,
  });

  @override
  State<ForgotPasswordDialog> createState() => _ForgotPasswordDialogState();
}

class _ForgotPasswordDialogState extends State<ForgotPasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  bool _isSubmitting = false;
  bool _sent = false;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleSend() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isSubmitting = true);
    await widget.onSubmit(_emailController.text.trim());
    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      _sent = true;
    });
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
        child: _sent
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.mark_email_read_outlined,
                    size: 40,
                    color: AppColors.tertiary,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('Reset Link Sent', style: AppTextStyles.headlineSm()),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'A mock recovery instruction has been dispatched to ${_emailController.text.trim()}.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySm(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  PrimaryButton(
                    title: 'Back to Sign In',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              )
            : Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Reset Password', style: AppTextStyles.headlineSm()),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Enter your work email to receive a password recovery link.',
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppTextField(
                      label: 'Work Email',
                      hintText: 'alex.morgan@company.com',
                      controller: _emailController,
                      prefixIcon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                      validator: Validators.email,
                      fillColor: AppColors.surfaceContainerLow,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    PrimaryButton(
                      title: 'Send Recovery Link',
                      isLoading: _isSubmitting,
                      onPressed: _handleSend,
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
