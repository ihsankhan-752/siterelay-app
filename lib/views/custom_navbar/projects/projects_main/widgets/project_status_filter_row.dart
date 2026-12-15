import 'package:flutter/material.dart';

import '../../../../../../constants/app_colors.dart';
import '../../../../../../constants/app_spacing.dart';
import '../../../../../../models/project_model.dart';
import 'project_filter_chip.dart';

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
            child: ProjectFilterChip(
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
