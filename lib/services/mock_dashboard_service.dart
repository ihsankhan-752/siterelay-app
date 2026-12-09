import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/dashboard_models.dart';

/// Mock dashboard data matching `siterelay_home_dashboard/code.html`.
class MockDashboardService {
  List<DashboardTaskItem> getPriorityTasks() {
    return const [
      DashboardTaskItem(
        id: 'task-1',
        title: 'Update API Gateway Rate Limits',
        projectName: 'Core Infrastructure',
        projectIcon: Icons.terminal,
        projectAccentColor: AppColors.primaryFixedDim,
        dueLabel: 'Today, 5:00 PM',
        isDueUrgent: true,
        priority: DashboardTaskPriority.high,
      ),
      DashboardTaskItem(
        id: 'task-2',
        title: 'Revise Q4 Mobile UI Design System',
        projectName: 'SiteRelay Client',
        projectIcon: Icons.palette_outlined,
        projectAccentColor: AppColors.secondary,
        dueLabel: 'Tomorrow',
        priority: DashboardTaskPriority.medium,
      ),
      DashboardTaskItem(
        id: 'task-3',
        title: 'Database Sharding Review',
        projectName: 'Telemetry Engine',
        projectIcon: Icons.storage_outlined,
        projectAccentColor: AppColors.onSurfaceVariant,
        dueLabel: 'Oct 26',
        priority: DashboardTaskPriority.urgent,
      ),
    ];
  }

  List<DashboardProjectItem> getRecentProjects() {
    return const [
      DashboardProjectItem(
        id: 'proj-1',
        name: 'SiteRelay Mobile v2.0',
        dueDateLabel: 'Due Nov 14',
        progress: 0.68,
        statusLabel: 'On Track',
        isAtRisk: false,
        icon: Icons.phone_iphone,
        memberInitials: ['SC', 'DK', 'JL'],
        extraBadge: '+2',
        memberCount: 5,
      ),
      DashboardProjectItem(
        id: 'proj-2',
        name: 'Cloud Infrastructure Migration',
        dueDateLabel: 'Due Dec 01',
        progress: 0.42,
        statusLabel: 'At Risk',
        isAtRisk: true,
        icon: Icons.cloud_sync_outlined,
        memberInitials: ['AK', 'VR', 'MW'],
        extraBadge: '+5',
        memberCount: 8,
      ),
    ];
  }

  List<DashboardActivityItem> getRecentActivity() {
    return const [
      DashboardActivityItem(
        id: 'act-1',
        actorName: 'Sarah Chen',
        actionVerb: 'marked',
        targetName: 'Deploy Staging v1.4',
        trailingText: 'as complete',
        timeAgo: '12m ago',
        icon: Icons.check_circle_outline,
        isPositive: true,
      ),
      DashboardActivityItem(
        id: 'act-2',
        actorName: 'David Kim',
        actionVerb: 'joined',
        targetName: 'Core Infrastructure',
        trailingText: '',
        timeAgo: '1h ago',
        icon: Icons.person_add_outlined,
        isPositive: false,
      ),
    ];
  }
}
