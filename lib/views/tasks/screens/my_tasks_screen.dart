import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/my_tasks_content.dart';

/// Dedicated personal tasks queue route (`siterelay_my_tasks`).
class MyTasksScreen extends StatelessWidget {
  const MyTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'My Tasks',
              showBackButton: true,
              trailingActions: [
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes.myTasksEmpty);
                  },
                  icon: const Icon(
                    Icons.layers_clear_outlined,
                    size: 20,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: MyTasksContent(
                  onOpenEmptyState: () {
                    Navigator.of(context).pushNamed(AppRoutes.myTasksEmpty);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
