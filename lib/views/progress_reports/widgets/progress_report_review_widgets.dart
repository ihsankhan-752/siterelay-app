import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/progress_report_model.dart';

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
          _CondensedSectionBlock(
            title: 'ACCOMPLISHMENTS',
            color: AppColors.tertiary,
            body: report.accomplishments.join(' '),
          ),
          Divider(
            height: AppSpacing.xl,
            color: AppColors.outlineVariant.withValues(alpha: 0.4),
          ),
          _CondensedSectionBlock(
            title: 'CHALLENGES',
            color: AppColors.warning,
            body: report.challengesNote,
          ),
          Divider(
            height: AppSpacing.xl,
            color: AppColors.outlineVariant.withValues(alpha: 0.4),
          ),
          _CondensedSectionBlock(
            title: 'NEXT STEPS',
            color: AppColors.primary,
            body: report.nextSteps.join(' '),
          ),
        ],
      ),
    );
  }
}

class _CondensedSectionBlock extends StatelessWidget {
  final String title;
  final Color color;
  final String body;

  const _CondensedSectionBlock({
    required this.title,
    required this.color,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.labelSm(color: color)),
        const SizedBox(height: 4),
        Text(
          body,
          style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// 2x2 Checkbox grid for flagging report sections on `siterelay_request_revision`.
class RevisionFlaggedSectionGrid extends StatelessWidget {
  final List<String> allSections;
  final Set<String> selectedSections;
  final ValueChanged<String> onToggleSection;

  const RevisionFlaggedSectionGrid({
    super.key,
    required this.allSections,
    required this.selectedSections,
    required this.onToggleSection,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: AppSpacing.sm,
      mainAxisSpacing: AppSpacing.sm,
      childAspectRatio: 2.9,
      children: allSections.map((section) {
        final isSelected = selectedSections.contains(section);
        return Material(
          color: isSelected
              ? AppColors.warning.withValues(alpha: 0.14)
              : AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: () => onToggleSection(section),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                border: Border.all(
                  color: isSelected
                      ? AppColors.warning.withValues(alpha: 0.5)
                      : AppColors.transparent,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isSelected
                        ? Icons.check_box
                        : Icons.check_box_outline_blank,
                    size: 19,
                    color: isSelected ? AppColors.warning : AppColors.outline,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      section,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySm(color: AppColors.onSurface),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Selectable quick-reason chips on `siterelay_request_revision`.
class RevisionReasonChipRow extends StatelessWidget {
  final List<String> reasons;
  final String selectedReason;
  final ValueChanged<String> onSelected;

  const RevisionReasonChipRow({
    super.key,
    required this.reasons,
    required this.selectedReason,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: reasons.map((reason) {
        final isSelected = selectedReason == reason;
        return ChoiceChip(
          label: Text(
            reason,
            style: AppTextStyles.labelSm(
              color: isSelected
                  ? AppColors.warning
                  : AppColors.onSurfaceVariant,
            ).copyWith(
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          selected: isSelected,
          showCheckmark: false,
          backgroundColor: AppColors.surfaceContainer,
          selectedColor: AppColors.warning.withValues(alpha: 0.2),
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          ),
          onSelected: (_) => onSelected(reason),
        );
      }).toList(),
    );
  }
}

/// Amber reviewer feedback banner card shown on `siterelay_resubmit_revised_report`.
class ReviewerFeedbackBannerCard extends StatelessWidget {
  final ProgressReportModel report;

  const ReviewerFeedbackBannerCard({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final feedbackText = report.reviewerFeedback ??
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
