import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/progress_report_model.dart';
import '../../../models/project_model.dart';
import 'progress_report_status_badge.dart';

/// Selectable project row inside `CreateProgressReportScreen`.
class ReportProjectSelectorTile extends StatelessWidget {
  final ProjectModel project;
  final String companyName;
  final VoidCallback onTap;

  const ReportProjectSelectorTile({
    super.key,
    required this.project,
    required this.companyName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: 'Project ',
            style: AppTextStyles.labelMd(color: AppColors.onSurface).copyWith(
              fontWeight: FontWeight.w600,
            ),
            children: [
              TextSpan(
                text: '*',
                style: AppTextStyles.labelMd(color: AppColors.errorSoft),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Material(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: const Icon(
                      Icons.folder_outlined,
                      size: 20,
                      color: AppColors.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          project.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.labelLg(),
                        ),
                        Text(
                          '$companyName • ${project.sprintLabel}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.unfold_more,
                    size: 20,
                    color: AppColors.outline,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Interactive slider + progress bar card on `siterelay_create_progress_report`.
class ReportCompletionSliderCard extends StatelessWidget {
  final int completionPercent;
  final ValueChanged<int> onChanged;

  const ReportCompletionSliderCard({
    super.key,
    required this.completionPercent,
    required this.onChanged,
  });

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'OVERALL COMPLETION',
                    style: AppTextStyles.labelSm(color: AppColors.outline),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Slide to update milestone progress',
                    style: AppTextStyles.bodySm(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Text(
                '$completionPercent%',
                style: AppTextStyles.dataMono(
                  fontSize: 22,
                  color: AppColors.primary,
                ).copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.primaryContainer,
              inactiveTrackColor: AppColors.surfaceContainerHighest,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primaryContainer.withValues(alpha: 0.2),
            ),
            child: Slider(
              value: completionPercent.toDouble(),
              min: 0,
              max: 100,
              divisions: 100,
              onChanged: (value) => onChanged(value.round()),
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            child: LinearProgressIndicator(
              value: completionPercent / 100.0,
              minHeight: 8,
              backgroundColor: AppColors.surfaceContainerHighest,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.primaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Multi-line labeled form section used for Accomplishments, Challenges, and Next Steps.
class ReportSectionTextArea extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final Color iconColor;
  final String trailingHint;
  final String hintText;
  final bool isRequired;
  final int maxLines;
  final String? Function(String?)? validator;

  const ReportSectionTextArea({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.trailingHint,
    required this.hintText,
    this.isRequired = false,
    this.maxLines = 4,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: iconColor),
                const SizedBox(width: 6),
                RichText(
                  text: TextSpan(
                    text: label,
                    style: AppTextStyles.labelMd(color: AppColors.onSurface)
                        .copyWith(fontWeight: FontWeight.w600),
                    children: [
                      if (isRequired)
                        TextSpan(
                          text: ' *',
                          style: AppTextStyles.labelMd(
                            color: AppColors.errorSoft,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            Text(
              trailingHint,
              style: AppTextStyles.labelSm(color: AppColors.outline),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: validator,
          style: AppTextStyles.bodyMd(),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
            filled: true,
            fillColor: AppColors.surfaceContainer,
            contentPadding: const EdgeInsets.all(AppSpacing.md),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}

/// Status transition summary card on `siterelay_submit_report_for_review`.
class SubmitTransitionBanner extends StatelessWidget {
  final ProgressReportModel report;

  const SubmitTransitionBanner({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ProgressReportStatusBadge(status: report.status),
              const Icon(
                Icons.arrow_forward,
                size: 20,
                color: AppColors.primary,
              ),
              const ProgressReportStatusBadge(
                status: ProgressReportStatus.submitted,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(report.title, style: AppTextStyles.headlineSm()),
          const SizedBox(height: 4),
          Text(
            '${report.projectName} • ${report.periodFullLabel} • ${report.completionPercent}%',
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// Readiness checklist displayed on `siterelay_submit_report_for_review`.
class SubmitChecklistCard extends StatelessWidget {
  final ProgressReportModel report;

  const SubmitChecklistCard({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final checks = [
      ('Progress percentage updated', report.completionPercent >= 0),
      (
        'Accomplishments documented (${report.accomplishments.length} items)',
        report.accomplishments.isNotEmpty,
      ),
      (
        'Challenges & blockers logged',
        report.challengesNote.trim().isNotEmpty,
      ),
      (
        'Next steps defined (${report.nextSteps.length} items)',
        report.nextSteps.isNotEmpty,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'READINESS CHECKLIST',
            style: AppTextStyles.labelSm(color: AppColors.outline),
          ),
          const SizedBox(height: AppSpacing.md),
          ...checks.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(entry.$1, style: AppTextStyles.bodyMd()),
                    ),
                    Icon(
                      entry.$2
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      size: 20,
                      color:
                          entry.$2 ? AppColors.tertiary : AppColors.outline,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Assigned reviewer badge card on `siterelay_submit_report_for_review`.
class SubmitReviewerCard extends StatelessWidget {
  final ProgressReportModel report;

  const SubmitReviewerCard({super.key, required this.report});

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
          Text(
            'ASSIGNED COMPANY ADMIN',
            style: AppTextStyles.labelSm(color: AppColors.outline),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Text(
                  report.reviewerInitials,
                  style: AppTextStyles.headlineSm(
                    color: AppColors.onSecondaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(report.reviewerName, style: AppTextStyles.labelLg()),
                    Text(
                      '${report.reviewerRole} • ${report.companyName}',
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: AppColors.tertiaryContainer.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  'Notified',
                  style: AppTextStyles.labelSm(color: AppColors.tertiary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
