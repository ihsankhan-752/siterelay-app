import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/profile_controller.dart';
import '../../../models/profile_settings_model.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/appearance_widgets.dart';

/// Appearance Settings screen matching `siterelay_appearance_settings`.
class AppearanceSettingsScreen extends StatefulWidget {
  const AppearanceSettingsScreen({super.key});

  @override
  State<AppearanceSettingsScreen> createState() =>
      _AppearanceSettingsScreenState();
}

class _AppearanceSettingsScreenState extends State<AppearanceSettingsScreen> {
  late AppAppearanceMode _draftMode;
  bool _appliedFeedback = false;

  @override
  void initState() {
    super.initState();
    _draftMode = context.read<ProfileController>().profile.appearanceMode;
  }

  Future<void> _applyTheme() async {
    context.read<ProfileController>().setAppearanceMode(_draftMode);
    setState(() => _appliedFeedback = true);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '${_modeName(_draftMode)} Mode applied & synced to relay profile',
          ),
        ),
      );
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (mounted) setState(() => _appliedFeedback = false);
  }

  String _modeName(AppAppearanceMode mode) => switch (mode) {
        AppAppearanceMode.dark => 'Dark',
        AppAppearanceMode.light => 'Light',
        AppAppearanceMode.system => 'System',
      };

  @override
  Widget build(BuildContext context) {
    final activeLabel = _modeName(_draftMode);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Appearance Settings',
              showBackButton: true,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  const _VisualSystemIntroCard(),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'THEME SELECTION',
                        style: AppTextStyles.labelLg(),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Active: $activeLabel Mode',
                            style: AppTextStyles.labelSm(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppearanceThemeOptionCard(
                    mode: AppAppearanceMode.dark,
                    title: 'Dark Mode',
                    badgeText: 'Recommended',
                    description:
                        'Deep navy and charcoal surfaces optimized for OLED displays and nocturnal incident management.',
                    isSelected: _draftMode == AppAppearanceMode.dark,
                    onTap: () =>
                        setState(() => _draftMode = AppAppearanceMode.dark),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppearanceThemeOptionCard(
                    mode: AppAppearanceMode.light,
                    title: 'Light Mode',
                    description:
                        'Crisp high-contrast surfaces designed for harsh daylight, glare mitigation, and daytime auditing.',
                    isSelected: _draftMode == AppAppearanceMode.light,
                    onTap: () =>
                        setState(() => _draftMode = AppAppearanceMode.light),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppearanceThemeOptionCard(
                    mode: AppAppearanceMode.system,
                    title: 'Match System',
                    description:
                        'Automatically switches between dark and light modes aligned with your device OS scheduler.',
                    isSelected: _draftMode == AppAppearanceMode.system,
                    onTap: () =>
                        setState(() => _draftMode = AppAppearanceMode.system),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const BrandAccentSpectrumCard(),
                  const SizedBox(height: AppSpacing.lg),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.sync,
                          size: 18,
                          color: AppColors.tertiary,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Theme preferences are saved automatically and synchronized across relay clients.',
                            style: AppTextStyles.bodySm(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    title: _appliedFeedback
                        ? 'Theme Applied'
                        : 'Apply $activeLabel Mode',
                    leadingIcon:
                        _appliedFeedback ? Icons.check : Icons.done_all,
                    backgroundColor: _appliedFeedback
                        ? AppColors.tertiary
                        : AppColors.primary,
                    foregroundColor: _appliedFeedback
                        ? AppColors.onTertiary
                        : AppColors.onPrimary,
                    onPressed: _applyTheme,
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

class _VisualSystemIntroCard extends StatelessWidget {
  const _VisualSystemIntroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: const Icon(
              Icons.palette,
              size: 20,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('Visual System', style: AppTextStyles.headlineSm()),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.tertiaryContainer.withValues(
                          alpha: 0.25,
                        ),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                      ),
                      child: Text(
                        'Live Sync',
                        style: AppTextStyles.labelSm(color: AppColors.tertiary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Customize the visual theme and interface mode for SiteRelay. High-contrast OLED profiles minimize telemetry eye-strain.',
                  style: AppTextStyles.bodyMd(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
