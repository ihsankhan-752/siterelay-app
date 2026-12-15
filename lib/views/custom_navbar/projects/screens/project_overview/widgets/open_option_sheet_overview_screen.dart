import 'package:flutter/material.dart';
import 'package:siterelay/views/custom_navbar/projects/screens/project_overview/widgets/project_overview_more_sheet_widget.dart';

import '../../../../../../constants/app_colors.dart';
import '../../../../../../constants/app_routes.dart';
import '../../../../../../constants/app_spacing.dart';
import '../../../../../../models/project_model.dart';

void openOptionsSheetOverviewScreen(
  BuildContext context,
  ProjectModel project,
) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusXxl),
      ),
    ),
    builder: (sheetContext) => ProjectOverviewMoreSheetWidget(
      onEdit: () {
        Navigator.of(sheetContext).pop();
        Navigator.of(
          context,
        ).pushNamed(AppRoutes.editProject, arguments: project.id);
      },
      onCreateNew: () {
        Navigator.of(sheetContext).pop();
        Navigator.of(context).pushNamed(AppRoutes.createProject);
      },
      onPreviewEmpty: () {
        Navigator.of(sheetContext).pop();
        Navigator.of(context).pushNamed(AppRoutes.projectEmpty);
      },
      onPreviewRestricted: () {
        Navigator.of(sheetContext).pop();
        Navigator.of(
          context,
        ).pushNamed(AppRoutes.projectAccessRestricted, arguments: project.id);
      },
      onPreviewTasksEmpty: () {
        Navigator.of(sheetContext).pop();
        Navigator.of(
          context,
        ).pushNamed(AppRoutes.projectTasksEmpty, arguments: project.id);
      },
      onOpenProgressReports: () {
        Navigator.of(sheetContext).pop();
        Navigator.of(
          context,
        ).pushNamed(AppRoutes.progressReports, arguments: project.id);
      },
    ),
  );
}
