import 'package:flutter/foundation.dart';

import '../models/project_model.dart';
import '../services/mock_project_service.dart';

/// Filter options shown in Projects List matching `siterelay_projects_list`.
enum ProjectStatusFilter { all, planning, active, completed, onHold }

/// Frontend-only state controller for Module 4 Project Management.
class ProjectController extends ChangeNotifier {
  final MockProjectService _service;
  final List<ProjectModel> _projects;
  String _selectedProjectId = '';
  String _searchQuery = '';
  ProjectStatusFilter _statusFilter = ProjectStatusFilter.all;

  ProjectController({MockProjectService? service})
      : _service = service ?? MockProjectService(),
        _projects = [] {
    _projects.addAll(_service.getInitialProjects());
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
