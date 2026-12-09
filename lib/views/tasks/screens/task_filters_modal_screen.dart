import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/task_filters_sheet.dart';

/// Full-screen modal presentation of `siterelay_task_filters` for route navigation.
class TaskFiltersModalScreen extends StatelessWidget {
  const TaskFiltersModalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Task Filters',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: TaskFiltersSheet(
                  onApplied: () => Navigator.of(context).pop(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
