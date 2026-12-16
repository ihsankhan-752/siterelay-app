import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_routes.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../utils/lists/app_lists.dart';

void showTasksOptionsSheet(
  BuildContext context, {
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
    builder: (sheetContext) => TasksOptionsSheet(
      onOpenAdvancedFilters: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.taskFilters);
      },
      onOpenProgressReports: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.progressReports);
      },
      onOpenMyTasksRoute: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.myTasks);
      },
      onPreviewMyTasksEmpty: () {
        Navigator.of(sheetContext).pop();
        navigator.pushNamed(AppRoutes.myTasksEmpty);
      },
      onPreviewProjectTasksEmpty: () {
        Navigator.of(sheetContext).pop();
        final activeProjectId = AppLists.projects.isNotEmpty
            ? AppLists.projects.first.id
            : null;
        navigator.pushNamed(
          AppRoutes.projectTasksEmpty,
          arguments: activeProjectId,
        );
      },
      onResetFilters: () {
        Navigator.of(sheetContext).pop();
        onResetFilters();
      },
    ),
  );
}

class TasksOptionsSheet extends StatelessWidget {
  final VoidCallback onOpenAdvancedFilters;
  final VoidCallback onOpenProgressReports;
  final VoidCallback onOpenMyTasksRoute;
  final VoidCallback onPreviewMyTasksEmpty;
  final VoidCallback onPreviewProjectTasksEmpty;
  final VoidCallback onResetFilters;

  const TasksOptionsSheet({
    super.key,
    required this.onOpenAdvancedFilters,
    required this.onOpenProgressReports,
    required this.onOpenMyTasksRoute,
    required this.onPreviewMyTasksEmpty,
    required this.onPreviewProjectTasksEmpty,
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
              leading: const Icon(Icons.tune, color: AppColors.primary),
              title: Text(
                'Open Task Filters Modal',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onOpenAdvancedFilters,
            ),
            ListTile(
              leading: const Icon(
                Icons.assessment_outlined,
                color: AppColors.tertiary,
              ),
              title: Text(
                'Open Progress Reports',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onOpenProgressReports,
            ),
            ListTile(
              leading: const Icon(
                Icons.person_outline,
                color: AppColors.primary,
              ),
              title: Text(
                'Open My Tasks Screen',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onOpenMyTasksRoute,
            ),
            ListTile(
              leading: const Icon(
                Icons.verified_user_outlined,
                color: AppColors.tertiary,
              ),
              title: Text(
                'Preview My Tasks Empty State',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewMyTasksEmpty,
            ),
            ListTile(
              leading: const Icon(
                Icons.playlist_remove_outlined,
                color: AppColors.secondary,
              ),
              title: Text(
                'Preview Project Tasks Empty State',
                style: AppTextStyles.labelLg(),
              ),
              onTap: onPreviewProjectTasksEmpty,
            ),
            ListTile(
              leading: const Icon(
                Icons.filter_alt_off_outlined,
                color: AppColors.onSurfaceVariant,
              ),
              title: Text('Reset Filters', style: AppTextStyles.labelLg()),
              onTap: onResetFilters,
            ),
          ],
        ),
      ),
    );
  }
}
