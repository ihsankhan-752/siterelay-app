import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../widgets/badges/telemetry_status_pill.dart';

class NewWorkItemIntroCard extends StatelessWidget {
  const NewWorkItemIntroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TelemetryStatusPill(
            label: 'New Work Item',
            dotColor: AppColors.tertiary,
            textColor: AppColors.tertiary,
            backgroundColor: Color(0x2234D399),
            useMonospace: false,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Define clear objectives and delivery parameters for your active project.',
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
