import 'package:flutter/material.dart';

/// Priority level for dashboard task items.
enum DashboardTaskPriority { high, medium, urgent }

/// Lightweight task summary item displayed on the Home Dashboard.
class DashboardTaskItem {
  final String id;
  final String title;
  final String projectName;
  final IconData projectIcon;
  final Color projectAccentColor;
  final String dueLabel;
  final bool isDueUrgent;
  final DashboardTaskPriority priority;
  final bool isCompleted;

  const DashboardTaskItem({
    required this.id,
    required this.title,
    required this.projectName,
    required this.projectIcon,
    required this.projectAccentColor,
    required this.dueLabel,
    this.isDueUrgent = false,
    required this.priority,
    this.isCompleted = false,
  });

  DashboardTaskItem copyWith({bool? isCompleted}) {
    return DashboardTaskItem(
      id: id,
      title: title,
      projectName: projectName,
      projectIcon: projectIcon,
      projectAccentColor: projectAccentColor,
      dueLabel: dueLabel,
      isDueUrgent: isDueUrgent,
      priority: priority,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

/// Recent project summary card model displayed on the Home Dashboard.
class DashboardProjectItem {
  final String id;
  final String name;
  final String dueDateLabel;
  final double progress;
  final String statusLabel;
  final bool isAtRisk;
  final IconData icon;
  final List<String> memberInitials;
  final String extraBadge;
  final int memberCount;

  const DashboardProjectItem({
    required this.id,
    required this.name,
    required this.dueDateLabel,
    required this.progress,
    required this.statusLabel,
    required this.isAtRisk,
    required this.icon,
    required this.memberInitials,
    required this.extraBadge,
    required this.memberCount,
  });
}

/// Recent activity item for the Home Dashboard stream.
class DashboardActivityItem {
  final String id;
  final String actorName;
  final String actionVerb;
  final String targetName;
  final String trailingText;
  final String timeAgo;
  final IconData icon;
  final bool isPositive;

  const DashboardActivityItem({
    required this.id,
    required this.actorName,
    required this.actionVerb,
    required this.targetName,
    required this.trailingText,
    required this.timeAgo,
    required this.icon,
    required this.isPositive,
  });
}
