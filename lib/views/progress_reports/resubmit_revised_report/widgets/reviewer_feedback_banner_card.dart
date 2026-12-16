import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/progress_report_model.dart';

/// Amber reviewer feedback banner card shown on `siterelay_resubmit_revised_report`.
class ReviewerFeedbackBannerCard extends StatelessWidget {
  final ProgressReportModel report;

  const ReviewerFeedbackBannerCard({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final feedbackText =
        report.reviewerFeedback ??
        '${report.reviewerName}: "Please add updated metrics and target milestone dates before final sign-off."';
    final tags = report.flaggedSections.isNotEmpty
        ? report.flaggedSections
        : const ['Accomplishments', 'Next Steps'];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.warning.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(
                      Icons.rate_review_outlined,
                      size: 19,
                      color: AppColors.warning,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Reviewer Feedback • ${report.reviewerName}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelMd(color: AppColors.warning)
                            .copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                report.requestedDeadlineLabel != null ? 'Due Soon' : 'Action',
                style: AppTextStyles.dataMono(
                  fontSize: 11,
                  color: AppColors.outline,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            feedbackText,
            style: AppTextStyles.bodySm(color: AppColors.onSurface),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: tags
                .map(
                  (tag) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusDefault,
                      ),
                    ),
                    child: Text(
                      tag,
                      style: AppTextStyles.labelSm(color: AppColors.warning),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
