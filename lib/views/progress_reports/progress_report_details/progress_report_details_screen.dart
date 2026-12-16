import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/progress_report_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../create_progress_report/create_progress_report_screen.dart';
import '../widgets/progress_report_status_badge.dart';
import 'widgets/progress_report_detail_sections.dart';
import 'widgets/report_details_more_sheet.dart';

/// Detailed milestone breakdown & actions matching `siterelay_progress_report_details`.
class ProgressReportDetailsScreen extends StatelessWidget {
  final String? reportId;

  const ProgressReportDetailsScreen({super.key, this.reportId});

  ProgressReportModel? _resolveReport() {
    if (AppLists.progressReports.isEmpty) return null;
    if (reportId == null) return AppLists.progressReports.first;
    for (final report in AppLists.progressReports) {
      if (report.id == reportId) return report;
    }
    return AppLists.progressReports.first;
  }

  void _openEditDraft(BuildContext context, String id) {
    Navigator.of(context).pushNamed(
      AppRoutes.createProgressReport,
      arguments: CreateProgressReportArgs(draftReportId: id),
    );
  }

  void _openSubmitForReview(BuildContext context, String id) {
    Navigator.of(context).pushNamed(
      AppRoutes.submitReportForReview,
      arguments: id,
    );
  }

  void _openReviewReport(BuildContext context, String id) {
    Navigator.of(context).pushNamed(
      AppRoutes.reviewProgressReport,
      arguments: id,
    );
  }

  void _openRequestRevision(BuildContext context, String id) {
    Navigator.of(context).pushNamed(
      AppRoutes.requestRevision,
      arguments: id,
    );
  }

  void _openResubmitRevised(BuildContext context, String id) {
    Navigator.of(context).pushNamed(
      AppRoutes.resubmitRevisedReport,
      arguments: id,
    );
  }

  void _openRevisionHistory(BuildContext context, String id) {
    Navigator.of(context).pushNamed(
      AppRoutes.progressReportRevisionHistory,
      arguments: id,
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
      builder: (sheetContext) => ReportDetailsMoreSheet(
        report: report,
        onEditDraft: () {
          Navigator.of(sheetContext).pop();
          _openEditDraft(context, report.id);
        },
        onSubmitForReview: () {
          Navigator.of(sheetContext).pop();
          _openSubmitForReview(context, report.id);
        },
        onReviewReport: () {
          Navigator.of(sheetContext).pop();
          _openReviewReport(context, report.id);
        },
        onRequestRevision: () {
          Navigator.of(sheetContext).pop();
          _openRequestRevision(context, report.id);
        },
        onResubmitRevised: () {
          Navigator.of(sheetContext).pop();
          _openResubmitRevised(context, report.id);
        },
        onViewHistory: () {
          Navigator.of(sheetContext).pop();
          _openRevisionHistory(context, report.id);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final report = _resolveReport();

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
                  onPressed: () => _openRevisionHistory(context, report.id),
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
                      onTap: () => _openRevisionHistory(context, report.id),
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
                          ? () => _openEditDraft(context, report.id)
                          : () => _openRevisionHistory(context, report.id),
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
                          ? () => _openSubmitForReview(context, report.id)
                          : isRevisionRequested
                              ? () => _openResubmitRevised(context, report.id)
                              : () => _openReviewReport(context, report.id),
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
