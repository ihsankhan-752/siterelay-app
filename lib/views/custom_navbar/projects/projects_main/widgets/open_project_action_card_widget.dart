import 'package:flutter/material.dart';

import '../../../../../../constants/app_colors.dart';
import '../../../../../../constants/app_routes.dart';
import '../../../../../../constants/app_spacing.dart';
import '../../../../../../models/project_model.dart';
import 'project_card_actions_sheet_widget.dart';

void openProjectCardActionsWidget(
  BuildContext context,
  ProjectModel project, {
  required VoidCallback onArchiveProject,
}) {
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
        Navigator.of(
          context,
        ).pushNamed(AppRoutes.projectOverview, arguments: project.id);
      },
      onEditProject: () {
        Navigator.of(sheetContext).pop();
        Navigator.of(
          context,
        ).pushNamed(AppRoutes.editProject, arguments: project.id);
      },
      onArchiveProject: () {
        Navigator.of(sheetContext).pop();
        onArchiveProject();
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text('${project.name} archived')));
      },
    ),
  );
}
