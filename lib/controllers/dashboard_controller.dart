import 'package:flutter/foundation.dart';

import '../models/dashboard_models.dart';
import '../services/mock_dashboard_service.dart';

/// Manages Home Dashboard metrics, active tenant display, and interactive tasks.
class DashboardController extends ChangeNotifier {
  final MockDashboardService _service;

  DashboardController({MockDashboardService? service})
      : _service = service ?? MockDashboardService() {
    _loadInitialData();
  }

  String _companyName = 'Acme Corp';
  String _companyInitials = 'AC';
  final List<DashboardTaskItem> _priorityTasks = [];
  final List<DashboardProjectItem> _recentProjects = [];
  final List<DashboardActivityItem> _recentActivity = [];

  String get companyName => _companyName;
  String get companyInitials => _companyInitials;
  List<DashboardTaskItem> get priorityTasks => List.unmodifiable(_priorityTasks);
  List<DashboardProjectItem> get recentProjects =>
      List.unmodifiable(_recentProjects);
  List<DashboardActivityItem> get recentActivity =>
      List.unmodifiable(_recentActivity);

  int get totalProjectsCount => 12;
  int get activeProjectsCount => 8;
  int get totalTasksCount => 48;
  int get completedTasksCount =>
      34 + _priorityTasks.where((task) => task.isCompleted).length;
  int get completionPercent => ((completedTasksCount / totalTasksCount) * 100).round();

  void _loadInitialData() {
    _priorityTasks
      ..clear()
      ..addAll(_service.getPriorityTasks());
    _recentProjects
      ..clear()
      ..addAll(_service.getRecentProjects());
    _recentActivity
      ..clear()
      ..addAll(_service.getRecentActivity());
  }

  void switchCompany({required String name, required String initials}) {
    _companyName = name;
    _companyInitials = initials;
    notifyListeners();
  }

  void toggleTaskCompletion(String taskId) {
    final index = _priorityTasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;
    _priorityTasks[index] = _priorityTasks[index].copyWith(
      isCompleted: !_priorityTasks[index].isCompleted,
    );
    notifyListeners();
  }
}
