import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/progress_report_model.dart';

/// Horizontal scrollable filter chips for progress report review statuses.
class ProgressReportFilterChips extends StatelessWidget {
  final ProgressReportStatus? selectedStatus;
  final int Function(ProgressReportStatus?) countForStatus;
  final ValueChanged<ProgressReportStatus?> onSelected;

  const ProgressReportFilterChips({
    super.key,
    required this.selectedStatus,
    required this.countForStatus,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final allCount = countForStatus(null);
    final items = <(ProgressReportStatus?, String)>[
      (null, 'All ($allCount)'),
      (ProgressReportStatus.submitted, 'Submitted'),
      (ProgressReportStatus.revisionRequested, 'Revision Requested'),
      (ProgressReportStatus.draft, 'Draft'),
      (ProgressReportStatus.approved, 'Approved'),
      (ProgressReportStatus.rejected, 'Rejected'),
    ];

    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final entry = items[index];
          final isSelected = selectedStatus == entry.$1;
          return ChoiceChip(
            label: Text(
              entry.$2,
              style: AppTextStyles.labelMd(
                color: isSelected
                    ? AppColors.onPrimaryContainer
                    : AppColors.onSurfaceVariant,
              ).copyWith(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            selected: isSelected,
            showCheckmark: false,
            backgroundColor: AppColors.surfaceContainer,
            selectedColor: AppColors.primaryContainer,
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            onSelected: (_) => onSelected(entry.$1),
          );
        },
      ),
    );
  }
}
