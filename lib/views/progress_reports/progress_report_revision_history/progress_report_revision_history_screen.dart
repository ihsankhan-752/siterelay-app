import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/progress_report_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/progress_report_status_badge.dart';
import 'widgets/revision_timeline_event_tile.dart';

/// Chronological revision audit screen matching `siterelay_progress_report_revision_history`.
class ProgressReportRevisionHistoryScreen extends StatelessWidget {
  final String? reportId;

  const ProgressReportRevisionHistoryScreen({super.key, this.reportId});

  ProgressReportModel? _resolveReport() {
    if (AppLists.progressReports.isEmpty) return null;
    if (reportId == null) return AppLists.progressReports.first;
    for (final report in AppLists.progressReports) {
      if (report.id == reportId) return report;
    }
    return AppLists.progressReports.first;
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
              AppTopBar(title: 'Revision History', showBackButton: true),
              Expanded(child: Center(child: Text('Progress report unavailable'))),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Revision History',
              showBackButton: true,
              trailingActions: [
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xs),
                  child: Center(
                    child: Text(
                      report.code,
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                report.projectName.toUpperCase(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.labelSm(
                                  color: AppColors.outline,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${report.revisions.length} Timeline Events • ${report.versionTag}',
                                style: AppTextStyles.labelLg(),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        ProgressReportStatusBadge(status: report.status),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  if (report.revisions.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                      ),
                      child: Text(
                        'No revision checkpoints recorded yet.',
                        style: AppTextStyles.bodySm(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    )
                  else
                    ...List.generate(report.revisions.length, (index) {
                      return RevisionTimelineEventTile(
                        revision: report.revisions[index],
                        isLast: index == report.revisions.length - 1,
                      );
                    }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
