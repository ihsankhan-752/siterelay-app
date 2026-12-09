/// Lifecycle state for a SiteRelay project workspace.
enum ProjectLifecycleStatus { planning, active, completed, onHold, archived }

/// Project-scoped member role displayed in Project Overview & Batch 2.
enum ProjectMemberRole { admin, worker, client }

/// Task summary card shown in Project Overview's Recent Tasks section.
class ProjectTaskPreviewModel {
  final String id;
  final String code;
  final String title;
  final String priorityLabel;
  final String statusLabel;
  final String assigneeName;
  final String assigneeInitials;
  final String dueLabel;
  final bool isDone;
  final bool isUrgent;
  final bool isInReview;

  const ProjectTaskPreviewModel({
    required this.id,
    required this.code,
    required this.title,
    required this.priorityLabel,
    required this.statusLabel,
    required this.assigneeName,
    required this.assigneeInitials,
    required this.dueLabel,
    this.isDone = false,
    this.isUrgent = false,
    this.isInReview = false,
  });
}

/// Member preview entry shown in Project Overview.
class ProjectMemberPreviewModel {
  final String id;
  final String fullName;
  final String initials;
  final String subtitle;
  final String roleBadge;
  final ProjectMemberRole role;
  final bool isLead;

  const ProjectMemberPreviewModel({
    required this.id,
    required this.fullName,
    required this.initials,
    required this.subtitle,
    required this.roleBadge,
    required this.role,
    this.isLead = false,
  });
}

/// Project entity powering Module 4 (Projects List, Overview, Create, Edit).
class ProjectModel {
  final String id;
  final String code;
  final String name;
  final String description;
  final ProjectLifecycleStatus status;
  final int progressPercent;
  final String phaseLabel;
  final String milestoneNote;
  final String versionTag;
  final String sprintLabel;
  final String startDateLabel;
  final String endDateLabel;
  final String dateRangeCompact;
  final String daysLeftLabel;
  final int totalTasks;
  final int doneTasks;
  final int pendingTasks;
  final int memberCount;
  final String leadName;
  final String leadInitials;
  final String leadRoleSubtitle;
  final String leadEmail;
  final List<String> memberInitials;
  final String extraMembersBadge;
  final bool hasCustomBanner;
  final List<ProjectTaskPreviewModel> recentTasks;
  final List<ProjectMemberPreviewModel> members;

  const ProjectModel({
    required this.id,
    required this.code,
    required this.name,
    required this.description,
    required this.status,
    required this.progressPercent,
    required this.phaseLabel,
    required this.milestoneNote,
    required this.versionTag,
    required this.sprintLabel,
    required this.startDateLabel,
    required this.endDateLabel,
    required this.dateRangeCompact,
    required this.daysLeftLabel,
    required this.totalTasks,
    required this.doneTasks,
    required this.pendingTasks,
    required this.memberCount,
    required this.leadName,
    required this.leadInitials,
    required this.leadRoleSubtitle,
    required this.leadEmail,
    required this.memberInitials,
    required this.extraMembersBadge,
    this.hasCustomBanner = true,
    this.recentTasks = const [],
    this.members = const [],
  });

  String get statusLabel => switch (status) {
    ProjectLifecycleStatus.planning => 'Planning',
    ProjectLifecycleStatus.active => 'Active',
    ProjectLifecycleStatus.completed => 'Completed',
    ProjectLifecycleStatus.onHold => 'On Hold',
    ProjectLifecycleStatus.archived => 'Archived',
  };

  ProjectModel copyWith({
    String? name,
    String? description,
    ProjectLifecycleStatus? status,
    int? progressPercent,
    String? phaseLabel,
    String? startDateLabel,
    String? endDateLabel,
    String? dateRangeCompact,
    bool? hasCustomBanner,
  }) {
    return ProjectModel(
      id: id,
      code: code,
      name: name ?? this.name,
      description: description ?? this.description,
      status: status ?? this.status,
      progressPercent: progressPercent ?? this.progressPercent,
      phaseLabel: phaseLabel ?? this.phaseLabel,
      milestoneNote: milestoneNote,
      versionTag: versionTag,
      sprintLabel: sprintLabel,
      startDateLabel: startDateLabel ?? this.startDateLabel,
      endDateLabel: endDateLabel ?? this.endDateLabel,
      dateRangeCompact: dateRangeCompact ?? this.dateRangeCompact,
      daysLeftLabel: daysLeftLabel,
      totalTasks: totalTasks,
      doneTasks: doneTasks,
      pendingTasks: pendingTasks,
      memberCount: memberCount,
      leadName: leadName,
      leadInitials: leadInitials,
      leadRoleSubtitle: leadRoleSubtitle,
      leadEmail: leadEmail,
      memberInitials: memberInitials,
      extraMembersBadge: extraMembersBadge,
      hasCustomBanner: hasCustomBanner ?? this.hasCustomBanner,
      recentTasks: recentTasks,
      members: members,
    );
  }
}
