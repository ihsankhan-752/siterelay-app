import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Added missing import for context.read
import 'package:siterelay/views/custom_navbar/projects/widgets/projects_options_sheet_widget.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../controllers/project_controller.dart';

void openFilterAndOptionsSheet(
  BuildContext context,
  TextEditingController searchController,
) {
  final navigator = Navigator.of(context);
  final projectController = context.read<ProjectController>();

  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusXxl),
      ),
    ),
    builder: (sheetContext) => ProjectsOptionsSheetWidget(
      onCreateProject: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.createProject);
      },
      onOpenProgressReports: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.progressReports);
      },
      onPreviewEmptyState: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.projectEmpty);
      },
      onResetFilters: () {
        Navigator.of(sheetContext).pop();
        searchController.clear();
        projectController.setSearchQuery('');
        projectController.setStatusFilter(ProjectStatusFilter.all);
      },
    ),
  );
}
