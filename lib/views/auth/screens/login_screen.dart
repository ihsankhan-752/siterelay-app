import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/auth_controller.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import '../widgets/auth_divider.dart';
import '../widgets/auth_error_banner.dart';
import '../widgets/auth_header_bar.dart';
import '../widgets/forgot_password_dialog.dart';
import '../widgets/remember_me_checkbox.dart';
import '../widgets/social_auth_row.dart';

/// User sign-in screen (`siterelay_login`).
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(
    text: 'alex.morgan@cloudscale.io',
  );
  final _passwordController = TextEditingController(text: 'SuperSecret2024!');
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn(AuthController authController) async {
    authController.clearError();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final success = await authController.login(
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted || !success || authController.currentUser == null) return;

    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRoutes.mainShell, (route) => false);
  }

  Future<void> _handleProviderSignIn(
    AuthController authController,
    String provider,
  ) async {
    authController.clearError();
    final success = await authController.signInWithProvider(provider);
    if (!mounted || !success || authController.currentUser == null) return;

    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRoutes.mainShell, (route) => false);
  }

  void _openForgotPasswordDialog(AuthController authController) {
    showDialog<void>(
      context: context,
      builder: (_) => ForgotPasswordDialog(
        initialEmail: _emailController.text.trim(),
        onSubmit: authController.requestPasswordReset,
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
              const AuthHeaderBar(),
              const SizedBox(height: AppSpacing.xl),
              Text('Welcome Back', style: AppTextStyles.headlineLg()),
              const SizedBox(height: 6),
              Text(
                'Sign in to continue to your workspace.',
                style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    AppTextField(
                      label: 'Work Email',
                      hintText: 'alex.morgan@company.com',
                      controller: _emailController,
                      prefixIcon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      validator: Validators.email,
                      onChanged: (_) => authController.clearError(),
                    ),
                    const SizedBox(height: AppSpacing.lg + 4),
                    AppTextField(
                      label: 'Password',
                      hintText: '••••••••••••',
                      controller: _passwordController,
                      prefixIcon: Icons.lock_outline,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      validator: Validators.password,
                      onChanged: (_) => authController.clearError(),
                      onFieldSubmitted: (_) => _handleSignIn(authController),
                      suffixIcon: IconButton(
                        tooltip: 'Toggle password visibility',
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 20,
                          color: AppColors.outline,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RememberMeCheckbox(
                          value: authController.rememberMe,
                          onToggle: authController.toggleRememberMe,
                        ),
                        TextButton(
                          onPressed: () =>
                              _openForgotPasswordDialog(authController),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.xs,
                            ),
                          ),
                          child: Text(
                            'Forgot password?',
                            style: AppTextStyles.labelMd(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (authController.errorMessage != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      AuthErrorBanner(message: authController.errorMessage!),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    PrimaryButton(
                      title: 'Sign In',
                      trailingIcon: Icons.arrow_forward,
                      height: AppSpacing.inputHeight,
                      isLoading: authController.isLoading,
                      onPressed: () => _handleSignIn(authController),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl + 4),
              const AuthDivider(),
              const SizedBox(height: AppSpacing.xl),
              SocialAuthRow(
                onGoogleTap: authController.isLoading
                    ? null
                    : () => _handleProviderSignIn(authController, 'Google'),
                onEnterpriseSsoTap: authController.isLoading
                    ? null
                    : () => _handleProviderSignIn(
                        authController,
                        'Enterprise SSO',
                      ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Center(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: AppTextStyles.bodyMd(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.of(
                          context,
                        ).pushReplacementNamed(AppRoutes.register);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 6,
                        ),
                        child: Text(
                          'Register',
                          style: AppTextStyles.labelLg(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.tertiary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    'ALL SYSTEMS OPERATIONAL',
                    style: AppTextStyles.dataMono(
                      fontSize: 10,
                      color: AppColors.onSurfaceVariant,
                      letterSpacing: 0.8,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
