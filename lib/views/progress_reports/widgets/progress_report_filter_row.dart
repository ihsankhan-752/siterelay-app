import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/progress_report_model.dart';

/// Top header matching `siterelay_progress_reports_list`.
class ProgressReportsHeaderBar extends StatelessWidget {
  final String companyName;
  final VoidCallback onSearchTap;
  final VoidCallback onFilterTap;

  const ProgressReportsHeaderBar({
    super.key,
    required this.companyName,
    required this.onSearchTap,
    required this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.9),
        border: Border(
          bottom: BorderSide(
            color: AppColors.white.withValues(alpha: 0.04),
          ),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_ios_new,
              size: 18,
              color: AppColors.onSurfaceVariant,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          ),
          const SizedBox(width: 4),
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: const Icon(
              Icons.assessment_outlined,
              size: 19,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  companyName.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelSm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                Text('Progress Reports', style: AppTextStyles.headlineSm()),
              ],
            ),
          ),
          IconButton(
            onPressed: onSearchTap,
            icon: const Icon(
              Icons.search,
              size: 22,
              color: AppColors.onSurfaceVariant,
            ),
          ),
          IconButton(
            onPressed: onFilterTap,
            icon: const Icon(
              Icons.tune,
              size: 22,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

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
