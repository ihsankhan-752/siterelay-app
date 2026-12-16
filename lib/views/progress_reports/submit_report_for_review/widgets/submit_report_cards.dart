import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/progress_report_model.dart';
import '../../widgets/progress_report_status_badge.dart';

/// Status transition summary card on `siterelay_submit_report_for_review`.
class SubmitTransitionBanner extends StatelessWidget {
  final ProgressReportModel report;

  const SubmitTransitionBanner({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ProgressReportStatusBadge(status: report.status),
              const Icon(
                Icons.arrow_forward,
                size: 20,
                color: AppColors.primary,
              ),
              const ProgressReportStatusBadge(
                status: ProgressReportStatus.submitted,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(report.title, style: AppTextStyles.headlineSm()),
          const SizedBox(height: 4),
          Text(
            '${report.projectName} • ${report.periodFullLabel} • ${report.completionPercent}%',
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// Readiness checklist displayed on `siterelay_submit_report_for_review`.
class SubmitChecklistCard extends StatelessWidget {
  final ProgressReportModel report;

  const SubmitChecklistCard({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final checks = [
      ('Progress percentage updated', report.completionPercent >= 0),
      (
        'Accomplishments documented (${report.accomplishments.length} items)',
        report.accomplishments.isNotEmpty,
      ),
      (
        'Challenges & blockers logged',
        report.challengesNote.trim().isNotEmpty,
      ),
      (
        'Next steps defined (${report.nextSteps.length} items)',
        report.nextSteps.isNotEmpty,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'READINESS CHECKLIST',
            style: AppTextStyles.labelSm(color: AppColors.outline),
          ),
          const SizedBox(height: AppSpacing.md),
          ...checks.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(entry.$1, style: AppTextStyles.bodyMd()),
                    ),
                    Icon(
                      entry.$2
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      size: 20,
                      color: entry.$2 ? AppColors.tertiary : AppColors.outline,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Assigned reviewer badge card on `siterelay_submit_report_for_review`.
class SubmitReviewerCard extends StatelessWidget {
  final ProgressReportModel report;

  const SubmitReviewerCard({super.key, required this.report});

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
          Text(
            'ASSIGNED COMPANY ADMIN',
            style: AppTextStyles.labelSm(color: AppColors.outline),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Text(
                  report.reviewerInitials,
                  style: AppTextStyles.headlineSm(
                    color: AppColors.onSecondaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(report.reviewerName, style: AppTextStyles.labelLg()),
                    Text(
                      '${report.reviewerRole} • ${report.companyName}',
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: AppColors.tertiaryContainer.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  'Notified',
                  style: AppTextStyles.labelSm(color: AppColors.tertiary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
