import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/profile_settings_model.dart';

class VisualSystemIntroCard extends StatelessWidget {
  const VisualSystemIntroCard({super.key});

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

class AppearanceThemeOptionCard extends StatelessWidget {
  final AppAppearanceMode mode;
  final String title;
  final String description;
  final String? badgeText;
  final bool isSelected;
  final VoidCallback onTap;

  const AppearanceThemeOptionCard({
    super.key,
    required this.mode,
    required this.title,
    required this.description,
    this.badgeText,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected
          ? AppColors.surfaceContainer
          : AppColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.45)
                  : AppColors.transparent,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ThemeMiniPreview(mode: mode),
              const SizedBox(height: AppSpacing.md),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(title, style: AppTextStyles.headlineSm()),
                            if (badgeText != null) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryContainer.withValues(
                                    alpha: 0.2,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusFull,
                                  ),
                                ),
                                child: Text(
                                  badgeText!,
                                  style: AppTextStyles.labelSm(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description,
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.surfaceContainerHighest,
                      shape: BoxShape.circle,
                    ),
                    child: isSelected
                        ? const Icon(
                            Icons.check,
                            size: 16,
                            color: AppColors.onPrimary,
                          )
                        : null,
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

class ThemeMiniPreview extends StatelessWidget {
  final AppAppearanceMode mode;

  const ThemeMiniPreview({super.key, required this.mode});

  @override
  Widget build(BuildContext context) {
    if (mode == AppAppearanceMode.system) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: SizedBox(
          height: 88,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  color: AppColors.surfaceContainerLowest,
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 4,
                            backgroundColor: AppColors.tertiary,
                          ),
                          const SizedBox(width: 5),
                          Container(
                            width: 32,
                            height: 6,
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 40,
                        height: 12,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer.withValues(
                            alpha: 0.4,
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(width: 2, color: AppColors.surfaceBright),
              Expanded(
                child: Container(
                  color: AppColors.onSurface,
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: 32,
                            height: 6,
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHighest
                                  .withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          const SizedBox(width: 5),
                          const CircleAvatar(
                            radius: 4,
                            backgroundColor: AppColors.tertiaryContainer,
                          ),
                        ],
                      ),
                      Container(
                        width: 40,
                        height: 12,
                        decoration: BoxDecoration(
                          color: AppColors.onPrimaryFixedVariant,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final isDark = mode == AppAppearanceMode.dark;
    final bg = isDark ? AppColors.surfaceContainerLowest : AppColors.onSurface;
    final barBg = isDark
        ? AppColors.surfaceContainerHighest
        : AppColors.surfaceContainerHighest.withValues(alpha: 0.25);

    return Container(
      height: 88,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 4.5,
                    backgroundColor: AppColors.errorSoft.withValues(alpha: 0.7),
                  ),
                  const SizedBox(width: 5),
                  CircleAvatar(
                    radius: 4.5,
                    backgroundColor: isDark
                        ? AppColors.tertiary
                        : AppColors.tertiaryContainer,
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 44,
                    height: 6,
                    decoration: BoxDecoration(
                      color: barBg,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.tertiary.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  isDark ? '99.98% UP' : '100% OK',
                  style: AppTextStyles.dataMono(
                    fontSize: 9,
                    color: isDark
                        ? AppColors.tertiary
                        : AppColors.onTertiaryContainer,
                  ),
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [14.0, 22.0, 18.0, 26.0, 34.0, 20.0]
                      .asMap()
                      .entries
                      .map((e) {
                        final color = e.key == 4
                            ? (isDark
                                  ? AppColors.primary
                                  : AppColors.onPrimaryFixedVariant)
                            : e.key == 3
                            ? AppColors.primaryContainer.withValues(alpha: 0.5)
                            : barBg;
                        return Expanded(
                          child: Container(
                            height: e.value,
                            margin: const EdgeInsets.only(right: 4),
                            decoration: BoxDecoration(
                              color: color,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        );
                      })
                      .toList(),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                height: 22,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.primaryContainer
                      : AppColors.onPrimaryFixedVariant,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  isDark ? 'ACK' : 'VIEW',
                  style: AppTextStyles.labelSm(
                    color: isDark
                        ? AppColors.onPrimaryContainer
                        : AppColors.surface,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Brand Signal Accent swatch matrix card on `siterelay_appearance_settings`.
class BrandAccentSpectrumCard extends StatelessWidget {
  const BrandAccentSpectrumCard({super.key});

  @override
  Widget build(BuildContext context) {
    const swatches = [
      ('Action', Icons.bolt, AppColors.primary, AppColors.onPrimary),
      ('Nominal', Icons.check_circle, AppColors.tertiary, AppColors.onTertiary),
      (
        'Metric',
        Icons.query_stats,
        AppColors.secondaryContainer,
        AppColors.secondary,
      ),
      (
        'Alert',
        Icons.warning_amber_rounded,
        AppColors.errorContainer,
        AppColors.errorSoft,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Brand Signal Accent', style: AppTextStyles.labelLg()),
                    Text(
                      'Active operational hue & diagnostic token spectrum',
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '#6366F1',
                  style: AppTextStyles.dataMono(
                    fontSize: 11,
                    color: AppColors.secondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: swatches.map((item) {
              return Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: item.$3,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(item.$2, size: 15, color: item.$4),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.$1,
                        style: AppTextStyles.labelSm(
                          color: AppColors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
