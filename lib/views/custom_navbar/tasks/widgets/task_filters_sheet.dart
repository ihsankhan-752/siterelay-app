import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/project_model.dart';
import '../../../../models/task_model.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/badges/telemetry_status_pill.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../widgets/buttons/secondary_button.dart';
import 'task_filter_chip_pill.dart';
import 'task_filter_section_card.dart';

void showTaskFiltersModal(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusXxl),
      ),
    ),
    builder: (sheetContext) => SafeArea(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.94,
        builder: (_, scrollController) => SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenMargin,
            AppSpacing.md,
            AppSpacing.screenMargin,
            AppSpacing.xxl,
          ),
          child: TaskFiltersSheet(
            onApplied: () => Navigator.of(sheetContext).pop(),
          ),
        ),
      ),
    ),
  );
}

class TaskFiltersSheet extends StatefulWidget {
  final VoidCallback onApplied;

  const TaskFiltersSheet({super.key, required this.onApplied});

  @override
  State<TaskFiltersSheet> createState() => _TaskFiltersSheetState();
}

class _TaskFiltersSheetState extends State<TaskFiltersSheet> {
  Set<TaskStatus> _statuses = {};
  Set<TaskPriority> _priorities = {};
  String? _projectId;
  String? _assigneeFilter;
  String _dueDateFilter = 'Anytime';

  void _resetAll() {
    setState(() {
      _statuses = {};
      _priorities = {};
      _projectId = null;
      _assigneeFilter = null;
      _dueDateFilter = 'Anytime';
    });
  }

  int get _draftFilterCount {
    var count = 0;
    if (_statuses.isNotEmpty) count++;
    if (_priorities.isNotEmpty) count++;
    if (_projectId != null) count++;
    if (_assigneeFilter != null) count++;
    if (_dueDateFilter != 'Anytime') count++;
    return count;
  }

  ProjectModel? _resolveProject(String id) {
    for (final project in AppLists.projects) {
      if (project.id == id) return project;
    }
    return null;
  }

  int _countMatches() {
    return AppLists.tasks.where((task) {
      final matchesStatus =
          _statuses.isEmpty || _statuses.contains(task.status);
      final matchesPriority =
          _priorities.isEmpty || _priorities.contains(task.priority);
      final matchesProject =
          _projectId == null || task.projectId == _projectId;
      final matchesAssignee = switch (_assigneeFilter) {
        null => true,
        '__me__' => task.isAssignedToCurrentUser,
        '__unassigned__' => task.isUnassigned,
        _ =>
          task.assigneeId == _assigneeFilter ||
          (task.assigneeName?.toLowerCase() == _assigneeFilter!.toLowerCase()),
      };
      final matchesDue = switch (_dueDateFilter) {
        'Today' => task.bucket == TaskScheduleBucket.today || task.isDueUrgent,
        'This Week' =>
          task.bucket == TaskScheduleBucket.today ||
          task.bucket == TaskScheduleBucket.upcoming,
        'Overdue' => task.isOverdue || task.bucket == TaskScheduleBucket.overdue,
        _ => true,
      };
      return matchesStatus &&
          matchesPriority &&
          matchesProject &&
          matchesAssignee &&
          matchesDue;
    }).length;
  }

  void _clearStatuses() {
    setState(() => _statuses.clear());
  }

  void _toggleStatus(TaskStatus status) {
    setState(() {
      if (_statuses.contains(status)) {
        _statuses.remove(status);
      } else {
        _statuses.add(status);
      }
    });
  }

  void _clearPriorities() {
    setState(() => _priorities.clear());
  }

  void _togglePriority(TaskPriority priority) {
    setState(() {
      if (_priorities.contains(priority)) {
        _priorities.remove(priority);
      } else {
        _priorities.add(priority);
      }
    });
  }

  void _clearProject() {
    setState(() => _projectId = null);
  }

  void _selectProject(BuildContext sheetContext, String projectId) {
    setState(() => _projectId = projectId);
    Navigator.of(sheetContext).pop();
  }

  void _setAssigneeFilter(String? assignee) {
    setState(() => _assigneeFilter = assignee);
  }

  void _setDueDateFilter(String option) {
    setState(() => _dueDateFilter = option);
  }

  void _pickProject() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Filter by Project', style: AppTextStyles.headlineSm()),
              const SizedBox(height: AppSpacing.md),
              ...AppLists.projects.map(
                (p) => ListTile(
                  leading: const Icon(
                    Icons.folder_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(p.name, style: AppTextStyles.labelLg()),
                  onTap: () => _selectProject(sheetContext, p.id),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedProject = _projectId != null
        ? _resolveProject(_projectId!)
        : null;
    final matchCount = _countMatches();

    const statusOptions = [
      (TaskStatus.todo, 'To Do'),
      (TaskStatus.inProgress, 'In Progress'),
      (TaskStatus.review, 'Review'),
      (TaskStatus.completed, 'Completed'),
    ];

    const priorityOptions = [
      (TaskPriority.urgent, 'Urgent', AppColors.error),
      (TaskPriority.high, 'High', AppColors.warning),
      (TaskPriority.medium, 'Medium', AppColors.primary),
      (TaskPriority.low, 'Low', AppColors.outline),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TelemetryStatusPill(
                      label: 'Active Preset',
                      dotColor: AppColors.tertiary,
                      textColor: AppColors.primary,
                      backgroundColor: AppColors.transparent,
                      useMonospace: false,
                      padding: EdgeInsets.zero,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Refine tasks across your organization projects.',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: _resetAll,
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.surfaceContainerHigh,
                  foregroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                ),
                child: Text(
                  'Reset All',
                  style: AppTextStyles.labelMd(color: AppColors.primary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        TaskFilterSectionCard(
          icon: Icons.donut_large,
          iconColor: AppColors.primary,
          title: 'Filter by Status',
          badgeText: _statuses.isEmpty ? 'All' : '${_statuses.length} Selected',
          child: Wrap(
            spacing: AppSpacing.xs + 2,
            runSpacing: AppSpacing.xs + 2,
            children: [
              TaskFilterChipPill(
                label: 'All',
                isSelected: _statuses.isEmpty,
                onTap: _clearStatuses,
              ),
              ...statusOptions.map((entry) {
                final selected = _statuses.contains(entry.$1);
                return TaskFilterChipPill(
                  label: entry.$2,
                  isSelected: selected,
                  showCheck: true,
                  onTap: () => _toggleStatus(entry.$1),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        TaskFilterSectionCard(
          icon: Icons.flag_outlined,
          iconColor: AppColors.tertiary,
          title: 'Filter by Priority',
          badgeText: _priorities.isEmpty
              ? 'All'
              : '${_priorities.length} Selected',
          child: Wrap(
            spacing: AppSpacing.xs + 2,
            runSpacing: AppSpacing.xs + 2,
            children: [
              TaskFilterChipPill(
                label: 'All Priorities',
                isSelected: _priorities.isEmpty,
                onTap: _clearPriorities,
              ),
              ...priorityOptions.map((entry) {
                final selected = _priorities.contains(entry.$1);
                return TaskFilterChipPill(
                  label: entry.$2,
                  dotColor: entry.$3,
                  isSelected: selected,
                  selectedColor: entry.$1 == TaskPriority.urgent
                      ? AppColors.errorContainer
                      : AppColors.surfaceContainerHighest,
                  selectedTextColor: entry.$1 == TaskPriority.urgent
                      ? AppColors.onErrorContainer
                      : AppColors.onSurface,
                  onTap: () => _togglePriority(entry.$1),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        TaskFilterSectionCard(
          icon: Icons.folder_open,
          iconColor: AppColors.primary,
          title: 'Filter by Project',
          badgeText: selectedProject != null ? '1 Active' : 'Any Project',
          child: Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              if (selectedProject != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.layers_outlined,
                        size: 16,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        selectedProject.name,
                        style: AppTextStyles.labelMd(
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(width: 6),
                      InkWell(
                        onTap: _clearProject,
                        child: const Icon(
                          Icons.close,
                          size: 14,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              InkWell(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                onTap: _pickProject,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.add, size: 16, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Text(
                        selectedProject == null
                            ? 'Add Project'
                            : 'Switch Project',
                        style: AppTextStyles.labelMd(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        TaskFilterSectionCard(
          icon: Icons.group_outlined,
          iconColor: AppColors.primary,
          title: 'Filter by Assignee',
          badgeText: switch (_assigneeFilter) {
            '__me__' => 'Me',
            '__unassigned__' => 'Pool',
            'pm-3' => 'David Kim',
            'pm-2' => 'Sarah Chen',
            _ => 'Anyone',
          },
          child: Wrap(
            spacing: AppSpacing.xs + 2,
            runSpacing: AppSpacing.xs + 2,
            children: [
              TaskFilterChipPill(
                label: 'Anyone',
                isSelected: _assigneeFilter == null,
                onTap: () => _setAssigneeFilter(null),
              ),
              TaskFilterChipPill(
                label: 'Assigned to Me',
                icon: Icons.person_outline,
                isSelected: _assigneeFilter == '__me__',
                onTap: () => _setAssigneeFilter('__me__'),
              ),
              TaskFilterChipPill(
                label: 'Unassigned',
                icon: Icons.person_off_outlined,
                isSelected: _assigneeFilter == '__unassigned__',
                onTap: () => _setAssigneeFilter('__unassigned__'),
              ),
              TaskFilterChipPill(
                label: 'David Kim',
                isSelected: _assigneeFilter == 'pm-3',
                onTap: () => _setAssigneeFilter('pm-3'),
              ),
              TaskFilterChipPill(
                label: 'Sarah Chen',
                isSelected: _assigneeFilter == 'pm-2',
                onTap: () => _setAssigneeFilter('pm-2'),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        TaskFilterSectionCard(
          icon: Icons.calendar_month,
          iconColor: AppColors.primary,
          title: 'Filter by Due Date',
          badgeText: _dueDateFilter,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Row(
                  children: AppLists.taskDueFilterOptions.map((option) {
                    final active = _dueDateFilter == option;
                    return Expanded(
                      child: Material(
                        color: active
                            ? AppColors.surfaceContainerHigh
                            : AppColors.transparent,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusLg,
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusLg,
                          ),
                          onTap: () => _setDueDateFilter(option),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Text(
                              option,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.labelSm(
                                color: option == 'Overdue'
                                    ? AppColors.errorSoft
                                    : active
                                    ? AppColors.primary
                                    : AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusLg,
                        ),
                      ),
                      child: const Icon(
                        Icons.date_range,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Custom Range',
                            style: AppTextStyles.labelSm(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            'Oct 20, 2024 → Nov 05, 2024',
                            style: AppTextStyles.dataMono(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.edit_calendar_outlined,
                      size: 16,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Row(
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
                    '$_draftFilterCount filters active',
                    style: AppTextStyles.labelMd(color: AppColors.primary),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.task_alt,
                      size: 14,
                      color: AppColors.tertiary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '$matchCount matches',
                      style: AppTextStyles.dataMono(
                        fontSize: 12,
                        color: AppColors.tertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        PrimaryButton(
          title: _draftFilterCount == 0
              ? 'Show All Tasks ($matchCount)'
              : 'Apply Filters ($matchCount)',
          trailingIcon: Icons.arrow_forward,
          height: AppSpacing.inputHeight,
          onPressed: widget.onApplied,
        ),
        const SizedBox(height: AppSpacing.sm),
        SecondaryButton(
          title: 'Reset Filters',
          backgroundColor: AppColors.surfaceContainer,
          foregroundColor: AppColors.onSurfaceVariant,
          leading: const Icon(Icons.restart_alt, size: 18),
          onPressed: _resetAll,
        ),
      ],
    );
  }
}
