import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';

class AboutMissionCard extends StatelessWidget {
  const AboutMissionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: const Icon(
                  Icons.hub_outlined,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ARCHITECTURE & PURPOSE',
                      style: AppTextStyles.labelSm(color: AppColors.primary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'SiteRelay is the unified mobile command center built for engineering organizations, project managers, and distributed teams to orchestrate projects, track live velocity, and manage multi-tenant enterprise workspaces.',
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '99.99%',
                        style: AppTextStyles.dataMono(
                          fontSize: 12,
                          color: AppColors.onSurface,
                        ),
                      ),
                      Text(
                        'Reliability SLA',
                        style: AppTextStyles.labelSm(color: AppColors.outline),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '<14ms',
                        style: AppTextStyles.dataMono(
                          fontSize: 12,
                          color: AppColors.tertiary,
                        ),
                      ),
                      Text(
                        'Telemetry Sync',
                        style: AppTextStyles.labelSm(color: AppColors.outline),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        'AES-256',
                        style: AppTextStyles.dataMono(
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                      ),
                      Text(
                        'Zero-Trust Enc',
                        style: AppTextStyles.labelSm(color: AppColors.outline),
                      ),
                    ],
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
