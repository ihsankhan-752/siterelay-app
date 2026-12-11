import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/project_controller.dart';
import '../../../controllers/task_controller.dart';
import '../../../models/project_model.dart';
import '../../../models/task_model.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/assign_task_widgets.dart';
import '../widgets/task_form_widgets.dart';

/// Assign Task dispatch screen matching `siterelay_assign_task`.
class AssignTaskScreen extends StatefulWidget {
  final String? taskId;

  const AssignTaskScreen({super.key, this.taskId});

  @override
  State<AssignTaskScreen> createState() => _AssignTaskScreenState();
}

class _AssignTaskScreenState extends State<AssignTaskScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  ProjectMemberPreviewModel? _selectedMember;
  bool _isUnassigning = false;
  bool _initialized = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _initSelection(TaskModel task, List<ProjectMemberPreviewModel> members) {
    if (_initialized) return;
    _initialized = true;
    if (task.assigneeId != null) {
      for (final m in members) {
        if (m.id == task.assigneeId || m.fullName == task.assigneeName) {
          _selectedMember = m;
          return;
        }
      }
    }
    if (task.assigneeName != null) {
      for (final m in members) {
        if (m.fullName == task.assigneeName) {
          _selectedMember = m;
          return;
        }
      }
    }
  }

  void _confirmDispatch(BuildContext context, TaskModel task) {
    final controller = context.read<TaskController>();
    final targetMember = _isUnassigning ? null : _selectedMember;
    controller.assignTaskToMember(taskId: task.id, member: targetMember);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            targetMember == null
                ? '${task.code} moved to unassigned ready pool'
                : '${task.code} assigned to ${targetMember.fullName}',
          ),
        ),
      );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final taskController = context.watch<TaskController>();
    final projectController = context.watch<ProjectController>();

    final task = (widget.taskId != null
            ? taskController.getById(widget.taskId!)
            : null) ??
        taskController.selectedTask;

    if (task == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Assign Task', showBackButton: true),
              Expanded(child: Center(child: Text('Task record unavailable'))),
            ],
          ),
        ),
      );
    }

    final project = projectController.getById(task.projectId) ??
        projectController.selectedProject;
    final members = project?.members ?? const <ProjectMemberPreviewModel>[];

    _initSelection(task, members);

    final query = _searchQuery.trim().toLowerCase();
    final filteredMembers = members.where((member) {
      if (query.isEmpty) return true;
      return member.fullName.toLowerCase().contains(query) ||
          member.subtitle.toLowerCase().contains(query) ||
          member.projectRoleTitle.toLowerCase().contains(query);
    }).toList();

    final eligibleCount = members
        .where((m) => m.role != ProjectMemberRole.client && !m.isSuspended)
        .length;

    final primaryActionTitle = _isUnassigning
        ? 'Confirm Unassign'
        : _selectedMember != null
            ? 'Assign Task to ${_selectedMember!.fullName}'
            : 'Select a Project Member';

    final canConfirm = _isUnassigning || _selectedMember != null;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Assign Task',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AssignTaskContextBanner(task: task),
                    const SizedBox(height: AppSpacing.md),
                    CurrentAssigneeBanner(
                      selectedMember: _selectedMember,
                      isUnassigning: _isUnassigning,
                      hasOriginalAssignee: !task.isUnassigned,
                      onToggleUnassign: () {
                        setState(() => _isUnassigning = !_isUnassigning);
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TextField(
                      controller: _searchController,
                      onChanged: (value) =>
                          setState(() => _searchQuery = value),
                      style: AppTextStyles.bodyMd(),
                      decoration: InputDecoration(
                        hintText: 'Search project members by name or role...',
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
                        suffixIcon: _searchQuery.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _searchQuery = '');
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
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Active Project Members ($eligibleCount eligible)',
                          style: AppTextStyles.labelLg(),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusDefault,
                            ),
                          ),
                          child: Text(
                            'PROJECT_SCOPED',
                            style: AppTextStyles.dataMono(
                              fontSize: 10,
                              color: AppColors.secondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (filteredMembers.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusXl,
                          ),
                        ),
                        child: Text(
                          'No matching project members found for "$_searchQuery".',
                          style: AppTextStyles.bodySm(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      )
                    else
                      ...filteredMembers.map((member) {
                        final isCurrentlyAssigned =
                            task.assigneeName == member.fullName ||
                                task.assigneeId == member.id;
                        final isSelected = !_isUnassigning &&
                            _selectedMember?.id == member.id;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                          child: ProjectMemberDispatchTile(
                            member: member,
                            isSelected: isSelected,
                            isCurrentlyAssigned: isCurrentlyAssigned,
                            onTap: () {
                              setState(() {
                                _selectedMember = member;
                                _isUnassigning = false;
                              });
                            },
                          ),
                        );
                      }),
                    const SizedBox(height: AppSpacing.md),
                    const TaskGovernancePolicyCard(
                      icon: Icons.admin_panel_settings_outlined,
                      title: 'Project Role Isolation Active',
                      description:
                          'Guest clients and external workspace contacts are excluded from task dispatch. To change project roles, contact an Organization Owner.',
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.md,
                AppSpacing.screenMargin,
                AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.94),
                border: Border(
                  top: BorderSide(
                    color: AppColors.outlineVariant.withValues(alpha: 0.2),
                  ),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PrimaryButton(
                    title: primaryActionTitle,
                    leadingIcon: _isUnassigning
                        ? Icons.person_remove_outlined
                        : Icons.assignment_ind_outlined,
                    backgroundColor: _isUnassigning
                        ? AppColors.errorContainer
                        : AppColors.primaryContainer,
                    foregroundColor: _isUnassigning
                        ? AppColors.errorSoft
                        : AppColors.onPrimaryContainer,
                    onPressed:
                        canConfirm ? () => _confirmDispatch(context, task) : null,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  SecondaryButton(
                    title: 'Cancel',
                    backgroundColor: AppColors.surfaceContainerHigh,
                    foregroundColor: AppColors.onSurfaceVariant,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
