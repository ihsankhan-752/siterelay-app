import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/notification_controller.dart';
import '../../../models/notification_model.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/notification_card.dart';
import '../widgets/notification_filter_row.dart';
import '../widgets/notifications_empty_content.dart';

/// Notifications inbox feed screen (`siterelay_notifications`).
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  void _openOptionsSheet(
    BuildContext context,
    NotificationController controller,
  ) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXxl),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.tune, color: AppColors.primary),
                title: Text(
                  'Notification Preferences',
                  style: AppTextStyles.labelLg(),
                ),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  Navigator.of(
                    context,
                  ).pushNamed(AppRoutes.notificationPreferences);
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.notifications_off_outlined,
                  color: AppColors.secondary,
                ),
                title: Text(
                  'View Empty Notifications State',
                  style: AppTextStyles.labelLg(),
                ),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  Navigator.of(context).pushNamed(AppRoutes.notificationsEmpty);
                },
              ),
              if (controller.totalCount == 0)
                ListTile(
                  leading: const Icon(Icons.refresh, color: AppColors.tertiary),
                  title: Text(
                    'Restore Sample Notifications',
                    style: AppTextStyles.labelLg(),
                  ),
                  onTap: () {
                    controller.restoreSampleNotifications();
                    Navigator.of(sheetContext).pop();
                  },
                )
              else
                ListTile(
                  leading: const Icon(
                    Icons.clear_all,
                    color: AppColors.errorSoft,
                  ),
                  title: Text(
                    'Clear Inbox (Demo)',
                    style: AppTextStyles.labelLg(color: AppColors.errorSoft),
                  ),
                  onTap: () {
                    controller.clearAllNotifications();
                    Navigator.of(sheetContext).pop();
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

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
            AppTopBar(
              title: 'Notifications',
              showBackButton: true,
              trailingActions: [
                IconButton(
                  tooltip: 'Preferences',
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).pushNamed(AppRoutes.notificationPreferences);
                  },
                  icon: const Icon(
                    Icons.tune,
                    size: 20,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
              onMoreTap: () => _openOptionsSheet(context, controller),
            ),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text('Inbox', style: AppTextStyles.headlineSm()),
                            if (controller.unreadCount > 0) ...[
                              const SizedBox(width: AppSpacing.sm),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryContainer,
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusFull,
                                  ),
                                ),
                                child: Text(
                                  '${controller.unreadCount} New',
                                  style: AppTextStyles.labelSm(
                                    color: AppColors.onPrimaryContainer,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        TextButton.icon(
                          onPressed: controller.unreadCount > 0
                              ? controller.markAllAsRead
                              : null,
                          icon: const Icon(Icons.done_all, size: 16),
                          label: const Text('Mark all as read'),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            disabledForegroundColor: AppColors.outline,
                            textStyle: AppTextStyles.labelMd(),
                          ),
                        ),
                      ],
                    ),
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
                        _NotificationFeedSection(
                          label: 'TODAY',
                          trailingText: controller.unreadCount > 0
                              ? '${todayItems.where((n) => n.isUnread).length} unread'
                              : null,
                          items: todayItems,
                          controller: controller,
                        ),
                      if (yesterdayItems.isNotEmpty)
                        _NotificationFeedSection(
                          label: 'YESTERDAY',
                          items: yesterdayItems,
                          controller: controller,
                        ),
                      if (earlierItems.isNotEmpty)
                        _NotificationFeedSection(
                          label: 'EARLIER',
                          items: earlierItems,
                          controller: controller,
                        ),
                      const SizedBox(height: AppSpacing.md),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.lg,
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: const BoxDecoration(
                                  color: AppColors.surfaceContainerHigh,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  size: 20,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                "You're all caught up!",
                                style: AppTextStyles.labelMd(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Telemetry checks normal across 14 clusters',
                                style: AppTextStyles.bodySm(
                                  color: AppColors.outline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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

class _NotificationFeedSection extends StatelessWidget {
  final String label;
  final String? trailingText;
  final List<NotificationModel> items;
  final NotificationController controller;

  const _NotificationFeedSection({
    required this.label,
    this.trailingText,
    required this.items,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: AppTextStyles.labelSm(color: AppColors.outline)
                      .copyWith(letterSpacing: 0.9),
                ),
                if (trailingText != null)
                  Text(trailingText!, style: AppTextStyles.bodySm()),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ...items.map(
            (notification) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: NotificationCard(
                notification: notification,
                onTap: () {
                  controller.markAsRead(notification.id);
                  Navigator.of(context).pushNamed(
                    AppRoutes.notificationDetails,
                    arguments: notification.id,
                  );
                },
                onAcceptInvite: () {
                  controller.respondToInvite(notification.id, accept: true);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Workspace invitation accepted.'),
                    ),
                  );
                },
                onDeclineInvite: () {
                  controller.respondToInvite(notification.id, accept: false);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Workspace invitation declined.'),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
