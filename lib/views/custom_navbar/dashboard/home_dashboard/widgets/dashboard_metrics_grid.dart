import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import 'dashboard_metric_tile_card.dart';

class DashboardMetricsGrid extends StatelessWidget {
  final int totalProjects;
  final int activeProjects;
  final int totalTasks;
  final int completedTasks;
  final int completionPercent;

  const DashboardMetricsGrid({
    super.key,
    required this.totalProjects,
    required this.activeProjects,
    required this.totalTasks,
    required this.completedTasks,
    required this.completionPercent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: DashboardMetricTileCard(
            label: 'Total Projects',
            value: '$totalProjects',
            badgeText: '$activeProjects Active',
            icon: Icons.folder_copy_outlined,
            accentColor: AppColors.primary,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: DashboardMetricTileCard(
            label: 'Total Tasks',
            value: '$totalTasks',
            badgeText: '$completedTasks Done • $completionPercent%',
            icon: Icons.task_alt,
            accentColor: AppColors.tertiary,
          ),
        ),
      ],
    );
  }
}
