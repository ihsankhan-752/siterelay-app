import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/progress_report_model.dart';

/// Semantic pill displaying the lifecycle status of a progress report.
class ProgressReportStatusBadge extends StatelessWidget {
  final ProgressReportStatus status;
  final bool prominent;

  const ProgressReportStatusBadge({
    super.key,
    required this.status,
    this.prominent = false,
  });

  @override
  Widget build(BuildContext context) {
    final (label, bgColor, fgColor, icon, showDot) = switch (status) {
      ProgressReportStatus.submitted => (
          'Submitted',
          AppColors.secondaryContainer,
          AppColors.onSecondaryContainer,
          null,
          true,
        ),
      ProgressReportStatus.revisionRequested => (
          'Revision Requested',
          AppColors.warning.withValues(alpha: 0.16),
          AppColors.warning,
          Icons.edit_note,
          false,
        ),
      ProgressReportStatus.draft => (
          'Draft',
          AppColors.surfaceContainerHighest,
          AppColors.onSurfaceVariant,
          Icons.drafts_outlined,
          false,
        ),
      ProgressReportStatus.approved => (
          'Approved',
          AppColors.tertiaryContainer.withValues(alpha: 0.3),
          AppColors.tertiary,
          Icons.verified_outlined,
          false,
        ),
      ProgressReportStatus.rejected => (
          'Rejected',
          AppColors.errorContainer.withValues(alpha: 0.5),
          AppColors.errorSoft,
          Icons.cancel_outlined,
          false,
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: prominent ? 12 : 10,
        vertical: prominent ? 5 : 4,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: prominent ? 8 : 6,
              height: prominent ? 8 : 6,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ] else if (icon != null) ...[
            Icon(icon, size: prominent ? 15 : 13, color: fgColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: prominent
                ? AppTextStyles.labelMd(color: fgColor).copyWith(
                    fontWeight: FontWeight.w600,
                  )
                : AppTextStyles.labelSm(color: fgColor).copyWith(
                    fontWeight: FontWeight.w600,
                  ),
          ),
        ],
      ),
    );
  }
}
