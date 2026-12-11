import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../controllers/company_controller.dart';
import '../../../../controllers/project_controller.dart';
import '../../../../models/project_model.dart';
import '../../../../widgets/badges/telemetry_status_pill.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../widgets/project_list_card.dart';
import '../widgets/project_status_filter_row.dart';

class ProjectsListScreen extends StatefulWidget {
  final bool showBackButton;

  const ProjectsListScreen({super.key, this.showBackButton = false});

  @override
  State<ProjectsListScreen> createState() => _ProjectsListScreenState();
}

class _ProjectsListScreenState extends State<ProjectsListScreen> {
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

  void _openFilterAndOptionsSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => _ProjectsOptionsSheet(
        onCreateProject: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(AppRoutes.createProject);
        },
        onOpenProgressReports: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(AppRoutes.progressReports);
        },
        onPreviewEmptyState: () {
          Navigator.of(sheetContext).pop();
          Navigator.of(context).pushNamed(AppRoutes.projectEmpty);
        },
        onResetFilters: () {
          Navigator.of(sheetContext).pop();
          _searchController.clear();
          final controller = context.read<ProjectController>();
          controller.setSearchQuery('');
          controller.setStatusFilter(ProjectStatusFilter.all);
        },
      ),
    );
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
      builder: (sheetContext) => _ProjectCardActionsSheet(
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
      body: SafeArea(
        bottom: !widget.showBackButton ? false : true,
        child: Column(
          children: [
            _ProjectsListHeader(
              companyName: companyName,
              showBackButton: widget.showBackButton,
              onSearchIconTap: () => _searchFocusNode.requestFocus(),
              onFilterTap: () => _openFilterAndOptionsSheet(context),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const TelemetryStatusPill(
                            label: 'LIVE HUB',
                            dotColor: AppColors.tertiary,
                            textColor: AppColors.tertiary,
                            backgroundColor: AppColors.surfaceContainerHigh,
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Row(
                            children: [
                              const Icon(
                                Icons.dns_outlined,
                                size: 14,
                                color: AppColors.outline,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Prod-US-East',
                                style: AppTextStyles.bodySm(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      InkWell(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                        onTap: () {
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              const SnackBar(
                                content: Text('Telemetry repositories synced'),
                              ),
                            );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainer,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Row(
                            children: [
                              Text(
                                'SYNC: 12S AGO',
                                style: AppTextStyles.labelSm(
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.autorenew,
                                size: 14,
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text('Projects', style: AppTextStyles.headlineLg()),
                          const SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              '$totalCount Total',
                              style: AppTextStyles.labelSm(
                                color: AppColors.primaryFixedDim,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusLg,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.bolt,
                              size: 16,
                              color: AppColors.tertiary,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              '99.98%',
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
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    title: 'Create New Project',
                    leadingIcon: Icons.add_circle_outline,
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.onPrimaryContainer,
                    height: AppSpacing.inputHeight,
                    onPressed: () {
                      Navigator.of(context).pushNamed(AppRoutes.createProject);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _searchController,
                    focusNode: _searchFocusNode,
                    onChanged: projectController.setSearchQuery,
                    style: AppTextStyles.bodyMd(),
                    decoration: InputDecoration(
                      hintText: 'Search projects by name, tag or manager...',
                      hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
                      filled: true,
                      fillColor: AppColors.surfaceContainer,
                      prefixIcon: const Icon(
                        Icons.search,
                        size: 20,
                        color: AppColors.outline,
                      ),
                      suffixIcon: projectController.searchQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                projectController.setSearchQuery('');
                              },
                              icon: const Icon(
                                Icons.close,
                                size: 18,
                                color: AppColors.outline,
                              ),
                            )
                          : const Icon(
                              Icons.keyboard_outlined,
                              size: 18,
                              color: AppColors.outlineVariant,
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
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                        borderSide: BorderSide(
                          color: AppColors.primary.withValues(alpha: 0.4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ProjectStatusFilterRow(
                    activeFilter: projectController.statusFilter,
                    countForFilter: projectController.countByStatus,
                    onFilterChanged: projectController.setStatusFilter,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (projects.isEmpty)
                    _EmptyProjectsMatchCard(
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

class _ProjectsListHeader extends StatelessWidget {
  final String companyName;
  final bool showBackButton;
  final VoidCallback onSearchIconTap;
  final VoidCallback onFilterTap;

  const _ProjectsListHeader({
    required this.companyName,
    required this.showBackButton,
    required this.onSearchIconTap,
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
                Text('Projects', style: AppTextStyles.headlineSm()),
              ],
            ),
          ),
          IconButton(
            onPressed: onSearchIconTap,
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

class _EmptyProjectsMatchCard extends StatelessWidget {
  final bool hasTotalProjects;
  final VoidCallback onResetFilters;
  final VoidCallback onOpenEmptyShowcase;

  const _EmptyProjectsMatchCard({
    required this.hasTotalProjects,
    required this.onResetFilters,
    required this.onOpenEmptyShowcase,
  });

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
            Icons.folder_off_outlined,
            size: 36,
            color: AppColors.outline,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            hasTotalProjects ? 'No Matching Projects' : 'No Active Projects',
            style: AppTextStyles.headlineSm(),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            hasTotalProjects
                ? 'Adjust your search query or lifecycle status filter.'
                : 'Preview the empty workspace setup or create a new project.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.md),
          TextButton(
            onPressed: hasTotalProjects ? onResetFilters : onOpenEmptyShowcase,
            child: Text(
              hasTotalProjects ? 'Reset Filters' : 'Open Empty State Guide',
              style: AppTextStyles.labelLg(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectsOptionsSheet extends StatelessWidget {
  final VoidCallback onCreateProject;
  final VoidCallback onOpenProgressReports;
  final VoidCallback onPreviewEmptyState;
  final VoidCallback onResetFilters;

  const _ProjectsOptionsSheet({
    required this.onCreateProject,
    required this.onOpenProgressReports,
    required this.onPreviewEmptyState,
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
                Icons.add_circle_outline,
                color: AppColors.primary,
              ),
              title: Text('Create New Project', style: AppTextStyles.labelLg()),
              onTap: onCreateProject,
            ),
            ListTile(
              leading: const Icon(
                Icons.assessment_outlined,
                color: AppColors.tertiary,
              ),
              title: Text(
                'View Progress Reports',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onOpenProgressReports,
            ),
            ListTile(
              leading: const Icon(
                Icons.layers_clear_outlined,
                color: AppColors.tertiary,
              ),
              title: Text(
                'Preview Project Empty State',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewEmptyState,
            ),
            ListTile(
              leading: const Icon(
                Icons.filter_alt_off_outlined,
                color: AppColors.secondary,
              ),
              title: Text(
                'Reset Search & Filters',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onResetFilters,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProjectCardActionsSheet extends StatelessWidget {
  final ProjectModel project;
  final VoidCallback onViewOverview;
  final VoidCallback onEditProject;
  final VoidCallback onArchiveProject;

  const _ProjectCardActionsSheet({
    required this.project,
    required this.onViewOverview,
    required this.onEditProject,
    required this.onArchiveProject,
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
                Icons.visibility_outlined,
                color: AppColors.primary,
              ),
              title: Text(
                'Open Project Overview',
                style: AppTextStyles.labelLg(),
              ),
              subtitle: Text(
                project.code,
                style: AppTextStyles.dataMono(
                  fontSize: 11,
                  color: AppColors.outline,
                ),
              ),
              onTap: onViewOverview,
            ),
            ListTile(
              leading: const Icon(
                Icons.edit_outlined,
                color: AppColors.secondary,
              ),
              title: Text(
                'Edit Project Details',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onEditProject,
            ),
            ListTile(
              leading: const Icon(
                Icons.archive_outlined,
                color: AppColors.errorSoft,
              ),
              title: Text(
                'Archive Project',
                style: AppTextStyles.labelLg(color: AppColors.errorSoft),
              ),
              onTap: onArchiveProject,
            ),
          ],
        ),
      ),
    );
  }
}
