import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/auth_controller.dart';
import '../../../utils/validators.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/cards/app_surface_card.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import '../widgets/auth_error_banner.dart';
import '../widgets/auth_header_bar.dart';
import '../widgets/cluster_assignment_banner.dart';
import '../widgets/password_strength_meter.dart';
import '../widgets/terms_agreement_tile.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController(text: 'RelayOps#2024');
  final _confirmPasswordController = TextEditingController(
    text: 'RelayOps#2024',
  );

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister(AuthController authController) async {
    authController.clearError();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final success = await authController.register(
      fullName: _fullNameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted || !success || authController.currentUser == null) return;

    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRoutes.mainShell, (route) => false);
  }

  void _showPolicyNotice(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title preview will open in the Settings module.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authController = context.watch<AuthController>();

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenMargin,
            AppSpacing.sm,
            AppSpacing.screenMargin,
            AppSpacing.xxl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AuthHeaderBar(
                showBrandTitlePill: true,
                isBackBtnRequired: false,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppSurfaceCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TelemetryStatusPill(
                      label: 'SRE Workspace',
                      dotColor: AppColors.tertiary,
                      textColor: AppColors.secondary,
                      backgroundColor: AppColors.secondaryContainer.withValues(
                        alpha: 0.4,
                      ),
                      useMonospace: false,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Create Your Account',
                      style: AppTextStyles.headlineLg(),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Start collaborating with your organization in minutes.',
                      style: AppTextStyles.bodyMd(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    AppTextField(
                      label: 'Full Name',
                      hintText: 'Alex Morgan',
                      controller: _fullNameController,
                      prefixIcon: Icons.person_outline,
                      fillColor: AppColors.surfaceContainer,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.name],
                      validator: Validators.fullName,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      label: 'Work Email',
                      trailingLabel: Text(
                        'Verified Domain',
                        style: AppTextStyles.labelSm(color: AppColors.tertiary),
                      ),
                      hintText: 'alex@acme-corp.com',
                      controller: _emailController,
                      prefixIcon: Icons.mail_outline,
                      fillColor: AppColors.surfaceContainer,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      validator: Validators.email,
                      onChanged: (_) => authController.clearError(),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      label: 'Password',
                      hintText: 'Min. 8 characters',
                      controller: _passwordController,
                      prefixIcon: Icons.lock_outline,
                      fillColor: AppColors.surfaceContainer,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.next,
                      validator: Validators.password,
                      onChanged: (_) => setState(() {}),
                      suffixIcon: IconButton(
                        tooltip: 'Toggle password visibility',
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          size: 20,
                          color: AppColors.outline,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    PasswordStrengthMeter(password: _passwordController.text),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      label: 'Confirm Password',
                      hintText: 'Re-enter password',
                      controller: _confirmPasswordController,
                      prefixIcon: Icons.lock_reset_outlined,
                      fillColor: AppColors.surfaceContainer,
                      obscureText: _obscureConfirmPassword,
                      textInputAction: TextInputAction.done,
                      validator: (value) => Validators.confirmPassword(
                        value,
                        _passwordController.text,
                      ),
                      suffixIcon: IconButton(
                        tooltip: 'Toggle confirm password visibility',
                        onPressed: () {
                          setState(
                            () => _obscureConfirmPassword =
                                !_obscureConfirmPassword,
                          );
                        },
                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          size: 20,
                          color: AppColors.outline,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TermsAgreementTile(
                      accepted: authController.acceptedTerms,
                      onToggle: authController.toggleAcceptedTerms,
                      onTermsTap: () => _showPolicyNotice('Terms of Service'),
                      onPrivacyTap: () => _showPolicyNotice('Privacy Policy'),
                    ),
                    if (authController.errorMessage != null) ...[
                      const SizedBox(height: AppSpacing.md),
                      AuthErrorBanner(message: authController.errorMessage!),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    PrimaryButton(
                      title: 'Create Account',
                      leadingIcon: Icons.how_to_reg_outlined,
                      isLoading: authController.isLoading,
                      onPressed: () => _handleRegister(authController),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const ClusterAssignmentBanner(),
              const SizedBox(height: AppSpacing.xl),
              Center(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: AppTextStyles.bodyMd(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.of(
                          context,
                        ).pushReplacementNamed(AppRoutes.login);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 6,
                        ),
                        child: Text(
                          'Sign In',
                          style: AppTextStyles.labelLg(
                            color: AppColors.primary,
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
      ),
    );
  }
}
