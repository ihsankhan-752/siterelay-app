import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/progress_report_model.dart';

/// Chronological timeline event row matching `siterelay_progress_report_revision_history`.
class RevisionTimelineEventTile extends StatelessWidget {
  final ProgressReportRevision revision;
  final bool isLast;

  const RevisionTimelineEventTile({
    super.key,
    required this.revision,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final (dotColor, badgeBg, badgeFg, borderColor) = switch (revision.status) {
      ProgressReportStatus.approved => (
          AppColors.tertiary,
          AppColors.tertiaryContainer.withValues(alpha: 0.3),
          AppColors.tertiary,
          AppColors.tertiary.withValues(alpha: 0.3),
        ),
      ProgressReportStatus.revisionRequested => (
          AppColors.warning,
          AppColors.warning.withValues(alpha: 0.16),
          AppColors.warning,
          AppColors.warning.withValues(alpha: 0.3),
        ),
      ProgressReportStatus.submitted => (
          AppColors.primary,
          AppColors.secondaryContainer,
          AppColors.onSecondaryContainer,
          AppColors.transparent,
        ),
      ProgressReportStatus.rejected => (
          AppColors.errorSoft,
          AppColors.errorContainer.withValues(alpha: 0.5),
          AppColors.errorSoft,
          AppColors.errorSoft.withValues(alpha: 0.3),
        ),
      ProgressReportStatus.draft => (
          AppColors.outline,
          AppColors.surfaceContainerHighest,
          AppColors.onSurfaceVariant,
          AppColors.transparent,
        ),
    };

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  margin: const EdgeInsets.only(top: 6),
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.surface, width: 3),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: AppColors.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.lg),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  border: borderColor == AppColors.transparent
                      ? null
                      : Border.all(color: borderColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: badgeBg,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Text(
                            '${revision.actionLabel} • ${revision.versionTag}',
                            style: AppTextStyles.labelSm(color: badgeFg),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Flexible(
                          child: Text(
                            revision.timestampLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.dataMono(
                              fontSize: 10,
                              color: AppColors.outline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      _summarySentence(revision),
                      style: AppTextStyles.bodySm(color: AppColors.onSurface),
                    ),
                    if (revision.comment.trim().isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusLg,
                          ),
                        ),
                        child: Text(
                          '"${revision.comment}"',
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _summarySentence(ProgressReportRevision rev) {
    if (rev.flaggedSections.isNotEmpty) {
      return '${rev.authorName} flagged ${rev.flaggedSections.join(' and ')}.';
    }
    if (rev.previousPercent != null &&
        rev.previousPercent != rev.completionPercent) {
      return '${rev.authorName} updated progress (${rev.previousPercent}% -> ${rev.completionPercent}%) and addressed feedback.';
    }
    return '${rev.authorName} recorded ${rev.actionLabel.toLowerCase()} at ${rev.completionPercent}% progress.';
  }
}
