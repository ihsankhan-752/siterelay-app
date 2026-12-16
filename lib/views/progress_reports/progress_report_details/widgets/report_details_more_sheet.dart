import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/progress_report_model.dart';

class ReportDetailsMoreSheet extends StatelessWidget {
  final ProgressReportModel report;
  final VoidCallback onEditDraft;
  final VoidCallback onSubmitForReview;
  final VoidCallback onReviewReport;
  final VoidCallback onRequestRevision;
  final VoidCallback onResubmitRevised;
  final VoidCallback onViewHistory;

  const ReportDetailsMoreSheet({
    super.key,
    required this.report,
    required this.onEditDraft,
    required this.onSubmitForReview,
    required this.onReviewReport,
    required this.onRequestRevision,
    required this.onResubmitRevised,
    required this.onViewHistory,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (report.status == ProgressReportStatus.draft) ...[
              ListTile(
                leading: const Icon(Icons.edit_outlined, color: AppColors.primary),
                title: Text('Edit Draft Content', style: AppTextStyles.labelLg()),
                onTap: onEditDraft,
              ),
              ListTile(
                leading: const Icon(Icons.send_outlined, color: AppColors.tertiary),
                title: Text('Submit for Review', style: AppTextStyles.labelLg()),
                onTap: onSubmitForReview,
              ),
            ] else ...[
              ListTile(
                leading: const Icon(
                  Icons.rate_review_outlined,
                  color: AppColors.primary,
                ),
                title: Text('Review Report', style: AppTextStyles.labelLg()),
                onTap: onReviewReport,
              ),
              ListTile(
                leading: const Icon(
                  Icons.edit_note,
                  color: AppColors.warning,
                ),
                title: Text('Request Revision', style: AppTextStyles.labelLg()),
                onTap: onRequestRevision,
              ),
              ListTile(
                leading: const Icon(
                  Icons.publish_outlined,
                  color: AppColors.tertiary,
                ),
                title: Text(
                  'Resubmit Revised Report',
                  style: AppTextStyles.labelLg(),
                ),
                onTap: onResubmitRevised,
              ),
            ],
            ListTile(
              leading: const Icon(Icons.history, color: AppColors.secondary),
              title: Text('View Revision History', style: AppTextStyles.labelLg()),
              onTap: onViewHistory,
            ),
          ],
        ),
      ),
    );
  }
}
