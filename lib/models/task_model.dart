/// Execution lifecycle state for a SiteRelay task.
enum TaskStatus { todo, inProgress, review, completed }

/// Triage priority level for a task.
enum TaskPriority { urgent, high, medium, low }

/// Grouping bucket used in the personal My Tasks queue.
enum TaskScheduleBucket { today, upcoming, overdue }

/// Immutable audit log entry shown inside Task Details.
class TaskAuditEntry {
  final String id;
  final String title;
  final String description;
  final String timeAgo;
  final String kind; // 'commit', 'status', 'assign'

  const TaskAuditEntry({
    required this.id,
    required this.title,
    required this.description,
    required this.timeAgo,
    required this.kind,
  });
}

/// Core task entity powering Module 5 (All Tasks, My Tasks, Task Details, Forms).
class TaskModel {
  final String id;
  final String code;
  final String title;
  final String description;
  final String projectId;
  final String projectName;
  final String focusAreaTag;
  final String companyName;
  final TaskStatus status;
  final TaskPriority priority;
  final TaskScheduleBucket bucket;
  final String dueLabel;
  final String dueDateFormatted;
  final String dueCountdownLabel;
  final bool isDueUrgent;
  final bool isOverdue;
  final String? assigneeId;
  final String? assigneeName;
  final String? assigneeInitials;
  final String? assigneeEmail;
  final String? assigneeRoleSubtitle;
  final bool isAssignedToCurrentUser;
  final String createdByNote;
  final String updatedNote;
  final List<String> diagnosticTags;
  final String branchName;
  final String workloadLabel;
  final List<TaskAuditEntry> auditTrail;

  const TaskModel({
    required this.id,
    required this.code,
    required this.title,
    required this.description,
    required this.projectId,
    required this.projectName,
    required this.focusAreaTag,
    required this.companyName,
    required this.status,
    required this.priority,
    required this.bucket,
    required this.dueLabel,
    required this.dueDateFormatted,
    required this.dueCountdownLabel,
    this.isDueUrgent = false,
    this.isOverdue = false,
    this.assigneeId,
    this.assigneeName,
    this.assigneeInitials,
    this.assigneeEmail,
    this.assigneeRoleSubtitle,
    this.isAssignedToCurrentUser = false,
    required this.createdByNote,
    required this.updatedNote,
    this.diagnosticTags = const [],
    this.branchName = 'main',
    this.workloadLabel = '3 Sprint Tasks',
    this.auditTrail = const [],
  });

  bool get isUnassigned => assigneeName == null || assigneeName!.isEmpty;
  bool get isCompleted => status == TaskStatus.completed;

  String get statusLabel => switch (status) {
    TaskStatus.todo => 'To Do',
    TaskStatus.inProgress => 'In Progress',
    TaskStatus.review => 'Review',
    TaskStatus.completed => 'Completed',
  };

  String get priorityLabel => switch (priority) {
    TaskPriority.urgent => 'Urgent',
    TaskPriority.high => 'High',
    TaskPriority.medium => 'Medium',
    TaskPriority.low => 'Low',
  };

  TaskModel copyWith({
    String? title,
    String? description,
    TaskStatus? status,
    TaskPriority? priority,
    String? dueLabel,
    String? dueDateFormatted,
    String? dueCountdownLabel,
    String? assigneeId,
    String? assigneeName,
    String? assigneeInitials,
    String? assigneeEmail,
    String? assigneeRoleSubtitle,
    bool? isAssignedToCurrentUser,
    bool clearAssignee = false,
    String? updatedNote,
    List<TaskAuditEntry>? auditTrail,
  }) {
    return TaskModel(
      id: id,
      code: code,
      title: title ?? this.title,
      description: description ?? this.description,
      projectId: projectId,
      projectName: projectName,
      focusAreaTag: focusAreaTag,
      companyName: companyName,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      bucket: bucket,
      dueLabel: dueLabel ?? this.dueLabel,
      dueDateFormatted: dueDateFormatted ?? this.dueDateFormatted,
      dueCountdownLabel: dueCountdownLabel ?? this.dueCountdownLabel,
      isDueUrgent: isDueUrgent,
      isOverdue: isOverdue,
      assigneeId: clearAssignee ? null : (assigneeId ?? this.assigneeId),
      assigneeName: clearAssignee ? null : (assigneeName ?? this.assigneeName),
      assigneeInitials:
          clearAssignee ? null : (assigneeInitials ?? this.assigneeInitials),
      assigneeEmail: clearAssignee ? null : (assigneeEmail ?? this.assigneeEmail),
      assigneeRoleSubtitle: clearAssignee
          ? null
          : (assigneeRoleSubtitle ?? this.assigneeRoleSubtitle),
      isAssignedToCurrentUser: clearAssignee
          ? false
          : (isAssignedToCurrentUser ?? this.isAssignedToCurrentUser),
      createdByNote: createdByNote,
      updatedNote: updatedNote ?? this.updatedNote,
      diagnosticTags: diagnosticTags,
      branchName: branchName,
      workloadLabel: workloadLabel,
      auditTrail: auditTrail ?? this.auditTrail,
    );
  }
}
