import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../widgets/badges/telemetry_status_pill.dart';
import '../../../../widgets/brand/site_relay_logo_mark.dart';

/// Centered brand mark, wordmark, tagline, and telemetry pill for `SplashScreen`.
class SplashBrandHeader extends StatelessWidget {
  const SplashBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SiteRelayLogoMark(
          size: 72,
          containerPadding: 10,
          showContainer: true,
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'SiteRelay',
              style: AppTextStyles.headlineLg().copyWith(
                fontSize: 32,
                height: 1.2,
              ),
            ),
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(left: 6, bottom: 7),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryContainer.withValues(alpha: 0.75),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          'WORK TOGETHER. DELIVER BETTER.',
          style: AppTextStyles.labelMd(
            color: AppColors.onSurfaceVariant,
          ).copyWith(letterSpacing: 1.1),
        ),
        const SizedBox(height: AppSpacing.lg),
        const TelemetryStatusPill(label: 'SYNCHRONIZING MESH'),
      ],
    );
  }
}
