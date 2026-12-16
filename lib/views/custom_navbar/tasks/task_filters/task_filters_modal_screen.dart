import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../widgets/task_filters_sheet.dart';

class TaskFiltersModalScreen extends StatelessWidget {
  const TaskFiltersModalScreen({super.key});

  void _handleApplied(BuildContext context) {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Task Filters', showBackButton: true),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: TaskFiltersSheet(
                  onApplied: () => _handleApplied(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
