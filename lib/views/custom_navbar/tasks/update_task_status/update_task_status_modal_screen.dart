import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../models/task_model.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../widgets/update_task_status_sheet.dart';

class UpdateTaskStatusModalScreen extends StatelessWidget {
  final String? taskId;

  const UpdateTaskStatusModalScreen({super.key, this.taskId});

  TaskModel? _resolveTask() {
    if (AppLists.tasks.isEmpty) return null;
    if (taskId == null) return AppLists.tasks.first;
    for (final task in AppLists.tasks) {
      if (task.id == taskId) return task;
    }
    return AppLists.tasks.first;
  }

  void _handleSaved(BuildContext context) {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final task = _resolveTask();

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Update Task Status', showBackButton: true),
            Expanded(
              child: task == null
                  ? const Center(child: Text('Task record unavailable'))
                  : SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.screenMargin,
                        AppSpacing.sm,
                        AppSpacing.screenMargin,
                        AppSpacing.xxl,
                      ),
                      child: UpdateTaskStatusSheet(
                        task: task,
                        onSaved: () => _handleSaved(context),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
