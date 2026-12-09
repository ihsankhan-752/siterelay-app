import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/auth_controller.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../widgets/carousel_dots_indicator.dart';
import '../widgets/welcome_hero_card.dart';
import '../widgets/welcome_top_bar.dart';

/// Welcome screen introducing SiteRelay value proposition (`siterelay_welcome`).
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _showLanguageSheet(BuildContext context, AuthController controller) {
    const languages = ['EN', 'ES', 'DE', 'FR'];
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Workspace Language', style: AppTextStyles.headlineSm()),
              const SizedBox(height: AppSpacing.md),
              ...languages.map(
                (lang) => ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  title: Text(lang, style: AppTextStyles.labelLg()),
                  trailing: controller.selectedLanguage == lang
                      ? const Icon(Icons.check, color: AppColors.primary)
                      : null,
                  onTap: () {
                    controller.setLanguage(lang);
                    Navigator.of(sheetContext).pop();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedLanguage = context.select<AuthController, String>(
      (controller) => controller.selectedLanguage,
    );

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenMargin,
              vertical: AppSpacing.sm,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight - 16),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    WelcomeTopBar(
                      selectedLanguage: selectedLanguage,
                      onLanguageTap: () => _showLanguageSheet(
                        context,
                        context.read<AuthController>(),
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(height: AppSpacing.md),
                    const WelcomeHeroCard(),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      'Manage Work.\nAchieve More.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headlineLg().copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 310),
                      child: Text(
                        'SiteRelay unifies your organizations, project teams, and '
                        'delivery pipelines into one seamless mobile workspace.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMd(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const CarouselDotsIndicator(count: 3, activeIndex: 0),
                    const Spacer(),
                    const SizedBox(height: AppSpacing.lg),
                    PrimaryButton(
                      title: 'Get Started',
                      trailingIcon: Icons.arrow_forward,
                      onPressed: () {
                        Navigator.of(context).pushNamed(AppRoutes.onboarding);
                      },
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    SecondaryButton(
                      title: 'I Already Have an Account',
                      onPressed: () {
                        Navigator.of(context).pushNamed(AppRoutes.login);
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
