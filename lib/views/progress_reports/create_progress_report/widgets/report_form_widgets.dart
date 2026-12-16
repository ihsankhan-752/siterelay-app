import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/project_model.dart';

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
