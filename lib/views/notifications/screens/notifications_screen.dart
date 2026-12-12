import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../controllers/notification_controller.dart';
import '../../../models/notification_model.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/notification_feed_section.dart';
import '../widgets/notification_filter_row.dart';
import '../widgets/notifications_empty_content.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<NotificationController>();
    final items = controller.filteredNotifications;

    final todayItems = items
        .where((item) => item.section == NotificationSection.today)
        .toList();
    final yesterdayItems = items
        .where((item) => item.section == NotificationSection.yesterday)
        .toList();
    final earlierItems = items
        .where((item) => item.section == NotificationSection.earlier)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(title: 'Notifications', showBackButton: true),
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
                    const SizedBox(height: AppSpacing.sm),
                    NotificationFilterRow(
                      activeFilter: controller.filter,
                      totalCount: controller.totalCount,
                      unreadCount: controller.unreadCount,
                      onFilterChanged: controller.setFilter,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    if (items.isEmpty)
                      NotificationsEmptyContent(
                        onBackToDashboard: () => Navigator.of(context).pop(),
                        onNotificationSettings: () {
                          Navigator.of(
                            context,
                          ).pushNamed(AppRoutes.notificationPreferences);
                        },
                      )
                    else ...[
                      if (todayItems.isNotEmpty)
                        NotificationFeedSection(
                          label: 'TODAY',
                          trailingText: controller.unreadCount > 0
                              ? '${todayItems.where((n) => n.isUnread).length} unread'
                              : null,
                          items: todayItems,
                          controller: controller,
                        ),
                      if (yesterdayItems.isNotEmpty)
                        NotificationFeedSection(
                          label: 'YESTERDAY',
                          items: yesterdayItems,
                          controller: controller,
                        ),
                      if (earlierItems.isNotEmpty)
                        NotificationFeedSection(
                          label: 'EARLIER',
                          items: earlierItems,
                          controller: controller,
                        ),
                      const SizedBox(height: AppSpacing.md),
                    ],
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
