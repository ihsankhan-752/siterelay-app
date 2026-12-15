import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_routes.dart';
import '../../../../../constants/app_spacing.dart';
import 'projects_options_sheet_widget.dart';

void openFilterAndOptionsSheet(
  BuildContext context,
  TextEditingController searchController, {
  required VoidCallback onResetFilters,
}) {
  final navigator = Navigator.of(context);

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
        onResetFilters();
      },
    ),
  );
}
