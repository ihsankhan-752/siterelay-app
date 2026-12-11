import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../controllers/task_controller.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/update_task_status_sheet.dart';

/// Route-accessible modal wrapper for `siterelay_update_task_status`.
class UpdateTaskStatusModalScreen extends StatelessWidget {
  final String? taskId;

  const UpdateTaskStatusModalScreen({super.key, this.taskId});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<TaskController>();
    final task = (taskId != null ? controller.getById(taskId!) : null) ??
        controller.selectedTask;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Update Task Status',
              showBackButton: true,
            ),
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
                        onSaved: () => Navigator.of(context).pop(),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
