import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/progress_report_model.dart';

class ReportCardFooterRow extends StatelessWidget {
  final ProgressReportModel report;

  const ReportCardFooterRow({super.key, required this.report});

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
      ProgressReportStatus.draft => AppColors.primary,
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
        const SizedBox(width: 8),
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
