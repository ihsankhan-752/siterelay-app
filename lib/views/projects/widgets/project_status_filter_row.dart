import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/project_controller.dart';

/// Horizontal scrollable status filter chips matching `siterelay_projects_list`.
class ProjectStatusFilterRow extends StatelessWidget {
  final ProjectStatusFilter activeFilter;
  final int Function(ProjectStatusFilter filter) countForFilter;
  final ValueChanged<ProjectStatusFilter> onFilterChanged;

  const ProjectStatusFilterRow({
    super.key,
    required this.activeFilter,
    required this.countForFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    const filters = [
      (ProjectStatusFilter.all, 'All', AppColors.onSurfaceVariant),
      (ProjectStatusFilter.planning, 'Planning', AppColors.onSurfaceVariant),
      (ProjectStatusFilter.active, 'Active', AppColors.tertiary),
      (ProjectStatusFilter.completed, 'Completed', AppColors.onSurfaceVariant),
      (ProjectStatusFilter.onHold, 'On Hold', AppColors.errorSoft),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((item) {
          final isSelected = activeFilter == item.$1;
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: _ProjectFilterChip(
              label: item.$2,
              count: countForFilter(item.$1),
              inactiveCountColor: item.$3,
              isSelected: isSelected,
              onTap: () => onFilterChanged(item.$1),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ProjectFilterChip extends StatelessWidget {
  final String label;
  final int count;
  final Color inactiveCountColor;
  final bool isSelected;
  final VoidCallback onTap;

  const _ProjectFilterChip({
    required this.label,
    required this.count,
    required this.inactiveCountColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isSelected
        ? AppColors.primaryContainer
        : AppColors.surfaceContainer;
    final fg = isSelected
        ? AppColors.onPrimaryContainer
        : AppColors.onSurfaceVariant;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primaryContainer.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: AppTextStyles.labelMd(color: fg).copyWith(
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.surfaceContainerLowest.withValues(alpha: 0.28)
                      : AppColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  '$count',
                  style: AppTextStyles.dataMono(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: isSelected
                        ? AppColors.onPrimaryContainer
                        : inactiveCountColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
