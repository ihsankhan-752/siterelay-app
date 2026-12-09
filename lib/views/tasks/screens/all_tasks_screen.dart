import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../controllers/project_controller.dart';
import '../../../controllers/task_controller.dart';
import '../../../models/task_model.dart';
import '../widgets/my_tasks_content.dart';
import '../widgets/task_filter_bars.dart';
import '../widgets/task_filters_sheet.dart';
import '../widgets/task_list_card.dart';
import '../widgets/task_status_and_priority_badges.dart';
import '../widgets/update_task_status_sheet.dart';

/// Workspace All Tasks feed + embedded My Tasks switcher (`siterelay_all_tasks`).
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
  late final TextEditingController _searchController;
  final FocusNode _searchFocusNode = FocusNode();
  late bool _showMyTasks;

  @override
  void initState() {
    super.initState();
    _showMyTasks = widget.initialShowMyTasks;
    _searchController = TextEditingController(
      text: context.read<TaskController>().searchQuery,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _openOptionsSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => _TasksOptionsSheet(
        onOpenAdvancedFilters: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(AppRoutes.taskFilters);
        },
        onOpenProgressReports: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(AppRoutes.progressReports);
        },
        onOpenMyTasksRoute: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(AppRoutes.myTasks);
        },
        onPreviewMyTasksEmpty: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(AppRoutes.myTasksEmpty);
        },
        onPreviewProjectTasksEmpty: () {
          Navigator.of(sheetContext).pop();
          final activeProjectId =
              context.read<ProjectController>().selectedProject?.id;
          Navigator.of(context).pushNamed(
            AppRoutes.projectTasksEmpty,
            arguments: activeProjectId,
          );
        },
        onResetFilters: () {
          Navigator.of(sheetContext).pop();
          _searchController.clear();
          context.read<TaskController>().resetFilters();
        },
      ),
    );
  }

  void _openFiltersModal(BuildContext context) {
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

  void _openStatusModal(BuildContext context, TaskModel task) {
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
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.screenMargin,
            AppSpacing.lg,
            AppSpacing.screenMargin,
            AppSpacing.lg + MediaQuery.of(sheetContext).viewInsets.bottom,
          ),
          child: UpdateTaskStatusSheet(
            task: task,
            onSaved: () {
              Navigator.of(sheetContext).pop();
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(content: Text('${task.code} status updated')),
                );
            },
          ),
        ),
      ),
    );
  }

  void _openTaskActions(
    BuildContext context,
    TaskController controller,
    TaskModel task,
  ) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => _TaskCardQuickActionsSheet(
        task: task,
        onViewDetails: () {
          Navigator.of(sheetContext).pop();
          controller.selectTask(task.id);
          Navigator.of(context).pushNamed(
            AppRoutes.taskDetails,
            arguments: task.id,
          );
        },
        onEditTask: () {
          Navigator.of(sheetContext).pop();
          controller.selectTask(task.id);
          Navigator.of(context).pushNamed(
            AppRoutes.editTask,
            arguments: task.id,
          );
        },
        onAssignTask: () {
          Navigator.of(sheetContext).pop();
          controller.selectTask(task.id);
          Navigator.of(context).pushNamed(
            AppRoutes.assignTask,
            arguments: task.id,
          );
        },
        onUpdateStatus: () {
          Navigator.of(sheetContext).pop();
          _openStatusModal(context, task);
        },
        onToggleComplete: () {
          Navigator.of(sheetContext).pop();
          controller.toggleComplete(task.id);
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  task.isCompleted
                      ? '${task.code} reopened'
                      : '${task.code} marked completed',
                ),
              ),
            );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<TaskController>();
    final companyShortName = context.select<CompanyController, String>(
      (c) => c.activeCompany.shortName,
    );
    final tasks = controller.filteredAllTasks;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: widget.showBackButton,
        child: Column(
          children: [
            _TasksTopHeader(
              companyName: companyShortName,
              title: _showMyTasks ? 'My Tasks' : 'Tasks',
              showBackButton: widget.showBackButton,
              onSearchTap: () {
                if (_showMyTasks) {
                  setState(() => _showMyTasks = false);
                }
                _searchFocusNode.requestFocus();
              },
              onFilterTap: () => _openOptionsSheet(context),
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
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            focusNode: _searchFocusNode,
                            onChanged: controller.setSearchQuery,
                            style: AppTextStyles.bodyMd(),
                            decoration: InputDecoration(
                              hintText: 'Search tasks by title, code, or tag...',
                              hintStyle: AppTextStyles.bodyMd(
                                color: AppColors.outline,
                              ),
                              filled: true,
                              fillColor: AppColors.surfaceContainerLow,
                              prefixIcon: const Icon(
                                Icons.search,
                                size: 20,
                                color: AppColors.onSurfaceVariant,
                              ),
                              suffixIcon: controller.searchQuery.isNotEmpty
                                  ? IconButton(
                                      onPressed: () {
                                        _searchController.clear();
                                        controller.setSearchQuery('');
                                      },
                                      icon: const Icon(
                                        Icons.close,
                                        size: 18,
                                        color: AppColors.outline,
                                      ),
                                    )
                                  : null,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md,
                                vertical: 12,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusXl,
                                ),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        SizedBox(
                          width: 48,
                          height: 48,
                          child: Material(
                            color: AppColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusXl,
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusXl,
                              ),
                              onTap: () => _openFiltersModal(context),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  const Icon(
                                    Icons.tune,
                                    size: 22,
                                    color: AppColors.onSurface,
                                  ),
                                  if (controller.activeFilterCount > 0)
                                    Positioned(
                                      top: 8,
                                      right: 8,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4,
                                          vertical: 1,
                                        ),
                                        decoration: const BoxDecoration(
                                          color: AppColors.primaryContainer,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Text(
                                          '${controller.activeFilterCount}',
                                          style: AppTextStyles.dataMono(
                                            fontSize: 9,
                                            color: AppColors.onPrimaryContainer,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  TasksSegmentedHeader(
                    isMyTasksSelected: _showMyTasks,
                    allTasksCount: controller.tasks.length,
                    myTasksCount: controller.myAssignedCount,
                    onSelectAllTasks: () => setState(() => _showMyTasks = false),
                    onSelectMyTasks: () => setState(() => _showMyTasks = true),
                    onCreateTask: () =>
                        Navigator.of(context).pushNamed(AppRoutes.createTask),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (_showMyTasks)
                    MyTasksContent(
                      onOpenEmptyState: () {
                        Navigator.of(context).pushNamed(AppRoutes.myTasksEmpty);
                      },
                    )
                  else ...[
                    TaskStatusFilterRow(
                      activeStatus: controller.statusFilter,
                      countForStatus: controller.countByStatus,
                      onStatusSelected: controller.setStatusFilter,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    TaskPriorityFilterRow(
                      activePriority: controller.priorityFilter,
                      countForPriority: controller.countByPriority,
                      onPrioritySelected: controller.setPriorityFilter,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    if (tasks.isEmpty)
                      _NoMatchingTasksCard(
                        onResetFilters: () {
                          _searchController.clear();
                          controller.resetFilters();
                        },
                      )
                    else
                      ...tasks.map(
                        (task) => Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.md),
                          child: AllTaskListCard(
                            task: task,
                            onTap: () {
                              controller.selectTask(task.id);
                              Navigator.of(context).pushNamed(
                                AppRoutes.taskDetails,
                                arguments: task.id,
                              );
                            },
                            onMoreTap: () =>
                                _openTaskActions(context, controller, task),
                            onAssignTap: () {
                              controller.selectTask(task.id);
                              Navigator.of(context).pushNamed(
                                AppRoutes.assignTask,
                                arguments: task.id,
                              );
                            },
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
                          '${controller.tasks.length} Tasks tracked',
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

class _TasksTopHeader extends StatelessWidget {
  final String companyName;
  final String title;
  final bool showBackButton;
  final VoidCallback onSearchTap;
  final VoidCallback onFilterTap;

  const _TasksTopHeader({
    required this.companyName,
    required this.title,
    required this.showBackButton,
    required this.onSearchTap,
    required this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.92),
        border: Border(
          bottom: BorderSide(color: AppColors.white.withValues(alpha: 0.04)),
        ),
      ),
      child: Row(
        children: [
          if (showBackButton)
            IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 20,
                color: AppColors.onSurface,
              ),
            )
          else
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: const Icon(
                Icons.apartment,
                size: 19,
                color: AppColors.primary,
              ),
            ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  companyName.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelSm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                Text(title, style: AppTextStyles.headlineSm()),
              ],
            ),
          ),
          IconButton(
            onPressed: onSearchTap,
            icon: const Icon(
              Icons.search,
              size: 22,
              color: AppColors.onSurfaceVariant,
            ),
          ),
          IconButton(
            onPressed: onFilterTap,
            icon: const Icon(
              Icons.tune,
              size: 22,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _NoMatchingTasksCard extends StatelessWidget {
  final VoidCallback onResetFilters;

  const _NoMatchingTasksCard({required this.onResetFilters});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xxl,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.assignment_late_outlined,
            size: 36,
            color: AppColors.outline,
          ),
          const SizedBox(height: AppSpacing.md),
          Text('No matching tasks', style: AppTextStyles.headlineSm()),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'No tasks match your search text or selected status/priority filters.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.md),
          TextButton(
            onPressed: onResetFilters,
            child: Text(
              'Reset Filters',
              style: AppTextStyles.labelLg(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _TasksOptionsSheet extends StatelessWidget {
  final VoidCallback onOpenAdvancedFilters;
  final VoidCallback onOpenProgressReports;
  final VoidCallback onOpenMyTasksRoute;
  final VoidCallback onPreviewMyTasksEmpty;
  final VoidCallback onPreviewProjectTasksEmpty;
  final VoidCallback onResetFilters;

  const _TasksOptionsSheet({
    required this.onOpenAdvancedFilters,
    required this.onOpenProgressReports,
    required this.onOpenMyTasksRoute,
    required this.onPreviewMyTasksEmpty,
    required this.onPreviewProjectTasksEmpty,
    required this.onResetFilters,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.tune,
                color: AppColors.primary,
              ),
              title: Text(
                'Open Task Filters Modal',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onOpenAdvancedFilters,
            ),
            ListTile(
              leading: const Icon(
                Icons.assessment_outlined,
                color: AppColors.tertiary,
              ),
              title: Text(
                'Open Progress Reports',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onOpenProgressReports,
            ),
            ListTile(
              leading: const Icon(
                Icons.person_outline,
                color: AppColors.primary,
              ),
              title: Text('Open My Tasks Screen', style: AppTextStyles.labelLg()),
              onTap: onOpenMyTasksRoute,
            ),
            ListTile(
              leading: const Icon(
                Icons.verified_user_outlined,
                color: AppColors.tertiary,
              ),
              title: Text(
                'Preview My Tasks Empty State',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewMyTasksEmpty,
            ),
            ListTile(
              leading: const Icon(
                Icons.playlist_remove_outlined,
                color: AppColors.secondary,
              ),
              title: Text(
                'Preview Project Tasks Empty State',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewProjectTasksEmpty,
            ),
            ListTile(
              leading: const Icon(
                Icons.filter_alt_off_outlined,
                color: AppColors.onSurfaceVariant,
              ),
              title: Text('Reset Filters', style: AppTextStyles.labelLg()),
              onTap: onResetFilters,
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskCardQuickActionsSheet extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onViewDetails;
  final VoidCallback onEditTask;
  final VoidCallback onAssignTask;
  final VoidCallback onUpdateStatus;
  final VoidCallback onToggleComplete;

  const _TaskCardQuickActionsSheet({
    required this.task,
    required this.onViewDetails,
    required this.onEditTask,
    required this.onAssignTask,
    required this.onUpdateStatus,
    required this.onToggleComplete,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.open_in_new,
                color: AppColors.primary,
              ),
              title: Text('Open Task Details', style: AppTextStyles.labelLg()),
              subtitle: Text(
                '${task.code} • ${task.projectName}',
                style: AppTextStyles.dataMono(
                  fontSize: 11,
                  color: AppColors.outline,
                ),
              ),
              onTap: onViewDetails,
            ),
            ListTile(
              leading: const Icon(
                Icons.edit_outlined,
                color: AppColors.primary,
              ),
              title: Text('Edit Task', style: AppTextStyles.labelLg()),
              onTap: onEditTask,
            ),
            ListTile(
              leading: const Icon(
                Icons.person_add_outlined,
                color: AppColors.secondary,
              ),
              title: Text('Assign Task', style: AppTextStyles.labelLg()),
              onTap: onAssignTask,
            ),
            ListTile(
              leading: const Icon(
                Icons.sync,
                color: AppColors.tertiary,
              ),
              title: Text('Update Status', style: AppTextStyles.labelLg()),
              onTap: onUpdateStatus,
            ),
            ListTile(
              leading: Icon(
                task.isCompleted
                    ? Icons.replay_outlined
                    : Icons.check_circle_outline,
                color: AppColors.tertiary,
              ),
              title: Text(
                task.isCompleted ? 'Reopen Task' : 'Mark Completed',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onToggleComplete,
            ),
          ],
        ),
      ),
    );
  }
}
