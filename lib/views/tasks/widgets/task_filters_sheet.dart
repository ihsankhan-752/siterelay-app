import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/project_controller.dart';
import '../../../controllers/task_controller.dart';
import '../../../models/task_model.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';

/// Interactive task filters content (`siterelay_task_filters`), usable both
/// inside `showModalBottomSheet` and `TaskFiltersModalScreen`.
class TaskFiltersSheet extends StatefulWidget {
  final VoidCallback onApplied;

  const TaskFiltersSheet({super.key, required this.onApplied});

  @override
  State<TaskFiltersSheet> createState() => _TaskFiltersSheetState();
}

class _TaskFiltersSheetState extends State<TaskFiltersSheet> {
  late Set<TaskStatus> _statuses;
  late Set<TaskPriority> _priorities;
  String? _projectId;
  String? _assigneeFilter;
  late String _dueDateFilter;

  @override
  void initState() {
    super.initState();
    final ctrl = context.read<TaskController>();
    _statuses = Set<TaskStatus>.from(ctrl.statusFilters);
    _priorities = Set<TaskPriority>.from(ctrl.priorityFilters);
    _projectId = ctrl.projectFilterId;
    _assigneeFilter = ctrl.assigneeFilter;
    _dueDateFilter = ctrl.dueDateFilter;
  }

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

  void _pickProject(BuildContext context, ProjectController projectCtrl) {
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
              ...projectCtrl.projects.map(
                (p) => ListTile(
                  leading: const Icon(
                    Icons.folder_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(p.name, style: AppTextStyles.labelLg()),
                  onTap: () {
                    setState(() => _projectId = p.id);
                    Navigator.of(sheetContext).pop();
                  },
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
    final taskController = context.watch<TaskController>();
    final projectController = context.watch<ProjectController>();
    final selectedProject =
        _projectId != null ? projectController.getById(_projectId!) : null;

    final matchCount = taskController.countMatchesForPreset(
      statuses: _statuses,
      priorities: _priorities,
      projectId: _projectId,
      assigneeFilter: _assigneeFilter,
      dueDateFilter: _dueDateFilter,
    );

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

    const dueOptions = ['Anytime', 'Today', 'This Week', 'Overdue'];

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
        _FilterSectionCard(
          icon: Icons.donut_large,
          iconColor: AppColors.primary,
          title: 'Filter by Status',
          badgeText:
              _statuses.isEmpty ? 'All' : '${_statuses.length} Selected',
          child: Wrap(
            spacing: AppSpacing.xs + 2,
            runSpacing: AppSpacing.xs + 2,
            children: [
              _FilterChipPill(
                label: 'All',
                isSelected: _statuses.isEmpty,
                onTap: () => setState(() => _statuses.clear()),
              ),
              ...statusOptions.map((entry) {
                final selected = _statuses.contains(entry.$1);
                return _FilterChipPill(
                  label: entry.$2,
                  isSelected: selected,
                  showCheck: true,
                  onTap: () {
                    setState(() {
                      if (selected) {
                        _statuses.remove(entry.$1);
                      } else {
                        _statuses.add(entry.$1);
                      }
                    });
                  },
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _FilterSectionCard(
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
              _FilterChipPill(
                label: 'All Priorities',
                isSelected: _priorities.isEmpty,
                onTap: () => setState(() => _priorities.clear()),
              ),
              ...priorityOptions.map((entry) {
                final selected = _priorities.contains(entry.$1);
                return _FilterChipPill(
                  label: entry.$2,
                  dotColor: entry.$3,
                  isSelected: selected,
                  selectedColor: entry.$1 == TaskPriority.urgent
                      ? AppColors.errorContainer
                      : AppColors.surfaceContainerHighest,
                  selectedTextColor: entry.$1 == TaskPriority.urgent
                      ? AppColors.onErrorContainer
                      : AppColors.onSurface,
                  onTap: () {
                    setState(() {
                      if (selected) {
                        _priorities.remove(entry.$1);
                      } else {
                        _priorities.add(entry.$1);
                      }
                    });
                  },
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _FilterSectionCard(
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
                        onTap: () => setState(() => _projectId = null),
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
                onTap: () => _pickProject(context, projectController),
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
        _FilterSectionCard(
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
              _FilterChipPill(
                label: 'Anyone',
                isSelected: _assigneeFilter == null,
                onTap: () => setState(() => _assigneeFilter = null),
              ),
              _FilterChipPill(
                label: 'Assigned to Me',
                icon: Icons.person_outline,
                isSelected: _assigneeFilter == '__me__',
                onTap: () => setState(() => _assigneeFilter = '__me__'),
              ),
              _FilterChipPill(
                label: 'Unassigned',
                icon: Icons.person_off_outlined,
                isSelected: _assigneeFilter == '__unassigned__',
                onTap: () => setState(() => _assigneeFilter = '__unassigned__'),
              ),
              _FilterChipPill(
                label: 'David Kim',
                isSelected: _assigneeFilter == 'pm-3',
                onTap: () => setState(() => _assigneeFilter = 'pm-3'),
              ),
              _FilterChipPill(
                label: 'Sarah Chen',
                isSelected: _assigneeFilter == 'pm-2',
                onTap: () => setState(() => _assigneeFilter = 'pm-2'),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _FilterSectionCard(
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
                  children: dueOptions.map((option) {
                    final active = _dueDateFilter == option;
                    return Expanded(
                      child: Material(
                        color: active
                            ? AppColors.surfaceContainerHigh
                            : AppColors.transparent,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusLg,
                          ),
                          onTap: () => setState(() => _dueDateFilter = option),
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
          onPressed: () {
            taskController.applyAdvancedFilters(
              statuses: _statuses,
              priorities: _priorities,
              projectId: _projectId,
              assigneeFilter: _assigneeFilter,
              dueDateFilter: _dueDateFilter,
            );
            widget.onApplied();
          },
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

class _FilterSectionCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String badgeText;
  final Widget child;

  const _FilterSectionCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.badgeText,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, size: 18, color: iconColor),
                  const SizedBox(width: 6),
                  Text(title, style: AppTextStyles.labelLg()),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  badgeText,
                  style: AppTextStyles.labelSm(color: AppColors.primaryFixedDim),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ),
    );
  }
}

class _FilterChipPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool showCheck;
  final IconData? icon;
  final Color? dotColor;
  final Color? selectedColor;
  final Color? selectedTextColor;
  final VoidCallback onTap;

  const _FilterChipPill({
    required this.label,
    required this.isSelected,
    this.showCheck = false,
    this.icon,
    this.dotColor,
    this.selectedColor,
    this.selectedTextColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isSelected
        ? (selectedColor ?? AppColors.primaryContainer)
        : AppColors.surfaceContainerHigh;
    final fg = isSelected
        ? (selectedTextColor ?? AppColors.onPrimaryContainer)
        : AppColors.onSurfaceVariant;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isSelected && showCheck) ...[
                Icon(Icons.check, size: 14, color: fg),
                const SizedBox(width: 5),
              ] else if (icon != null) ...[
                Icon(icon, size: 14, color: fg),
                const SizedBox(width: 5),
              ] else if (dotColor != null) ...[
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: AppTextStyles.labelMd(color: fg).copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
