import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_routes.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/project_model.dart';
import '../../../../../utils/lists/app_lists.dart';
import '../../../../../widgets/navigation/app_top_bar.dart';
import 'widgets/project_member_card.dart';
import 'widgets/project_member_quick_sheet.dart';
import 'widgets/project_members_options_sheet.dart';

class ProjectMembersScreen extends StatefulWidget {
  final String? projectId;

  const ProjectMembersScreen({super.key, this.projectId});

  @override
  State<ProjectMembersScreen> createState() => _ProjectMembersScreenState();
}

class _ProjectMembersScreenState extends State<ProjectMembersScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  ProjectMemberRoleFilter _roleFilter = ProjectMemberRoleFilter.all;
  ProjectModel? _project;
  List<ProjectMemberPreviewModel> _members = [];

  ProjectModel? _resolveInitialProject() {
    if (AppLists.projects.isEmpty) return null;
    if (widget.projectId == null) return AppLists.projects.first;
    for (final project in AppLists.projects) {
      if (project.id == widget.projectId) return project;
    }
    return AppLists.projects.first;
  }

  @override
  void initState() {
    super.initState();
    _project = _resolveInitialProject();
    _members = List<ProjectMemberPreviewModel>.from(
      _project?.members ?? const [],
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int _countMembersByRole(ProjectMemberRoleFilter filter) {
    return switch (filter) {
      ProjectMemberRoleFilter.all => _members.length,
      ProjectMemberRoleFilter.managers =>
        _members.where((m) => m.role == ProjectMemberRole.admin).length,
      ProjectMemberRoleFilter.workers =>
        _members.where((m) => m.role == ProjectMemberRole.worker).length,
      ProjectMemberRoleFilter.clients =>
        _members.where((m) => m.role == ProjectMemberRole.client).length,
    };
  }

  List<ProjectMemberPreviewModel> get _filteredMembers {
    final q = _searchQuery.trim().toLowerCase();
    return _members.where((member) {
      final matchesRole = switch (_roleFilter) {
        ProjectMemberRoleFilter.all => true,
        ProjectMemberRoleFilter.managers =>
          member.role == ProjectMemberRole.admin,
        ProjectMemberRoleFilter.workers =>
          member.role == ProjectMemberRole.worker,
        ProjectMemberRoleFilter.clients =>
          member.role == ProjectMemberRole.client,
      };

      final matchesQuery =
          q.isEmpty ||
          member.fullName.toLowerCase().contains(q) ||
          member.email.toLowerCase().contains(q) ||
          member.subtitle.toLowerCase().contains(q);

      return matchesRole && matchesQuery;
    }).toList();
  }

  void _toggleMemberSuspension(String memberId) {
    final index = _members.indexWhere((m) => m.id == memberId);
    if (index == -1) return;
    setState(() {
      _members[index] = _members[index].copyWith(
        isSuspended: !_members[index].isSuspended,
      );
    });
  }

  void _openMoreSheet(BuildContext context, ProjectModel project) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => ProjectMembersOptionsSheet(
        onAddMember: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(
            context,
          ).pushNamed(AppRoutes.addProjectMember, arguments: project.id);
        },
        onPreviewRestricted: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(
            context,
          ).pushNamed(AppRoutes.projectAccessRestricted, arguments: project.id);
        },
        onResetFilters: () {
          Navigator.of(sheetContext).pop();
          _searchController.clear();
          setState(() {
            _searchQuery = '';
            _roleFilter = ProjectMemberRoleFilter.all;
          });
        },
      ),
    );
  }

  void _openMemberActions(
    BuildContext context,
    ProjectModel project,
    ProjectMemberPreviewModel member,
  ) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => ProjectMemberQuickSheet(
        member: member,
        onViewDetails: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(
            AppRoutes.projectMemberDetails,
            arguments: ProjectMemberRouteArgs(
              projectId: project.id,
              memberId: member.id,
            ),
          );
        },
        onToggleSuspend: () {
          Navigator.of(sheetContext).pop();
          final wasSuspended = member.isSuspended;
          _toggleMemberSuspension(member.id);
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  wasSuspended
                      ? '${member.fullName} project access restored'
                      : '${member.fullName} project access suspended',
                ),
              ),
            );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final project = _project;

    if (project == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Project Members', showBackButton: true),
              Expanded(
                child: Center(child: Text('No active project selected')),
              ),
            ],
          ),
        ),
      );
    }

    final managersCount = _countMembersByRole(ProjectMemberRoleFilter.managers);
    final workersCount = _countMembersByRole(ProjectMemberRoleFilter.workers);
    final clientsCount = _countMembersByRole(ProjectMemberRoleFilter.clients);
    final filteredMembers = _filteredMembers;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Project Members',
              showBackButton: true,
              onMoreTap: () => _openMoreSheet(context, project),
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
                  ProjectMemberStatsCard(
                    project: project,
                    managersCount: managersCount,
                    workersCount: workersCount,
                    clientsCount: clientsCount,
                    onAddMember: () {
                      Navigator.of(context).pushNamed(
                        AppRoutes.addProjectMember,
                        arguments: project.id,
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextField(
                    controller: _searchController,
                    onChanged: (val) => setState(() => _searchQuery = val),
                    style: AppTextStyles.bodyMd(),
                    decoration: InputDecoration(
                      hintText: 'Search project members...',
                      hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
                      filled: true,
                      fillColor: AppColors.surfaceContainerLow,
                      prefixIcon: const Icon(
                        Icons.search,
                        size: 20,
                        color: AppColors.outline,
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
                          : const Icon(
                              Icons.tune,
                              size: 18,
                              color: AppColors.outline,
                            ),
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
                  const SizedBox(height: AppSpacing.sm),
                  ProjectMemberRoleFilterRow(
                    activeFilter: _roleFilter,
                    countForFilter: _countMembersByRole,
                    onFilterChanged: (filter) {
                      setState(() => _roleFilter = filter);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (filteredMembers.isEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.xl,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.group_off_outlined,
                            size: 32,
                            color: AppColors.outline,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            'No matching project members',
                            style: AppTextStyles.headlineSm(),
                          ),
                          const SizedBox(height: 4),
                          TextButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                                _roleFilter = ProjectMemberRoleFilter.all;
                              });
                            },
                            child: Text(
                              'Reset Filters',
                              style: AppTextStyles.labelLg(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...filteredMembers.map(
                      (member) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: ProjectMemberListCard(
                          member: member,
                          onTap: () {
                            Navigator.of(context).pushNamed(
                              AppRoutes.projectMemberDetails,
                              arguments: ProjectMemberRouteArgs(
                                projectId: project.id,
                                memberId: member.id,
                              ),
                            );
                          },
                          onMoreTap: () =>
                              _openMemberActions(context, project, member),
                        ),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusLg,
                            ),
                          ),
                          child: const Icon(
                            Icons.verified_user_outlined,
                            size: 18,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Role Isolation Active',
                                style: AppTextStyles.labelMd(
                                  color: AppColors.onSurface,
                                ).copyWith(fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Project membership is isolated from company roles. Only active Acme Corp members can be assigned to this project.',
                                style: AppTextStyles.bodySm(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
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
