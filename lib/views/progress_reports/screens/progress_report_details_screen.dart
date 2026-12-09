import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/progress_report_controller.dart';
import '../../../models/progress_report_model.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/progress_report_detail_sections.dart';
import '../widgets/progress_report_status_badge.dart';
import 'create_progress_report_screen.dart';

/// Detailed milestone breakdown & actions matching `siterelay_progress_report_details`.
class ProgressReportDetailsScreen extends StatelessWidget {
  final String? reportId;

  const ProgressReportDetailsScreen({super.key, this.reportId});

  void _showBatchTwoNotice(BuildContext context, String feature) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$feature connects in Module 6 Batch 2.')),
      );
  }

  void _openMoreOptions(BuildContext context, ProgressReportModel report) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => _ReportDetailsMoreSheet(
        report: report,
        onEditOrResubmit: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(
            AppRoutes.createProgressReport,
            arguments: CreateProgressReportArgs(draftReportId: report.id),
          );
        },
        onSubmitForReview: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(
            AppRoutes.submitReportForReview,
            arguments: report.id,
          );
        },
        onViewHistory: () {
          Navigator.of(sheetContext).pop();
          _showBatchTwoNotice(context, 'Revision History');
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProgressReportController>();
    final report =
        (reportId != null ? controller.getById(reportId!) : null) ??
            controller.selectedReport;

    if (report == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Report Details', showBackButton: true),
              Expanded(child: Center(child: Text('Progress report unavailable'))),
            ],
          ),
        ),
      );
    }

    final isDraft = report.status == ProgressReportStatus.draft;
    final isRevisionRequested =
        report.status == ProgressReportStatus.revisionRequested;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Report Details',
              showBackButton: true,
              trailingActions: [
                IconButton(
                  onPressed: () =>
                      _showBatchTwoNotice(context, 'Revision History'),
                  icon: const Icon(
                    Icons.history,
                    size: 22,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                IconButton(
                  onPressed: () => _openMoreOptions(context, report),
                  icon: const Icon(
                    Icons.more_vert,
                    size: 22,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusLg,
                                ),
                              ),
                              child: Text(
                                report.code,
                                style: AppTextStyles.dataMono(
                                  fontSize: 11,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainer,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusLg,
                                ),
                              ),
                              child: Text(
                                report.versionTag,
                                style: AppTextStyles.labelSm(
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        ProgressReportStatusBadge(
                          status: report.status,
                          prominent: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ReportSummaryTelemetryCard(report: report),
                    const SizedBox(height: AppSpacing.lg),
                    ReportBulletListCard(
                      title: 'Accomplishments',
                      icon: Icons.check_circle_outline,
                      accentColor: AppColors.tertiary,
                      items: report.accomplishments,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ReportChallengesCard(
                      challengesNote: report.challengesNote,
                      badgeLabel: report.challengeDelayBadge,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ReportBulletListCard(
                      title: 'Next Steps',
                      icon: Icons.arrow_forward,
                      accentColor: AppColors.primary,
                      items: report.nextSteps,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ReportRevisionBannerButton(
                      subtitle: report.lastUpdatedLabel,
                      onTap: () =>
                          _showBatchTwoNotice(context, 'Revision History'),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.md,
                AppSpacing.screenMargin,
                AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.94),
                border: Border(
                  top: BorderSide(
                    color: AppColors.outlineVariant.withValues(alpha: 0.3),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      title: isDraft ? 'Edit Draft' : 'View History',
                      height: AppSpacing.inputHeight,
                      backgroundColor: AppColors.surfaceContainer,
                      foregroundColor: AppColors.onSurface,
                      onPressed: isDraft
                          ? () {
                              Navigator.of(context).pushNamed(
                                AppRoutes.createProgressReport,
                                arguments: CreateProgressReportArgs(
                                  draftReportId: report.id,
                                ),
                              );
                            }
                          : () => _showBatchTwoNotice(
                                context,
                                'Revision History',
                              ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: PrimaryButton(
                      title: isDraft
                          ? 'Submit for Review'
                          : isRevisionRequested
                              ? 'Resubmit Report'
                              : 'Review Report',
                      height: AppSpacing.inputHeight,
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimaryContainer,
                      onPressed: isDraft
                          ? () {
                              Navigator.of(context).pushNamed(
                                AppRoutes.submitReportForReview,
                                arguments: report.id,
                              );
                            }
                          : () => _showBatchTwoNotice(
                                context,
                                isRevisionRequested
                                    ? 'Resubmit Revised Report'
                                    : 'Review Progress Report',
                              ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportDetailsMoreSheet extends StatelessWidget {
  final ProgressReportModel report;
  final VoidCallback onEditOrResubmit;
  final VoidCallback onSubmitForReview;
  final VoidCallback onViewHistory;

  const _ReportDetailsMoreSheet({
    required this.report,
    required this.onEditOrResubmit,
    required this.onSubmitForReview,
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
                onTap: onEditOrResubmit,
              ),
              ListTile(
                leading: const Icon(Icons.send_outlined, color: AppColors.tertiary),
                title: Text('Submit for Review', style: AppTextStyles.labelLg()),
                onTap: onSubmitForReview,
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
