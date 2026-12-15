import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../constants/app_colors.dart';
import '../../../../../../constants/app_routes.dart';
import '../../../../../../constants/app_spacing.dart';
import '../../../../../../controllers/project_controller.dart';
import '../../../../../../models/project_model.dart';
import '../../../widgets/project_card_actions_sheet_widget.dart';

void openProjectCardActionsWidget(BuildContext context, ProjectModel project) {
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
