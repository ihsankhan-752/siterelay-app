import 'package:flutter/foundation.dart';

import '../models/project_model.dart';
import '../services/mock_project_service.dart';

/// Filter options shown in Projects List matching `siterelay_projects_list`.
enum ProjectStatusFilter { all, planning, active, completed, onHold }

/// Filter chips shown on `siterelay_project_members`.
enum ProjectMemberRoleFilter { all, managers, workers, clients }

/// Frontend-only state controller for Module 4 Project Management.
class ProjectController extends ChangeNotifier {
  final MockProjectService _service;
  final List<ProjectModel> _projects;
  final List<EligibleCompanyMember> _eligibleCompanyMembers;
  String _selectedProjectId = '';
  String _searchQuery = '';
  ProjectStatusFilter _statusFilter = ProjectStatusFilter.all;

  ProjectController({MockProjectService? service})
      : _service = service ?? MockProjectService(),
        _projects = [],
        _eligibleCompanyMembers = [] {
    _projects.addAll(_service.getInitialProjects());
    _eligibleCompanyMembers.addAll(_service.getEligibleCompanyMembers());
    _selectedProjectId = _projects.isNotEmpty ? _projects.first.id : '';
  }

  List<ProjectModel> get projects => List.unmodifiable(_projects);
  String get searchQuery => _searchQuery;
  ProjectStatusFilter get statusFilter => _statusFilter;

  ProjectModel? get selectedProject {
    if (_projects.isEmpty) return null;
    for (final project in _projects) {
      if (project.id == _selectedProjectId) return project;
    }
    return _projects.first;
  }

  List<ProjectModel> get filteredProjects {
    final query = _searchQuery.trim().toLowerCase();
    return _projects.where((project) {
      if (project.status == ProjectLifecycleStatus.archived) {
        return false;
      }

      final matchesFilter = switch (_statusFilter) {
        ProjectStatusFilter.all => true,
        ProjectStatusFilter.planning =>
          project.status == ProjectLifecycleStatus.planning,
        ProjectStatusFilter.active =>
          project.status == ProjectLifecycleStatus.active,
        ProjectStatusFilter.completed =>
          project.status == ProjectLifecycleStatus.completed,
        ProjectStatusFilter.onHold =>
          project.status == ProjectLifecycleStatus.onHold,
      };

      final matchesQuery = query.isEmpty ||
          project.name.toLowerCase().contains(query) ||
          project.description.toLowerCase().contains(query) ||
          project.leadName.toLowerCase().contains(query) ||
          project.code.toLowerCase().contains(query);

      return matchesFilter && matchesQuery;
    }).toList();
  }

  int countByStatus(ProjectStatusFilter filter) {
    final visible = _projects.where(
      (p) => p.status != ProjectLifecycleStatus.archived,
    );
    return switch (filter) {
      ProjectStatusFilter.all => visible.length,
      ProjectStatusFilter.planning => visible
          .where((p) => p.status == ProjectLifecycleStatus.planning)
          .length,
      ProjectStatusFilter.active => visible
          .where((p) => p.status == ProjectLifecycleStatus.active)
          .length,
      ProjectStatusFilter.completed => visible
          .where((p) => p.status == ProjectLifecycleStatus.completed)
          .length,
      ProjectStatusFilter.onHold => visible
          .where((p) => p.status == ProjectLifecycleStatus.onHold)
          .length,
    };
  }

  ProjectModel? getById(String id) {
    for (final project in _projects) {
      if (project.id == id) return project;
    }
    return null;
  }

  void selectProject(String id) {
    if (_selectedProjectId == id) return;
    _selectedProjectId = id;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void setStatusFilter(ProjectStatusFilter filter) {
    if (_statusFilter == filter) return;
    _statusFilter = filter;
    notifyListeners();
  }

  ProjectModel createProject({
    required String name,
    required String description,
    required String startDateLabel,
    required String endDateLabel,
    bool hasCustomBanner = false,
    String leadName = 'Alex Morgan',
  }) {
    final trimmedName = name.trim();
    final idNumber = 86 + _projects.length;
    final compactStart = _toCompactDate(startDateLabel);
    final compactEnd = _toCompactDate(endDateLabel);

    final created = ProjectModel(
      id: 'prj-$idNumber',
      code: 'SR-PRJ-0$idNumber',
      name: trimmedName,
      description: description.trim().isEmpty
          ? 'New SiteRelay project workspace initialized in Planning phase.'
          : description.trim(),
      status: ProjectLifecycleStatus.planning,
      progressPercent: 8,
      phaseLabel: 'Planning Phase',
      milestoneNote: 'Initial setup & staffing',
      versionTag: 'v0.1-init',
      sprintLabel: 'Sprint 44 • Planning',
      startDateLabel: startDateLabel,
      endDateLabel: endDateLabel,
      dateRangeCompact: '$compactStart • $compactEnd',
      daysLeftLabel: '60d left',
      totalTasks: 0,
      doneTasks: 0,
      pendingTasks: 0,
      memberCount: 1,
      leadName: leadName,
      leadInitials: _initialsFor(leadName),
      leadRoleSubtitle: 'Project Manager',
      leadEmail: 'alex@acme-corp.com',
      memberInitials: [_initialsFor(leadName)],
      extraMembersBadge: '',
      hasCustomBanner: hasCustomBanner,
      members: [
        ProjectMemberPreviewModel(
          id: 'pm-creator',
          fullName: leadName,
          initials: _initialsFor(leadName),
          subtitle: 'Project Manager',
          roleBadge: 'Admin',
          role: ProjectMemberRole.admin,
          isLead: true,
        ),
      ],
    );

    _projects.insert(0, created);
    _selectedProjectId = created.id;
    notifyListeners();
    return created;
  }

  void updateProject({
    required String projectId,
    required String name,
    required String description,
    required String startDateLabel,
    required String endDateLabel,
    required ProjectLifecycleStatus status,
    required bool hasCustomBanner,
  }) {
    final index = _projects.indexWhere((p) => p.id == projectId);
    if (index == -1) return;

    final existing = _projects[index];
    final compactStart = _toCompactDate(startDateLabel);
    final compactEnd = _toCompactDate(endDateLabel);

    final nextPhase = switch (status) {
      ProjectLifecycleStatus.planning => 'Phase 1 Scoping',
      ProjectLifecycleStatus.active => 'Sprint Progress',
      ProjectLifecycleStatus.completed => 'Deployment Live',
      ProjectLifecycleStatus.onHold => 'Paused Pending Review',
      ProjectLifecycleStatus.archived => 'Archived Read-Only',
    };

    final nextProgress = status == ProjectLifecycleStatus.completed
        ? 100
        : existing.progressPercent;

    _projects[index] = existing.copyWith(
      name: name.trim(),
      description: description.trim(),
      status: status,
      progressPercent: nextProgress,
      phaseLabel: nextPhase,
      startDateLabel: startDateLabel,
      endDateLabel: endDateLabel,
      dateRangeCompact: '$compactStart • $compactEnd',
      hasCustomBanner: hasCustomBanner,
    );
    notifyListeners();
  }

  void archiveProject(String projectId) {
    final index = _projects.indexWhere((p) => p.id == projectId);
    if (index == -1) return;
    _projects[index] = _projects[index].copyWith(
      status: ProjectLifecycleStatus.archived,
      phaseLabel: 'Archived Read-Only',
    );
    notifyListeners();
  }

  void deleteProject(String projectId) {
    _projects.removeWhere((p) => p.id == projectId);
    if (_selectedProjectId == projectId && _projects.isNotEmpty) {
      _selectedProjectId = _projects.first.id;
    }
    notifyListeners();
  }

  List<ProjectMemberPreviewModel> filterProjectMembers(
    String projectId,
    String query,
    ProjectMemberRoleFilter filter,
  ) {
    final project = getById(projectId) ?? selectedProject;
    if (project == null) return const [];
    final q = query.trim().toLowerCase();

    return project.members.where((member) {
      final matchesRole = switch (filter) {
        ProjectMemberRoleFilter.all => true,
        ProjectMemberRoleFilter.managers =>
          member.role == ProjectMemberRole.admin,
        ProjectMemberRoleFilter.workers =>
          member.role == ProjectMemberRole.worker,
        ProjectMemberRoleFilter.clients =>
          member.role == ProjectMemberRole.client,
      };

      final matchesQuery = q.isEmpty ||
          member.fullName.toLowerCase().contains(q) ||
          member.email.toLowerCase().contains(q) ||
          member.subtitle.toLowerCase().contains(q);

      return matchesRole && matchesQuery;
    }).toList();
  }

  int countProjectMembersByRole(
    String projectId,
    ProjectMemberRoleFilter filter,
  ) {
    final project = getById(projectId) ?? selectedProject;
    if (project == null) return 0;
    return switch (filter) {
      ProjectMemberRoleFilter.all => project.members.length,
      ProjectMemberRoleFilter.managers => project.members
          .where((m) => m.role == ProjectMemberRole.admin)
          .length,
      ProjectMemberRoleFilter.workers => project.members
          .where((m) => m.role == ProjectMemberRole.worker)
          .length,
      ProjectMemberRoleFilter.clients => project.members
          .where((m) => m.role == ProjectMemberRole.client)
          .length,
    };
  }

  ProjectMemberPreviewModel? getProjectMember(
    String projectId,
    String memberId,
  ) {
    final project = getById(projectId) ?? selectedProject;
    if (project == null) return null;
    for (final member in project.members) {
      if (member.id == memberId) return member;
    }
    return null;
  }

  List<EligibleCompanyMember> getEligibleCandidates(
    String projectId,
    String query,
  ) {
    final q = query.trim().toLowerCase();
    return _eligibleCompanyMembers.where((candidate) {
      if (q.isEmpty) return true;
      return candidate.fullName.toLowerCase().contains(q) ||
          candidate.email.toLowerCase().contains(q) ||
          candidate.companyRoleSubtitle.toLowerCase().contains(q);
    }).toList();
  }

  bool isMemberInProject(String projectId, String email) {
    final project = getById(projectId) ?? selectedProject;
    if (project == null) return false;
    return project.members.any(
      (m) => m.email.toLowerCase() == email.toLowerCase(),
    );
  }

  String? roleTitleInProject(String projectId, String email) {
    final project = getById(projectId) ?? selectedProject;
    if (project == null) return null;
    for (final member in project.members) {
      if (member.email.toLowerCase() == email.toLowerCase()) {
        return member.projectRoleTitle;
      }
    }
    return null;
  }

  void addMembersToProject({
    required String projectId,
    required List<EligibleCompanyMember> selected,
    required ProjectMemberRole role,
  }) {
    final index = _projects.indexWhere((p) => p.id == projectId);
    if (index == -1 || selected.isEmpty) return;

    final existing = _projects[index];
    final nextMembers = List<ProjectMemberPreviewModel>.from(existing.members);
    var addedCount = 0;

    final (roleBadge, subtitlePrefix) = switch (role) {
      ProjectMemberRole.admin => ('Admin', 'Project Manager'),
      ProjectMemberRole.worker => ('Contributor', 'Worker'),
      ProjectMemberRole.client => ('Observer', 'Client'),
    };

    for (final candidate in selected) {
      if (nextMembers.any(
        (m) => m.email.toLowerCase() == candidate.email.toLowerCase(),
      )) {
        continue;
      }
      addedCount++;
      nextMembers.add(
        ProjectMemberPreviewModel(
          id: 'pm-${DateTime.now().millisecondsSinceEpoch}-$addedCount',
          fullName: candidate.fullName,
          initials: candidate.initials,
          email: candidate.email,
          subtitle: '$subtitlePrefix • ${candidate.companyRoleSubtitle.split('•').last.trim()}',
          roleBadge: roleBadge,
          role: role,
          assignedTasksCount: 0,
          inProgressTasksCount: 0,
          doneTasksCount: 0,
          storyPoints: 0,
          onTimePercent: 100,
          addedByNote: 'Added today by Alex Morgan (PM)',
        ),
      );
    }

    if (addedCount == 0) return;
    _projects[index] = existing.copyWith(
      members: nextMembers,
      memberCount: existing.memberCount + addedCount,
    );
    notifyListeners();
  }

  void updateProjectMemberRole({
    required String projectId,
    required String memberId,
    required ProjectMemberRole nextRole,
  }) {
    final index = _projects.indexWhere((p) => p.id == projectId);
    if (index == -1) return;

    final existing = _projects[index];
    final nextBadge = switch (nextRole) {
      ProjectMemberRole.admin => 'Project Manager',
      ProjectMemberRole.worker => 'Worker',
      ProjectMemberRole.client => 'Observer',
    };

    final nextMembers = existing.members.map((m) {
      if (m.id != memberId) return m;
      return m.copyWith(role: nextRole, roleBadge: nextBadge);
    }).toList();

    _projects[index] = existing.copyWith(members: nextMembers);
    notifyListeners();
  }

  void toggleProjectMemberSuspension({
    required String projectId,
    required String memberId,
  }) {
    final index = _projects.indexWhere((p) => p.id == projectId);
    if (index == -1) return;

    final existing = _projects[index];
    final nextMembers = existing.members.map((m) {
      if (m.id != memberId) return m;
      return m.copyWith(isSuspended: !m.isSuspended);
    }).toList();

    _projects[index] = existing.copyWith(members: nextMembers);
    notifyListeners();
  }

  void removeMemberFromProject({
    required String projectId,
    required String memberId,
  }) {
    final index = _projects.indexWhere((p) => p.id == projectId);
    if (index == -1) return;

    final existing = _projects[index];
    final nextMembers =
        existing.members.where((m) => m.id != memberId).toList();
    if (nextMembers.length == existing.members.length) return;

    _projects[index] = existing.copyWith(
      members: nextMembers,
      memberCount: (existing.memberCount - 1).clamp(0, 999),
    );
    notifyListeners();
  }

  String _toCompactDate(String fullDate) {
    final parts = fullDate.split(',');
    return parts.first.trim();
  }

  String _initialsFor(String name) {
    final words = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.length >= 2) {
      return '${words[0][0]}${words[1][0]}'.toUpperCase();
    }
    return words.isNotEmpty ? words.first[0].toUpperCase() : 'AM';
  }
}
