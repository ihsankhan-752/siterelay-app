import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';

/// Auto-assigned cluster telemetry footnote displayed below Registration form.
class ClusterAssignmentBanner extends StatelessWidget {
  const ClusterAssignmentBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: const Icon(
              Icons.domain_verification_outlined,
              size: 18,
              color: AppColors.secondary,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Auto-assigned Cluster',
                  style: AppTextStyles.labelSm(color: AppColors.onSurface),
                ),
                const SizedBox(height: 2),
                Text(
                  'us-east-cluster-04 • 99.99% SLO',
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySm(color: AppColors.outline),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
