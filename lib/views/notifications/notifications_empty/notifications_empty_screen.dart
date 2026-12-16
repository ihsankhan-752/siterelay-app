import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../models/notification_model.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/notification_filter_row.dart';
import '../widgets/notifications_empty_content.dart';

/// Dedicated empty notifications state screen (`siterelay_notifications_empty`).
class NotificationsEmptyScreen extends StatelessWidget {
  const NotificationsEmptyScreen({super.key});

  void _ignoreFilterChanged(NotificationFilter _) {}

  void _backToDashboard(BuildContext context) {
    Navigator.of(context).pop();
  }

  void _openPreferences(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.notificationPreferences);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Notifications', showBackButton: true),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NotificationFilterRow(
                      activeFilter: NotificationFilter.all,
                      totalCount: 0,
                      unreadCount: 0,
                      onFilterChanged: _ignoreFilterChanged,
                    ),
                    NotificationsEmptyContent(
                      onBackToDashboard: () => _backToDashboard(context),
                      onNotificationSettings: () => _openPreferences(context),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
