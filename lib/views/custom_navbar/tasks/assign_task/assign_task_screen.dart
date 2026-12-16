import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/project_model.dart';
import '../../../../models/task_model.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../widgets/buttons/secondary_button.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../widgets/task_form_widgets.dart';
import 'widgets/assign_task_widgets.dart';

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

  TaskModel? _resolveTask() {
    if (AppLists.tasks.isEmpty) return null;
    if (widget.taskId == null) return AppLists.tasks.first;
    for (final task in AppLists.tasks) {
      if (task.id == widget.taskId) return task;
    }
    return AppLists.tasks.first;
  }

  ProjectModel? _resolveProject(String projectId) {
    if (AppLists.projects.isEmpty) return null;
    for (final project in AppLists.projects) {
      if (project.id == projectId) return project;
    }
    return AppLists.projects.first;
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

  void _toggleUnassign() {
    setState(() => _isUnassigning = !_isUnassigning);
  }

  void _onSearchChanged(String value) {
    setState(() => _searchQuery = value);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  void _selectMember(ProjectMemberPreviewModel member) {
    setState(() {
      _selectedMember = member;
      _isUnassigning = false;
    });
  }

  void _cancel() {
    Navigator.of(context).pop();
  }

  void _confirmDispatch(TaskModel task) {
    final targetMember = _isUnassigning ? null : _selectedMember;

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
    final task = _resolveTask();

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

    final project = _resolveProject(task.projectId);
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
            const AppTopBar(title: 'Assign Task', showBackButton: true),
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
                      onToggleUnassign: _toggleUnassign,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TextField(
                      controller: _searchController,
                      onChanged: _onSearchChanged,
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
                                onPressed: _clearSearch,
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
                        final isSelected =
                            !_isUnassigning && _selectedMember?.id == member.id;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                          child: ProjectMemberDispatchTile(
                            member: member,
                            isSelected: isSelected,
                            isCurrentlyAssigned: isCurrentlyAssigned,
                            onTap: () => _selectMember(member),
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
                    onPressed: canConfirm ? () => _confirmDispatch(task) : null,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  SecondaryButton(
                    title: 'Cancel',
                    backgroundColor: AppColors.surfaceContainerHigh,
                    foregroundColor: AppColors.onSurfaceVariant,
                    onPressed: _cancel,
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
