import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/progress_report_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../widgets/buttons/primary_button.dart';
import 'widgets/no_reports_empty_card.dart';
import 'widgets/progress_report_filter_chips.dart';
import 'widgets/progress_report_list_card.dart';
import 'widgets/progress_reports_header_bar.dart';
import 'widgets/reports_project_filter_sheet.dart';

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
  ProgressReportStatus? _statusFilter;
  String? _projectIdFilter;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _projectIdFilter = widget.initialProjectId;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ProgressReportModel> get _filteredReports {
    final q = _searchQuery.trim().toLowerCase();
    return AppLists.progressReports.where((report) {
      final matchesStatus =
          _statusFilter == null || report.status == _statusFilter;
      final matchesProject =
          _projectIdFilter == null || report.projectId == _projectIdFilter;
      final matchesQuery =
          q.isEmpty ||
          report.title.toLowerCase().contains(q) ||
          report.code.toLowerCase().contains(q) ||
          report.projectName.toLowerCase().contains(q) ||
          report.authorName.toLowerCase().contains(q);
      return matchesStatus && matchesProject && matchesQuery;
    }).toList();
  }

  int _countByStatus(ProgressReportStatus? status) {
    if (status == null) return AppLists.progressReports.length;
    return AppLists.progressReports.where((r) => r.status == status).length;
  }

  int get _averageCompletionPercent {
    if (AppLists.progressReports.isEmpty) return 0;
    final total = AppLists.progressReports.fold<int>(
      0,
      (sum, report) => sum + report.completionPercent,
    );
    return (total / AppLists.progressReports.length).round();
  }

  void _toggleSearch() {
    setState(() => _showSearch = !_showSearch);
  }

  void _onSearchChanged(String value) {
    setState(() => _searchQuery = value);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  void _setStatusFilter(ProgressReportStatus? status) {
    setState(() => _statusFilter = status);
  }

  void _clearProjectFilter() {
    setState(() => _projectIdFilter = null);
  }

  void _resetFilters() {
    _searchController.clear();
    setState(() {
      _statusFilter = null;
      _projectIdFilter = null;
      _searchQuery = '';
    });
  }

  void _openCreateReport() {
    Navigator.of(
      context,
    ).pushNamed(AppRoutes.createProgressReport, arguments: _projectIdFilter);
  }

  void _openReportDetails(String reportId) {
    Navigator.of(
      context,
    ).pushNamed(AppRoutes.progressReportDetails, arguments: reportId);
  }

  void _openProjectFilterSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => ReportsProjectFilterSheet(
        projects: AppLists.projects,
        selectedProjectId: _projectIdFilter,
        onSelectProject: (projectId) {
          setState(() => _projectIdFilter = projectId);
          Navigator.of(sheetContext).pop();
        },
        onResetAll: () {
          _resetFilters();
          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final companyShortName = AppLists.companies.isNotEmpty
        ? AppLists.companies.first.shortName
        : 'Acme Corp';
    final allReports = AppLists.progressReports;
    final reports = _filteredReports;
    final avgPercent = _averageCompletionPercent;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            ProgressReportsHeaderBar(
              companyName: companyShortName,
              onSearchTap: _toggleSearch,
              onFilterTap: _openProjectFilterSheet,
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
                              '${allReports.length} Active',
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
                    onPressed: _openCreateReport,
                  ),
                  if (_showSearch) ...[
                    const SizedBox(height: AppSpacing.md),
                    TextField(
                      controller: _searchController,
                      onChanged: _onSearchChanged,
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
                  ],
                  const SizedBox(height: AppSpacing.lg),
                  ProgressReportFilterChips(
                    selectedStatus: _statusFilter,
                    countForStatus: _countByStatus,
                    onSelected: _setStatusFilter,
                  ),
                  if (_projectIdFilter != null) ...[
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
                        onDeleted: _clearProjectFilter,
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.lg),
                  if (reports.isEmpty)
                    NoReportsEmptyCard(onReset: _resetFilters)
                  else
                    ...reports.map(
                      (report) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: ProgressReportListCard(
                          report: report,
                          onTap: () => _openReportDetails(report.id),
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
