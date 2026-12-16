import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/progress_report_model.dart';
import 'condensed_section_block.dart';

/// PM submission note quote box on `ReviewProgressReportScreen`.
class ReviewSubmissionNoteQuote extends StatelessWidget {
  final String note;

  const ReviewSubmissionNoteQuote({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(
              Icons.format_quote,
              size: 18,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PM NOTE',
                  style: AppTextStyles.labelSm(color: AppColors.outline),
                ),
                const SizedBox(height: 2),
                Text(
                  '"$note"',
                  style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Condensed 3-section summary card inside `siterelay_review_progress_report`.
class ReviewCondensedContentCard extends StatelessWidget {
  final ProgressReportModel report;

  const ReviewCondensedContentCard({super.key, required this.report});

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
          CondensedSectionBlock(
            title: 'ACCOMPLISHMENTS',
            color: AppColors.tertiary,
            body: report.accomplishments.join(' '),
          ),
          Divider(
            height: AppSpacing.xl,
            color: AppColors.outlineVariant.withValues(alpha: 0.4),
          ),
          CondensedSectionBlock(
            title: 'CHALLENGES',
            color: AppColors.warning,
            body: report.challengesNote,
          ),
          Divider(
            height: AppSpacing.xl,
            color: AppColors.outlineVariant.withValues(alpha: 0.4),
          ),
          CondensedSectionBlock(
            title: 'NEXT STEPS',
            color: AppColors.primary,
            body: report.nextSteps.join(' '),
          ),
        ],
      ),
    );
  }
}
