import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/progress_report_model.dart';
import 'progress_report_status_badge.dart';

/// Feed card matching the 5 status layouts in `siterelay_progress_reports_list`.
class ProgressReportListCard extends StatelessWidget {
  final ProgressReportModel report;
  final VoidCallback onTap;

  const ProgressReportListCard({
    super.key,
    required this.report,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = switch (report.status) {
      ProgressReportStatus.revisionRequested =>
        AppColors.warning.withValues(alpha: 0.45),
      ProgressReportStatus.rejected =>
        AppColors.errorSoft.withValues(alpha: 0.35),
      _ => AppColors.outlineVariant.withValues(alpha: 0.4),
    };

    final progressColor = switch (report.status) {
      ProgressReportStatus.submitted => AppColors.primaryContainer,
      ProgressReportStatus.revisionRequested => AppColors.warning,
      ProgressReportStatus.draft => AppColors.outline,
      ProgressReportStatus.approved => AppColors.tertiary,
      ProgressReportStatus.rejected => AppColors.errorSoft,
    };

    final progressTextColor = switch (report.status) {
      ProgressReportStatus.submitted => AppColors.primary,
      ProgressReportStatus.revisionRequested => AppColors.warning,
      ProgressReportStatus.draft => AppColors.onSurface,
      ProgressReportStatus.approved => AppColors.tertiary,
      ProgressReportStatus.rejected => AppColors.errorSoft,
    };

    return Material(
      color: AppColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              report.code,
                              style: AppTextStyles.dataMono(
                                fontSize: 11,
                                color: AppColors.outline,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                '• ${report.periodLabel}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.bodySm(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          report.title,
                          style: AppTextStyles.headlineSm(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  ProgressReportStatusBadge(status: report.status),
                ],
              ),
              if (report.status == ProgressReportStatus.revisionRequested &&
                  report.reviewerFeedback != null) ...[
                const SizedBox(height: AppSpacing.md),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 2),
                        child: Icon(
                          Icons.chat_bubble_outline,
                          size: 16,
                          color: AppColors.warning,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          report.reviewerFeedback!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            report.projectName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelSm(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          '${report.completionPercent}%',
                          style: AppTextStyles.dataMono(
                            fontSize: 12,
                            color: progressTextColor,
                          ).copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                      child: LinearProgressIndicator(
                        value: report.completionPercent / 100.0,
                        minHeight: 7,
                        backgroundColor: AppColors.surfaceContainerHighest,
                        valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              _ReportCardFooterRow(report: report),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReportCardFooterRow extends StatelessWidget {
  final ProgressReportModel report;

  const _ReportCardFooterRow({required this.report});

  @override
  Widget build(BuildContext context) {
    if (report.status == ProgressReportStatus.submitted) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  report.authorInitials,
                  style: AppTextStyles.labelSm(color: AppColors.primary),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                report.footerLeftLabel,
                style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
          Text(
            report.footerRightLabel,
            style: AppTextStyles.labelSm(color: AppColors.outline),
          ),
        ],
      );
    }

    final leftColor = switch (report.status) {
      ProgressReportStatus.revisionRequested => AppColors.warning,
      ProgressReportStatus.rejected => AppColors.errorSoft,
      _ => AppColors.onSurfaceVariant,
    };

    final rightColor = switch (report.status) {
      ProgressReportStatus.revisionRequested ||
      ProgressReportStatus.draft =>
        AppColors.primary,
      _ => AppColors.outline,
    };

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            report.footerLeftLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodySm(color: leftColor),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(
          report.footerRightLabel,
          style: report.status == ProgressReportStatus.approved ||
                  report.status == ProgressReportStatus.rejected
              ? AppTextStyles.dataMono(fontSize: 11, color: rightColor)
              : AppTextStyles.labelMd(color: rightColor).copyWith(
                  fontWeight: FontWeight.w600,
                ),
        ),
      ],
    );
  }
}
