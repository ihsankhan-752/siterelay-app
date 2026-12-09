import 'package:flutter/foundation.dart';

import '../models/project_model.dart';
import '../models/task_model.dart';
import '../services/mock_task_service.dart';

/// Frontend-only controller managing All Tasks, My Tasks, filters, and Task Details.
class TaskController extends ChangeNotifier {
  final MockTaskService _service;
  final List<TaskModel> _tasks;
  String _selectedTaskId = '';
  String _searchQuery = '';
  Set<TaskStatus> _statusFilters = {};
  Set<TaskPriority> _priorityFilters = {};
  String? _projectFilterId;
  String? _assigneeFilter; // null = Anyone, '__me__', '__unassigned__', or id
  String _dueDateFilter = 'Anytime';
  String _focusAreaFilter = 'All Focus Areas';

  TaskController({MockTaskService? service})
      : _service = service ?? MockTaskService(),
        _tasks = [] {
    _tasks.addAll(_service.getInitialTasks());
    _selectedTaskId = _tasks.isNotEmpty ? _tasks.first.id : '';
  }

  List<TaskModel> get tasks => List.unmodifiable(_tasks);
  String get searchQuery => _searchQuery;
  TaskStatus? get statusFilter =>
      _statusFilters.length == 1 ? _statusFilters.first : null;
  TaskPriority? get priorityFilter =>
      _priorityFilters.length == 1 ? _priorityFilters.first : null;
  Set<TaskStatus> get statusFilters => Set.unmodifiable(_statusFilters);
  Set<TaskPriority> get priorityFilters => Set.unmodifiable(_priorityFilters);
  String? get projectFilterId => _projectFilterId;
  String? get assigneeFilter => _assigneeFilter;
  String get dueDateFilter => _dueDateFilter;
  String get focusAreaFilter => _focusAreaFilter;

  int get activeFilterCount {
    var count = 0;
    if (_statusFilters.isNotEmpty) count++;
    if (_priorityFilters.isNotEmpty) count++;
    if (_projectFilterId != null) count++;
    if (_assigneeFilter != null) count++;
    if (_dueDateFilter != 'Anytime') count++;
    return count;
  }

  TaskModel? get selectedTask {
    if (_tasks.isEmpty) return null;
    for (final task in _tasks) {
      if (task.id == _selectedTaskId) return task;
    }
    return _tasks.first;
  }

  List<TaskModel> get filteredAllTasks {
    return _filterTasks(
      query: _searchQuery,
      statuses: _statusFilters,
      priorities: _priorityFilters,
      projectId: _projectFilterId,
      assigneeFilter: _assigneeFilter,
      dueDateFilter: _dueDateFilter,
    );
  }

  int countMatchesForPreset({
    required Set<TaskStatus> statuses,
    required Set<TaskPriority> priorities,
    String? projectId,
    String? assigneeFilter,
    required String dueDateFilter,
  }) {
    return _filterTasks(
      query: _searchQuery,
      statuses: statuses,
      priorities: priorities,
      projectId: projectId,
      assigneeFilter: assigneeFilter,
      dueDateFilter: dueDateFilter,
    ).length;
  }

  List<TaskModel> _filterTasks({
    required String query,
    required Set<TaskStatus> statuses,
    required Set<TaskPriority> priorities,
    String? projectId,
    String? assigneeFilter,
    required String dueDateFilter,
  }) {
    final q = query.trim().toLowerCase();
    return _tasks.where((task) {
      final matchesStatus =
          statuses.isEmpty || statuses.contains(task.status);
      final matchesPriority =
          priorities.isEmpty || priorities.contains(task.priority);
      final matchesProject =
          projectId == null || task.projectId == projectId;

      final matchesAssignee = switch (assigneeFilter) {
        null => true,
        '__me__' => task.isAssignedToCurrentUser,
        '__unassigned__' => task.isUnassigned,
        _ =>
          task.assigneeId == assigneeFilter ||
          (task.assigneeName?.toLowerCase() == assigneeFilter.toLowerCase()),
      };

      final matchesDue = switch (dueDateFilter) {
        'Today' => task.bucket == TaskScheduleBucket.today || task.isDueUrgent,
        'This Week' =>
          task.bucket == TaskScheduleBucket.today ||
          task.bucket == TaskScheduleBucket.upcoming,
        'Overdue' => task.isOverdue || task.bucket == TaskScheduleBucket.overdue,
        _ => true,
      };

      final matchesQuery = q.isEmpty ||
          task.title.toLowerCase().contains(q) ||
          task.code.toLowerCase().contains(q) ||
          task.projectName.toLowerCase().contains(q) ||
          task.diagnosticTags.any((t) => t.toLowerCase().contains(q));

      return matchesStatus &&
          matchesPriority &&
          matchesProject &&
          matchesAssignee &&
          matchesDue &&
          matchesQuery;
    }).toList();
  }

  List<TaskModel> get myTasks {
    return _tasks.where((task) {
      if (!task.isAssignedToCurrentUser) return false;
      if (_focusAreaFilter == 'All Focus Areas') return true;
      return task.focusAreaTag == _focusAreaFilter;
    }).toList();
  }

  List<TaskModel> myTasksForBucket(TaskScheduleBucket bucket) {
    return myTasks.where((task) => task.bucket == bucket).toList();
  }

  int get myAssignedCount =>
      _tasks.where((t) => t.isAssignedToCurrentUser && !t.isCompleted).length;

  int get myInProgressCount => _tasks
      .where(
        (t) =>
            t.isAssignedToCurrentUser && t.status == TaskStatus.inProgress,
      )
      .length;

  int get myDueSoonCount => _tasks
      .where(
        (t) =>
            t.isAssignedToCurrentUser &&
            !t.isCompleted &&
            (t.isDueUrgent || t.isOverdue),
      )
      .length;

  int get myCompletedCount =>
      34 +
      _tasks
          .where((t) => t.isAssignedToCurrentUser && t.isCompleted)
          .length;

  int countByStatus(TaskStatus? status) {
    if (status == null) return _tasks.length;
    return _tasks.where((t) => t.status == status).length;
  }

  int countByPriority(TaskPriority? priority) {
    if (priority == null) return _tasks.length;
    return _tasks.where((t) => t.priority == priority).length;
  }

  TaskModel? getById(String id) {
    for (final task in _tasks) {
      if (task.id == id) return task;
    }
    return null;
  }

  void selectTask(String id) {
    if (_selectedTaskId == id) return;
    _selectedTaskId = id;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void setStatusFilter(TaskStatus? status) {
    _statusFilters = status == null ? {} : {status};
    notifyListeners();
  }

  void setPriorityFilter(TaskPriority? priority) {
    _priorityFilters = priority == null ? {} : {priority};
    notifyListeners();
  }

  void applyAdvancedFilters({
    required Set<TaskStatus> statuses,
    required Set<TaskPriority> priorities,
    String? projectId,
    String? assigneeFilter,
    required String dueDateFilter,
  }) {
    _statusFilters = Set<TaskStatus>.from(statuses);
    _priorityFilters = Set<TaskPriority>.from(priorities);
    _projectFilterId = projectId;
    _assigneeFilter = assigneeFilter;
    _dueDateFilter = dueDateFilter;
    notifyListeners();
  }

  void setFocusAreaFilter(String focusArea) {
    if (_focusAreaFilter == focusArea) return;
    _focusAreaFilter = focusArea;
    notifyListeners();
  }

  void resetFilters() {
    _searchQuery = '';
    _statusFilters = {};
    _priorityFilters = {};
    _projectFilterId = null;
    _assigneeFilter = null;
    _dueDateFilter = 'Anytime';
    _focusAreaFilter = 'All Focus Areas';
    notifyListeners();
  }

  void toggleComplete(String taskId) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;
    final current = _tasks[index];
    final nextStatus = current.isCompleted
        ? TaskStatus.inProgress
        : TaskStatus.completed;
    updateStatus(taskId, nextStatus);
  }

  void updateStatus(
    String taskId,
    TaskStatus nextStatus, {
    String? note,
  }) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;
    final existing = _tasks[index];
    final trimmedNote = note?.trim() ?? '';
    if (existing.status == nextStatus && trimmedNote.isEmpty) return;

    final nextStatusLabel = switch (nextStatus) {
      TaskStatus.todo => 'To Do',
      TaskStatus.inProgress => 'In Progress',
      TaskStatus.review => 'Review',
      TaskStatus.completed => 'Completed',
    };

    final description = trimmedNote.isEmpty
        ? 'Transitioned state from ${existing.statusLabel} to $nextStatusLabel.'
        : 'Transitioned state to $nextStatusLabel — $trimmedNote';

    final updatedAudit = [
      TaskAuditEntry(
        id: 'aud-${DateTime.now().millisecondsSinceEpoch}',
        title: 'Status changed to $nextStatusLabel',
        description: description,
        timeAgo: 'Just now',
        kind: 'status',
      ),
      ...existing.auditTrail,
    ];

    _tasks[index] = existing.copyWith(
      status: nextStatus,
      updatedNote: 'Updated just now by Alex Morgan',
      auditTrail: updatedAudit,
    );
    notifyListeners();
  }

  TaskModel createTask({
    required String projectId,
    required String projectName,
    required String title,
    required String description,
    required TaskPriority priority,
    required String dueLabel,
    required String dueDateFormatted,
  }) {
    final nextNumber = 1436 + _tasks.length;
    final created = TaskModel(
      id: 'task-$nextNumber',
      code: 'SR-$nextNumber',
      title: title.trim(),
      description: description.trim().isEmpty
          ? 'Created inside $projectName telemetry queue.'
          : description.trim(),
      projectId: projectId,
      projectName: projectName,
      focusAreaTag: projectName.contains('Cloud')
          ? 'Cloud Migration'
          : projectName.contains('Ingestion')
              ? 'Telemetry Engine'
              : 'Mobile v2.0',
      companyName: 'Acme Corporation',
      status: TaskStatus.todo,
      priority: priority,
      bucket: TaskScheduleBucket.upcoming,
      dueLabel: dueLabel.isEmpty ? 'No due date' : dueLabel,
      dueDateFormatted: dueDateFormatted.isEmpty ? 'Not scheduled' : dueDateFormatted,
      dueCountdownLabel: dueLabel.isEmpty ? 'Backlog' : 'Scheduled',
      createdByNote: 'Created today by Alex Morgan (PM)',
      updatedNote: 'Created just now',
      diagnosticTags: const ['New Item', 'Sprint 42'],
      branchName: 'feat/sr-$nextNumber',
      auditTrail: [
        TaskAuditEntry(
          id: 'aud-${DateTime.now().millisecondsSinceEpoch}',
          title: 'Task Created',
          description: 'Alex Morgan created SR-$nextNumber in $projectName (Unassigned).',
          timeAgo: 'Just now',
          kind: 'status',
        ),
      ],
    );

    _tasks.insert(0, created);
    _selectedTaskId = created.id;
    notifyListeners();
    return created;
  }

  void updateTask({
    required String taskId,
    required String title,
    required String description,
    required TaskPriority priority,
    required String dueLabel,
    required String dueDateFormatted,
  }) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;
    final existing = _tasks[index];
    final updatedAudit = [
      TaskAuditEntry(
        id: 'aud-${DateTime.now().millisecondsSinceEpoch}',
        title: 'Task Details Updated',
        description: 'Alex Morgan updated title, priority, or schedule.',
        timeAgo: 'Just now',
        kind: 'status',
      ),
      ...existing.auditTrail,
    ];

    _tasks[index] = existing.copyWith(
      title: title.trim(),
      description: description.trim(),
      priority: priority,
      dueLabel: dueLabel.isEmpty ? 'No due date set' : dueLabel,
      dueDateFormatted:
          dueDateFormatted.isEmpty ? 'No due date set' : dueDateFormatted,
      dueCountdownLabel: dueDateFormatted.isEmpty ? 'Unscheduled' : 'Updated',
      updatedNote: 'Updated just now by Alex Morgan',
      auditTrail: updatedAudit,
    );
    notifyListeners();
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((t) => t.id == taskId);
    if (_selectedTaskId == taskId && _tasks.isNotEmpty) {
      _selectedTaskId = _tasks.first.id;
    }
    notifyListeners();
  }

  void assignTaskToMember({
    required String taskId,
    ProjectMemberPreviewModel? member,
  }) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;
    final existing = _tasks[index];

    if (member == null) {
      final updatedAudit = [
        TaskAuditEntry(
          id: 'aud-${DateTime.now().millisecondsSinceEpoch}',
          title: 'Task Unassigned',
          description: 'Alex Morgan returned ${existing.code} to the ready pool.',
          timeAgo: 'Just now',
          kind: 'assign',
        ),
        ...existing.auditTrail,
      ];
      _tasks[index] = existing.copyWith(
        clearAssignee: true,
        updatedNote: 'Unassigned just now by Alex Morgan',
        auditTrail: updatedAudit,
      );
      notifyListeners();
      return;
    }

    final updatedAudit = [
      TaskAuditEntry(
        id: 'aud-${DateTime.now().millisecondsSinceEpoch}',
        title: 'Task Assignment',
        description:
            'Alex Morgan assigned ${existing.code} to ${member.fullName}.',
        timeAgo: 'Just now',
        kind: 'assign',
      ),
      ...existing.auditTrail,
    ];

    _tasks[index] = existing.copyWith(
      assigneeId: member.id,
      assigneeName: member.fullName,
      assigneeInitials: member.initials,
      assigneeEmail: member.email,
      assigneeRoleSubtitle: member.subtitle,
      isAssignedToCurrentUser: member.isCurrentUser,
      updatedNote: 'Assigned just now by Alex Morgan',
      auditTrail: updatedAudit,
    );
    notifyListeners();
  }

  void assignToCurrentUser(String taskId) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;
    final existing = _tasks[index];
    final updatedAudit = [
      TaskAuditEntry(
        id: 'aud-${DateTime.now().millisecondsSinceEpoch}',
        title: 'Self-Assigned Task',
        description: 'Alex Morgan took ownership of ${existing.code}.',
        timeAgo: 'Just now',
        kind: 'assign',
      ),
      ...existing.auditTrail,
    ];

    _tasks[index] = existing.copyWith(
      assigneeId: 'pm-1',
      assigneeName: 'Alex Morgan',
      assigneeInitials: 'AM',
      assigneeEmail: 'alex@acme-corp.com',
      assigneeRoleSubtitle: 'Admin • Senior Infrastructure Eng',
      isAssignedToCurrentUser: true,
      updatedNote: 'Assigned just now',
      auditTrail: updatedAudit,
    );
    notifyListeners();
  }
}
