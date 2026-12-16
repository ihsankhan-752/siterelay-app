import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/task_model.dart';
import '../../../../utils/lists/app_lists.dart';
import '../widgets/my_tasks_content.dart';
import '../widgets/task_filters_sheet.dart';
import '../widgets/task_status_and_priority_badges.dart';
import 'widgets/no_matching_tasks_card.dart';
import 'widgets/task_card_quick_actions_sheet.dart';
import 'widgets/task_filter_bars.dart';
import 'widgets/task_list_card.dart';
import 'widgets/task_search_and_filter_bar.dart';
import 'widgets/tasks_options_sheet.dart';
import 'widgets/tasks_top_header.dart';

class AllTasksScreen extends StatefulWidget {
  final bool showBackButton;
  final bool initialShowMyTasks;

  const AllTasksScreen({
    super.key,
    this.showBackButton = false,
    this.initialShowMyTasks = false,
  });

  @override
  State<AllTasksScreen> createState() => _AllTasksScreenState();
}

class _AllTasksScreenState extends State<AllTasksScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final List<TaskModel> _tasks = List<TaskModel>.from(AppLists.tasks);

  late bool _showMyTasks;
  String _searchQuery = '';
  TaskStatus? _statusFilter;
  TaskPriority? _priorityFilter;

  @override
  void initState() {
    super.initState();
    _showMyTasks = widget.initialShowMyTasks;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  int get _activeFilterCount {
    var count = 0;
    if (_statusFilter != null) count++;
    if (_priorityFilter != null) count++;
    return count;
  }

  int get _myAssignedCount =>
      _tasks.where((t) => t.isAssignedToCurrentUser && !t.isCompleted).length;

  List<TaskModel> get _filteredAllTasks {
    final q = _searchQuery.trim().toLowerCase();
    return _tasks.where((task) {
      final matchesStatus =
          _statusFilter == null || task.status == _statusFilter;
      final matchesPriority =
          _priorityFilter == null || task.priority == _priorityFilter;
      final matchesQuery =
          q.isEmpty ||
          task.title.toLowerCase().contains(q) ||
          task.code.toLowerCase().contains(q) ||
          task.projectName.toLowerCase().contains(q) ||
          task.diagnosticTags.any((t) => t.toLowerCase().contains(q));
      return matchesStatus && matchesPriority && matchesQuery;
    }).toList();
  }

  int _countByStatus(TaskStatus? status) {
    if (status == null) return _tasks.length;
    return _tasks.where((t) => t.status == status).length;
  }

  int _countByPriority(TaskPriority? priority) {
    if (priority == null) return _tasks.length;
    return _tasks.where((t) => t.priority == priority).length;
  }

  void _resetFilters() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _statusFilter = null;
      _priorityFilter = null;
    });
  }

  void _toggleComplete(String taskId) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;
    final current = _tasks[index];
    setState(() {
      _tasks[index] = current.copyWith(
        status: current.isCompleted
            ? TaskStatus.inProgress
            : TaskStatus.completed,
      );
    });
  }

  void _updateTaskStatus(String taskId, TaskStatus nextStatus) {
    final idx = _tasks.indexWhere((t) => t.id == taskId);
    if (idx == -1) return;
    setState(() {
      _tasks[idx] = _tasks[idx].copyWith(status: nextStatus);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tasks = _filteredAllTasks;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: widget.showBackButton,
        child: Column(
          children: [
            TasksTopHeader(
              companyName: 'Acme Corp',
              title: _showMyTasks ? 'My Tasks' : 'Tasks',
              showBackButton: widget.showBackButton,
              onSearchTap: () {
                if (_showMyTasks) {
                  setState(() => _showMyTasks = false);
                }
                _searchFocusNode.requestFocus();
              },
              onFilterTap: () =>
                  showTasksOptionsSheet(context, onResetFilters: _resetFilters),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  if (!_showMyTasks) ...[
                    TaskSearchAndFilterBar(
                      controller: _searchController,
                      focusNode: _searchFocusNode,
                      searchQuery: _searchQuery,
                      activeFilterCount: _activeFilterCount,
                      onChanged: (value) =>
                          setState(() => _searchQuery = value),
                      onClearSearch: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                      onOpenFilters: () => showTaskFiltersModal(context),
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  TasksSegmentedHeader(
                    isMyTasksSelected: _showMyTasks,
                    allTasksCount: _tasks.length,
                    myTasksCount: _myAssignedCount,
                    onSelectAllTasks: () =>
                        setState(() => _showMyTasks = false),
                    onSelectMyTasks: () => setState(() => _showMyTasks = true),
                    onCreateTask: () =>
                        Navigator.of(context).pushNamed(AppRoutes.createTask),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (_showMyTasks)
                    MyTasksContent(
                      onOpenEmptyState: () => Navigator.of(
                        context,
                      ).pushNamed(AppRoutes.myTasksEmpty),
                    )
                  else ...[
                    TaskStatusFilterRow(
                      activeStatus: _statusFilter,
                      countForStatus: _countByStatus,
                      onStatusSelected: (status) =>
                          setState(() => _statusFilter = status),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    TaskPriorityFilterRow(
                      activePriority: _priorityFilter,
                      countForPriority: _countByPriority,
                      onPrioritySelected: (priority) =>
                          setState(() => _priorityFilter = priority),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    if (tasks.isEmpty)
                      NoMatchingTasksCard(onResetFilters: _resetFilters)
                    else
                      ...tasks.map(
                        (task) => Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.md),
                          child: AllTaskListCard(
                            task: task,
                            onTap: () => Navigator.of(context).pushNamed(
                              AppRoutes.taskDetails,
                              arguments: task.id,
                            ),
                            onMoreTap: () => showTaskCardQuickActionsSheet(
                              context,
                              task,
                              onStatusChanged: (nextStatus) =>
                                  _updateTaskStatus(task.id, nextStatus),
                              onToggleComplete: () => _toggleComplete(task.id),
                            ),
                            onAssignTap: () => Navigator.of(context).pushNamed(
                              AppRoutes.assignTask,
                              arguments: task.id,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.tertiary,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Syncing with cluster us-east-04',
                              style: AppTextStyles.dataMono(
                                fontSize: 11,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '${_tasks.length} Tasks tracked',
                          style: AppTextStyles.dataMono(
                            fontSize: 11,
                            color: AppColors.outline,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
