import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../widgets/carousel_dots_indicator.dart';
import 'widgets/onboarding_burndown_preview.dart';
import 'widgets/onboarding_chip.dart';
import 'widgets/onboarding_feature_card.dart';
import 'widgets/onboarding_team_sync_banner.dart';
import 'widgets/onboarding_top_bar.dart';
import 'widgets/onboarding_velocity_preview.dart';

/// Feature showcase screen introducing organizations, projects, and tasks (`siterelay_onboarding`).
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            OnboardingTopBar(
              onSkip: () {
                Navigator.of(context).pushReplacementNamed(AppRoutes.login);
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TelemetryStatusPill(
                      label: 'ONBOARDING 03/03',
                      dotColor: AppColors.primary,
                      textColor: AppColors.primary,
                      useMonospace: false,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Everything Your Team Needs.',
                      style: AppTextStyles.headlineLg(),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'A single mobile command center built for high-performance '
                      'project execution and site telemetry.',
                      style: AppTextStyles.bodyMd(color: AppColors.outline),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    const OnboardingFeatureCard(
                      icon: Icons.corporate_fare,
                      iconColor: AppColors.primary,
                      title: 'Manage Your Company',
                      tag: 'ORG',
                      description:
                          'Structure departments, onboard employees, and '
                          'maintain role-based governance across multiple '
                          'entities.',
                      footer: Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        children: [
                          OnboardingChip(
                            showDot: true,
                            iconColor: AppColors.tertiary,
                            label: 'Multi-Tenant Root',
                          ),
                          OnboardingChip(
                            icon: Icons.verified_user_outlined,
                            iconColor: AppColors.primary,
                            label: 'RBAC Enforced',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const OnboardingFeatureCard(
                      icon: Icons.view_kanban_outlined,
                      iconColor: AppColors.secondaryFixed,
                      title: 'Organize Projects',
                      tag: 'AGILE',
                      description:
                          'Group initiatives into clear milestones, allocate '
                          'project teams, and monitor deadlines effortlessly.',
                      footer: OnboardingVelocityPreview(),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const OnboardingFeatureCard(
                      icon: Icons.show_chart,
                      iconColor: AppColors.tertiary,
                      title: 'Track Tasks and Progress',
                      tag: 'LIVE',
                      isLiveTag: true,
                      description:
                          'Assign actionable tasks, log daily blocker relays, '
                          'and watch burndown velocity in real-time.',
                      footer: OnboardingBurndownPreview(),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const OnboardingTeamSyncBanner(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.sm,
                AppSpacing.screenMargin,
                AppSpacing.lg,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CarouselDotsIndicator(count: 3, activeIndex: 0),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    title: 'Get Started',
                    trailingIcon: Icons.arrow_forward,
                    onPressed: () {
                      Navigator.of(context).pushNamed(AppRoutes.register);
                    },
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
