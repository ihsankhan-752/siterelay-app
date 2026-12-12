import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siterelay/widgets/text_fields/project_search_text_field.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../controllers/company_controller.dart';
import '../../../../controllers/project_controller.dart';
import '../../../../models/project_model.dart';
import '../widgets/empty_projects_match_card_project_main_screen.dart';
import '../widgets/filter_and_option_sheet_widget.dart';
import '../widgets/project_card_actions_sheet_widget.dart';
import '../widgets/project_list_card.dart';
import '../widgets/project_status_filter_row.dart';
import '../widgets/projects_list_header_main_screen.dart';

class ProjectMainScreen extends StatefulWidget {
  final bool showBackButton;

  const ProjectMainScreen({super.key, this.showBackButton = false});

  @override
  State<ProjectMainScreen> createState() => _ProjectMainScreenState();
}

class _ProjectMainScreenState extends State<ProjectMainScreen> {
  late final TextEditingController _searchController;
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: context.read<ProjectController>().searchQuery,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _openProjectCardActions(BuildContext context, ProjectModel project) {
    final controller = context.read<ProjectController>();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => ProjectCardActionsSheetWidget(
        project: project,
        onViewOverview: () {
          Navigator.of(sheetContext).pop();
          controller.selectProject(project.id);
          Navigator.of(
            context,
          ).pushNamed(AppRoutes.projectOverview, arguments: project.id);
        },
        onEditProject: () {
          Navigator.of(sheetContext).pop();
          controller.selectProject(project.id);
          Navigator.of(
            context,
          ).pushNamed(AppRoutes.editProject, arguments: project.id);
        },
        onArchiveProject: () {
          Navigator.of(sheetContext).pop();
          controller.archiveProject(project.id);
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text('${project.name} archived')));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final projectController = context.watch<ProjectController>();
    final companyName = context.select<CompanyController, String>(
      (c) => c.activeCompany.shortName,
    );
    final projects = projectController.filteredProjects;
    final totalCount = projectController.countByStatus(ProjectStatusFilter.all);

    return Scaffold(
      backgroundColor: AppColors.surface,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AppRoutes.createProject);
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        bottom: !widget.showBackButton ? false : true,
        child: Column(
          children: [
            ProjectsListHeaderMainScreen(
              companyName: companyName,
              showBackButton: widget.showBackButton,
              onSearchIconTap: () => _searchFocusNode.requestFocus(),
              onFilterTap: () =>
                  openFilterAndOptionsSheet(context, _searchController),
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
                    projectController: projectController,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ProjectStatusFilterRow(
                    activeFilter: projectController.statusFilter,
                    countForFilter: projectController.countByStatus,
                    onFilterChanged: projectController.setStatusFilter,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (projects.isEmpty)
                    EmptyProjectsMatchCardProjectMainScreen(
                      hasTotalProjects: totalCount > 0,
                      onResetFilters: () {
                        _searchController.clear();
                        projectController.setSearchQuery('');
                        projectController.setStatusFilter(
                          ProjectStatusFilter.all,
                        );
                      },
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
                            projectController.selectProject(project.id);
                            Navigator.of(context).pushNamed(
                              AppRoutes.projectOverview,
                              arguments: project.id,
                            );
                          },
                          onMoreTap: () =>
                              _openProjectCardActions(context, project),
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
