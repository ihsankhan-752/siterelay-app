import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../controllers/progress_report_controller.dart';
import '../../../controllers/project_controller.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../widgets/progress_report_filter_row.dart';
import '../widgets/progress_report_list_card.dart';

/// Progress Reports feed matching `siterelay_progress_reports_list`.
class ProgressReportsListScreen extends StatefulWidget {
  final String? initialProjectId;

  const ProgressReportsListScreen({super.key, this.initialProjectId});

  @override
  State<ProgressReportsListScreen> createState() =>
      _ProgressReportsListScreenState();
}

class _ProgressReportsListScreenState extends State<ProgressReportsListScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _showSearch = false;
  bool _appliedInitialProject = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_appliedInitialProject) {
      _appliedInitialProject = true;
      final ctrl = context.read<ProgressReportController>();
      _searchController.text = ctrl.searchQuery;
      if (widget.initialProjectId != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            ctrl.setProjectFilter(widget.initialProjectId);
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openProjectFilterSheet(BuildContext context) {
    final reportCtrl = context.read<ProgressReportController>();
    final projectCtrl = context.read<ProjectController>();

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => _ReportsProjectFilterSheet(
        projects: projectCtrl.projects,
        selectedProjectId: reportCtrl.projectIdFilter,
        onSelectProject: (projectId) {
          reportCtrl.setProjectFilter(projectId);
          Navigator.of(sheetContext).pop();
        },
        onResetAll: () {
          _searchController.clear();
          reportCtrl.resetFilters();
          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProgressReportController>();
    final companyShortName = context.select<CompanyController, String>(
      (c) => c.activeCompany.shortName,
    );
    final reports = controller.filteredReports;
    final avgPercent = controller.averageCompletionPercent;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            ProgressReportsHeaderBar(
              companyName: companyShortName,
              onSearchTap: () => setState(() => _showSearch = !_showSearch),
              onFilterTap: () => _openProjectFilterSheet(context),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.md,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text('Reports', style: AppTextStyles.headlineLg()),
                          const SizedBox(width: AppSpacing.sm),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              '${controller.reports.length} Active',
                              style: AppTextStyles.labelSm(
                                color: AppColors.primaryFixedDim,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusLg,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.trending_up,
                              size: 16,
                              color: AppColors.tertiary,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              '$avgPercent% Avg',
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
                    title: 'Create Progress Report',
                    leadingIcon: Icons.add_chart,
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.onPrimaryContainer,
                    height: AppSpacing.inputHeight,
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                        AppRoutes.createProgressReport,
                        arguments: controller.projectIdFilter,
                      );
                    },
                  ),
                  if (_showSearch) ...[
                    const SizedBox(height: AppSpacing.md),
                    TextField(
                      controller: _searchController,
                      onChanged: controller.setSearchQuery,
                      style: AppTextStyles.bodyMd(),
                      decoration: InputDecoration(
                        hintText: 'Search by report code, title, or project...',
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
                  ],
                  const SizedBox(height: AppSpacing.lg),
                  ProgressReportFilterChips(
                    selectedStatus: controller.statusFilter,
                    countForStatus: controller.countByStatus,
                    onSelected: controller.setStatusFilter,
                  ),
                  if (controller.projectIdFilter != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: InputChip(
                        label: Text(
                          'Filtered by active project',
                          style: AppTextStyles.labelSm(
                            color: AppColors.primary,
                          ),
                        ),
                        deleteIcon: const Icon(
                          Icons.close,
                          size: 14,
                          color: AppColors.primary,
                        ),
                        backgroundColor: AppColors.surfaceContainerHigh,
                        side: BorderSide.none,
                        onDeleted: () => controller.setProjectFilter(null),
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.lg),
                  if (reports.isEmpty)
                    _NoReportsEmptyCard(
                      onReset: () {
                        _searchController.clear();
                        controller.resetFilters();
                      },
                    )
                  else
                    ...reports.map(
                      (report) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: ProgressReportListCard(
                          report: report,
                          onTap: () {
                            controller.selectReport(report.id);
                            Navigator.of(context).pushNamed(
                              AppRoutes.progressReportDetails,
                              arguments: report.id,
                            );
                          },
                        ),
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

class _NoReportsEmptyCard extends StatelessWidget {
  final VoidCallback onReset;

  const _NoReportsEmptyCard({required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.assessment_outlined,
            size: 36,
            color: AppColors.outline,
          ),
          const SizedBox(height: AppSpacing.md),
          Text('No matching reports', style: AppTextStyles.headlineSm()),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Try clearing the status or project filters to inspect all progress checkpoints.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.md),
          TextButton(
            onPressed: onReset,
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

class _ReportsProjectFilterSheet extends StatelessWidget {
  final List<dynamic> projects;
  final String? selectedProjectId;
  final ValueChanged<String?> onSelectProject;
  final VoidCallback onResetAll;

  const _ReportsProjectFilterSheet({
    required this.projects,
    required this.selectedProjectId,
    required this.onSelectProject,
    required this.onResetAll,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Filter by Project', style: AppTextStyles.headlineSm()),
                TextButton(
                  onPressed: onResetAll,
                  child: Text(
                    'Reset All',
                    style: AppTextStyles.labelMd(color: AppColors.primary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            ListTile(
              leading: const Icon(Icons.layers_outlined, color: AppColors.primary),
              title: Text('All Projects', style: AppTextStyles.labelLg()),
              trailing: selectedProjectId == null
                  ? const Icon(Icons.check, color: AppColors.tertiary)
                  : null,
              onTap: () => onSelectProject(null),
            ),
            ...projects.map(
              (p) => ListTile(
                leading: const Icon(
                  Icons.folder_outlined,
                  color: AppColors.onSurfaceVariant,
                ),
                title: Text(p.name as String, style: AppTextStyles.labelLg()),
                trailing: selectedProjectId == p.id
                    ? const Icon(Icons.check, color: AppColors.tertiary)
                    : null,
                onTap: () => onSelectProject(p.id as String),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
