import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

/// Animated telemetry boot progress bar shown on the Splash screen.
class SplashProgressBar extends StatelessWidget {
  final AnimationController controller;

  const SplashProgressBar({super.key, required this.controller});

  static String _stageLabel(double progress) {
    if (progress < 0.30) return 'Initializing nodes...';
    if (progress < 0.55) return 'Resolving topology...';
    if (progress < 0.80) return 'Validating mTLS certificates...';
    if (progress < 0.96) return 'Hydrating incident streams...';
    return 'Connected to Edge';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl + 16),
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          final value = Curves.easeInOut.transform(controller.value);
          final percent = (value * 100).round().clamp(1, 100);
          return Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                child: LinearProgressIndicator(
                  value: value,
                  minHeight: 3,
                  backgroundColor: AppColors.surfaceContainerHighest,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primaryContainer,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _stageLabel(value),
                    style: AppTextStyles.dataMono(
                      fontSize: 11,
                      color: AppColors.outline,
                    ),
                  ),
                  Text(
                    '$percent%',
                    style: AppTextStyles.dataMono(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'v1.0.0',
                    style: AppTextStyles.dataMono(
                      fontSize: 11,
                      color: AppColors.outline.withValues(alpha: 0.85),
                    ),
                  ),
                  Container(
                    width: 4,
                    height: 4,
                    margin: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                    decoration: const BoxDecoration(
                      color: AppColors.outlineVariant,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Text(
                    'ENTERPRISE READY',
                    style: AppTextStyles.labelSm(color: AppColors.outline)
                        .copyWith(fontSize: 11, letterSpacing: 1.0),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
