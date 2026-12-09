import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';

/// Shared empty state content matching `siterelay_notifications_empty/code.html`.
class NotificationsEmptyContent extends StatelessWidget {
  final VoidCallback onBackToDashboard;
  final VoidCallback onNotificationSettings;

  const NotificationsEmptyContent({
    super.key,
    required this.onBackToDashboard,
    required this.onNotificationSettings,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.xl),
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              width: 132,
              height: 132,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryContainer.withValues(alpha: 0.12),
              ),
            ),
            Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                color: AppColors.surfaceContainerHigh,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_none_rounded,
                size: 46,
                color: AppColors.primary,
              ),
            ),
            Positioned(
              right: 22,
              bottom: 20,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.tertiary, width: 2),
                ),
                child: const Icon(
                  Icons.check,
                  size: 16,
                  color: AppColors.tertiary,
                ),
              ),
            ),
            Positioned(
              right: 22,
              top: 20,
              child: Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: AppColors.tertiary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        const TelemetryStatusPill(
          label: 'ALL SYSTEMS & TASKS IN SYNC',
          dotColor: AppColors.tertiary,
          textColor: AppColors.tertiary,
          useMonospace: false,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          "You're all caught up!",
          textAlign: TextAlign.center,
          style: AppTextStyles.headlineMd(),
        ),
        const SizedBox(height: AppSpacing.xs),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 300),
          child: Text(
            'No unread notifications or pending team alerts at the moment. '
            'When project updates, task assignments, or team invitations '
            "arrive, they'll appear here.",
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: const Icon(
                  Icons.mark_email_read_outlined,
                  size: 20,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reliability Stream Healthy',
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelMd(color: AppColors.onSurface),
                    ),
                    Text(
                      '0 alerts awaiting triage across 8 nodes',
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySm(),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                '99.98%',
                style: AppTextStyles.dataMono(
                  fontSize: 12,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        PrimaryButton(
          title: 'Back to Dashboard',
          leadingIcon: Icons.home_outlined,
          backgroundColor: AppColors.primaryContainer,
          foregroundColor: AppColors.onPrimaryContainer,
          height: AppSpacing.inputHeight,
          onPressed: onBackToDashboard,
        ),
        const SizedBox(height: AppSpacing.sm),
        SecondaryButton(
          title: 'Notification Settings',
          leading: const Icon(
            Icons.tune,
            size: 18,
            color: AppColors.primary,
          ),
          backgroundColor: AppColors.surfaceContainer,
          foregroundColor: AppColors.primary,
          height: 44,
          onPressed: onNotificationSettings,
        ),
      ],
    );
  }
}
