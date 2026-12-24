/// Lifecycle state for a SiteRelay project workspace.
enum ProjectLifecycleStatus { planning, active, completed, onHold, archived }

/// Filter options shown in Projects List matching `siterelay_projects_list`.
enum ProjectStatusFilter { all, planning, active, completed, onHold }

/// Filter chips shown on `siterelay_project_members`.
enum ProjectMemberRoleFilter { all, managers, workers, clients }

/// Project-scoped member role displayed in Project Overview & Batch 2.
enum ProjectMemberRole { admin, worker, client }

/// Route arguments for navigating to `ProjectMemberDetailsScreen`.
class ProjectMemberRouteArgs {
  final String projectId;
  final String memberId;

  const ProjectMemberRouteArgs({
    required this.projectId,
    required this.memberId,
  });
}

/// Company member candidate eligible for project assignment.
class EligibleCompanyMember {
  final String id;
  final String fullName;
  final String initials;
  final String email;
  final String companyRoleSubtitle;
  final String? tagBadge;

  const EligibleCompanyMember({
    required this.id,
    required this.fullName,
    required this.initials,
    required this.email,
    required this.companyRoleSubtitle,
    this.tagBadge,
  });
}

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

/// Member preview and detail entry shown across Project Overview & Batch 2.
class ProjectMemberPreviewModel {
  final String id;
  final String fullName;
  final String initials;
  final String email;
  final String subtitle;
  final String roleBadge;
  final ProjectMemberRole role;
  final bool isLead;
  final bool isCurrentUser;
  final bool isSuspended;
  final int assignedTasksCount;
  final int inProgressTasksCount;
  final int doneTasksCount;
  final int storyPoints;
  final int onTimePercent;
  final String addedByNote;

  const ProjectMemberPreviewModel({
    required this.id,
    required this.fullName,
    required this.initials,
    this.email = '',
    required this.subtitle,
    required this.roleBadge,
    required this.role,
    this.isLead = false,
    this.isCurrentUser = false,
    this.isSuspended = false,
    this.assignedTasksCount = 4,
    this.inProgressTasksCount = 2,
    this.doneTasksCount = 2,
    this.storyPoints = 18,
    this.onTimePercent = 94,
    this.addedByNote = 'Added Oct 02, 2024 by Alex Morgan (PM)',
  });

  String get projectRoleTitle => switch (role) {
    ProjectMemberRole.admin => 'Project Manager',
    ProjectMemberRole.worker => 'Worker',
    ProjectMemberRole.client => 'Client',
  };

  ProjectMemberPreviewModel copyWith({
    ProjectMemberRole? role,
    String? roleBadge,
    bool? isSuspended,
  }) {
    return ProjectMemberPreviewModel(
      id: id,
      fullName: fullName,
      initials: initials,
      email: email,
      subtitle: subtitle,
      roleBadge: roleBadge ?? this.roleBadge,
      role: role ?? this.role,
      isLead: isLead,
      isCurrentUser: isCurrentUser,
      isSuspended: isSuspended ?? this.isSuspended,
      assignedTasksCount: assignedTasksCount,
      inProgressTasksCount: inProgressTasksCount,
      doneTasksCount: doneTasksCount,
      storyPoints: storyPoints,
      onTimePercent: onTimePercent,
      addedByNote: addedByNote,
    );
  }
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
    int? memberCount,
    bool? hasCustomBanner,
    List<ProjectMemberPreviewModel>? members,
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
      memberCount: memberCount ?? this.memberCount,
      leadName: leadName,
      leadInitials: leadInitials,
      leadRoleSubtitle: leadRoleSubtitle,
      leadEmail: leadEmail,
      memberInitials: memberInitials,
      extraMembersBadge: extraMembersBadge,
      hasCustomBanner: hasCustomBanner ?? this.hasCustomBanner,
      recentTasks: recentTasks,
      members: members ?? this.members,
    );
  }
}

class ProjectBackEndModel {
  final String id;
  final String companyId;
  final String name;
  final String? description;
  final String status;
  final DateTime startDate;
  final DateTime targetEndDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ProjectBackEndModel({
    required this.id,
    required this.companyId,
    required this.name,
    this.description,
    required this.status,
    required this.startDate,
    required this.targetEndDate,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProjectBackEndModel.fromJson(Map<String, dynamic> json) {
    return ProjectBackEndModel(
      id: json['_id'],
      companyId: json['companyId'],
      name: json['name'],
      description: json['description'],
      status: json['status'],
      startDate: DateTime.parse(json['startDate']),
      targetEndDate: DateTime.parse(json['targetEndDate']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}
