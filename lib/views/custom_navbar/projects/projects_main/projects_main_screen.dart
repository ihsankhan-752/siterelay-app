import 'package:flutter/material.dart';
import 'package:siterelay/views/custom_navbar/projects/projects_main/widgets/open_project_action_card_widget.dart';
import 'package:siterelay/widgets/text_fields/project_search_text_field.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_routes.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/project_model.dart';
import '../../../../../utils/lists/app_lists.dart';
import 'widgets/filter_and_option_sheet_widget.dart';
import 'widgets/empty_projects_match_card_project_main_screen.dart';
import 'widgets/project_list_card.dart';
import 'widgets/project_status_filter_row.dart';
import 'widgets/projects_list_header_main_screen.dart';

class ProjectMainScreen extends StatefulWidget {
  final bool showBackButton;

  const ProjectMainScreen({super.key, this.showBackButton = false});

  @override
  State<ProjectMainScreen> createState() => _ProjectMainScreenState();
}

class _ProjectMainScreenState extends State<ProjectMainScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final List<ProjectModel> _projects = List<ProjectModel>.from(
    AppLists.projects,
  );

  String _searchQuery = '';
  ProjectStatusFilter _statusFilter = ProjectStatusFilter.all;

  List<ProjectModel> get _filteredProjects {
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

      final matchesQuery =
          query.isEmpty ||
          project.name.toLowerCase().contains(query) ||
          project.description.toLowerCase().contains(query) ||
          project.leadName.toLowerCase().contains(query) ||
          project.code.toLowerCase().contains(query);

      return matchesFilter && matchesQuery;
    }).toList();
  }

  int _countByStatus(ProjectStatusFilter filter) {
    final visible = _projects.where(
      (p) => p.status != ProjectLifecycleStatus.archived,
    );
    return switch (filter) {
      ProjectStatusFilter.all => visible.length,
      ProjectStatusFilter.planning =>
        visible
            .where((p) => p.status == ProjectLifecycleStatus.planning)
            .length,
      ProjectStatusFilter.active =>
        visible.where((p) => p.status == ProjectLifecycleStatus.active).length,
      ProjectStatusFilter.completed =>
        visible
            .where((p) => p.status == ProjectLifecycleStatus.completed)
            .length,
      ProjectStatusFilter.onHold =>
        visible.where((p) => p.status == ProjectLifecycleStatus.onHold).length,
    };
  }

  void _resetFilters() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _statusFilter = ProjectStatusFilter.all;
    });
  }

  void _archiveProject(String projectId) {
    final index = _projects.indexWhere((p) => p.id == projectId);
    if (index == -1) return;
    setState(() {
      _projects[index] = _projects[index].copyWith(
        status: ProjectLifecycleStatus.archived,
      );
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final projects = _filteredProjects;
    final totalCount = _countByStatus(ProjectStatusFilter.all);

    return Scaffold(
      backgroundColor: AppColors.surface,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AppRoutes.createProject);
        },
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        bottom: widget.showBackButton,
        child: Column(
          children: [
            ProjectsListHeaderMainScreen(
              companyName: 'Acme Corp',
              showBackButton: widget.showBackButton,
              onSearchIconTap: () => _searchFocusNode.requestFocus(),
              onFilterTap: () => openFilterAndOptionsSheet(
                context,
                _searchController,
                onResetFilters: _resetFilters,
              ),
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
                  const SizedBox(height: AppSpacing.md),
                  ProjectSearchTextField(
                    searchController: _searchController,
                    searchFocusNode: _searchFocusNode,
                    searchQuery: _searchQuery,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    onClear: () => setState(() => _searchQuery = ''),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ProjectStatusFilterRow(
                    activeFilter: _statusFilter,
                    countForFilter: _countByStatus,
                    onFilterChanged: (filter) =>
                        setState(() => _statusFilter = filter),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (projects.isEmpty)
                    EmptyProjectsMatchCardProjectMainScreen(
                      hasTotalProjects: totalCount > 0,
                      onResetFilters: _resetFilters,
                      onOpenEmptyShowcase: () {
                        Navigator.of(context).pushNamed(AppRoutes.projectEmpty);
                      },
                    )
                  else
                    ...projects.map(
                      (project) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: ProjectListCard(
                          project: project,
                          onTap: () {
                            Navigator.of(context).pushNamed(
                              AppRoutes.projectOverview,
                              arguments: project.id,
                            );
                          },
                          onMoreTap: () => openProjectCardActionsWidget(
                            context,
                            project,
                            onArchiveProject: () => _archiveProject(project.id),
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.md),
                  Column(
                    children: [
                      Container(
                        width: 32,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusFull,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'SITERELAY ENGINE • ALL REPOS CONNECTED',
                        style: AppTextStyles.labelSm(
                          color: AppColors.outlineVariant,
                        ),
                      ),
                    ],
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
