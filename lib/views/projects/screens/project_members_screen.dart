import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../controllers/project_controller.dart';
import '../../../models/project_model.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/project_member_card.dart';

/// Project team directory & role management (`siterelay_project_members`).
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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
      builder: (sheetContext) => _ProjectMembersOptionsSheet(
        onAddMember: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(
            AppRoutes.addProjectMember,
            arguments: project.id,
          );
        },
        onPreviewRestricted: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(
            AppRoutes.projectAccessRestricted,
            arguments: project.id,
          );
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
    ProjectController controller,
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
      builder: (sheetContext) => _ProjectMemberQuickSheet(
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
          controller.toggleProjectMemberSuspension(
            projectId: project.id,
            memberId: member.id,
          );
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  member.isSuspended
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
    final controller = context.watch<ProjectController>();
    final companyShortName = context.select<CompanyController, String>(
      (c) => c.activeCompany.shortName,
    );
    final project = (widget.projectId != null
            ? controller.getById(widget.projectId!)
            : null) ??
        controller.selectedProject;

    if (project == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(title: 'Project Members', showBackButton: true),
              Expanded(child: Center(child: Text('No active project selected'))),
            ],
          ),
        ),
      );
    }

    final managersCount = controller.countProjectMembersByRole(
      project.id,
      ProjectMemberRoleFilter.managers,
    );
    final workersCount = controller.countProjectMembersByRole(
      project.id,
      ProjectMemberRoleFilter.workers,
    );
    final clientsCount = controller.countProjectMembersByRole(
      project.id,
      ProjectMemberRoleFilter.clients,
    );
    final filteredMembers = controller.filterProjectMembers(
      project.id,
      _searchQuery,
      _roleFilter,
    );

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
                    countForFilter: (filter) =>
                        controller.countProjectMembersByRole(
                      project.id,
                      filter,
                    ),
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
                          onMoreTap: () => _openMemberActions(
                            context,
                            controller,
                            project,
                            member,
                          ),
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
                                'Project membership is isolated from company roles. Only active $companyShortName members can be assigned to this project.',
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

class _ProjectMembersOptionsSheet extends StatelessWidget {
  final VoidCallback onAddMember;
  final VoidCallback onPreviewRestricted;
  final VoidCallback onResetFilters;

  const _ProjectMembersOptionsSheet({
    required this.onAddMember,
    required this.onPreviewRestricted,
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
                Icons.person_add_outlined,
                color: AppColors.primary,
              ),
              title: Text('Add Project Member', style: AppTextStyles.labelLg()),
              onTap: onAddMember,
            ),
            ListTile(
              leading: const Icon(
                Icons.lock_outline,
                color: AppColors.errorSoft,
              ),
              title: Text(
                'Preview Access Restricted State',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewRestricted,
            ),
            ListTile(
              leading: const Icon(
                Icons.filter_alt_off_outlined,
                color: AppColors.secondary,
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

class _ProjectMemberQuickSheet extends StatelessWidget {
  final ProjectMemberPreviewModel member;
  final VoidCallback onViewDetails;
  final VoidCallback onToggleSuspend;

  const _ProjectMemberQuickSheet({
    required this.member,
    required this.onViewDetails,
    required this.onToggleSuspend,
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
                Icons.badge_outlined,
                color: AppColors.primary,
              ),
              title: Text(
                'View Project Member Details',
                style: AppTextStyles.labelLg(),
              ),
              subtitle: Text(
                member.email,
                style: AppTextStyles.bodySm(color: AppColors.outline),
              ),
              onTap: onViewDetails,
            ),
            ListTile(
              leading: Icon(
                member.isSuspended
                    ? Icons.play_circle_outline
                    : Icons.pause_circle_outline,
                color: member.isSuspended
                    ? AppColors.tertiary
                    : AppColors.warning,
              ),
              title: Text(
                member.isSuspended
                    ? 'Restore Project Access'
                    : 'Suspend Project Access',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onToggleSuspend,
            ),
          ],
        ),
      ),
    );
  }
}
