import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../models/notification_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/notification_filter_row.dart';
import '../widgets/notifications_empty_content.dart';
import 'widgets/notification_feed_section.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<NotificationModel> _notifications = List.of(
    AppLists.notifications,
  );
  NotificationFilter _filter = NotificationFilter.all;

  List<NotificationModel> get _filteredNotifications {
    if (_filter == NotificationFilter.unread) {
      return _notifications.where((n) => n.isUnread).toList();
    }
    return _notifications;
  }

  void _setFilter(NotificationFilter nextFilter) {
    if (_filter == nextFilter) return;
    setState(() => _filter = nextFilter);
  }

  void _markAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index == -1 || !_notifications[index].isUnread) return;
    setState(() {
      _notifications[index] = _notifications[index].copyWith(isUnread: false);
    });
  }

  void _acceptInvite(String id) => _respondToInvite(id, accept: true);

  void _declineInvite(String id) => _respondToInvite(id, accept: false);

  void _respondToInvite(String id, {required bool accept}) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index == -1) return;
    setState(() {
      _notifications[index] = _notifications[index].copyWith(
        isUnread: false,
        inviteAccepted: accept,
        clearInviteActions: true,
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          accept
              ? 'Workspace invitation accepted.'
              : 'Workspace invitation declined.',
        ),
      ),
    );
  }

  void _backToDashboard() => Navigator.of(context).pop();

  void _openPreferences() {
    Navigator.of(context).pushNamed(AppRoutes.notificationPreferences);
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredNotifications;
    final unreadCount = _notifications.where((n) => n.isUnread).length;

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
                    const SizedBox(height: AppSpacing.sm),
                    NotificationFilterRow(
                      activeFilter: _filter,
                      totalCount: _notifications.length,
                      unreadCount: unreadCount,
                      onFilterChanged: _setFilter,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    if (items.isEmpty)
                      NotificationsEmptyContent(
                        onBackToDashboard: _backToDashboard,
                        onNotificationSettings: _openPreferences,
                      )
                    else ...[
                      if (todayItems.isNotEmpty)
                        NotificationFeedSection(
                          label: 'TODAY',
                          trailingText: unreadCount > 0
                              ? '${todayItems.where((n) => n.isUnread).length} unread'
                              : null,
                          items: todayItems,
                          onTapNotification: _markAsRead,
                          onAcceptInvite: _acceptInvite,
                          onDeclineInvite: _declineInvite,
                        ),
                      if (yesterdayItems.isNotEmpty)
                        NotificationFeedSection(
                          label: 'YESTERDAY',
                          items: yesterdayItems,
                          onTapNotification: _markAsRead,
                          onAcceptInvite: _acceptInvite,
                          onDeclineInvite: _declineInvite,
                        ),
                      if (earlierItems.isNotEmpty)
                        NotificationFeedSection(
                          label: 'EARLIER',
                          items: earlierItems,
                          onTapNotification: _markAsRead,
                          onAcceptInvite: _acceptInvite,
                          onDeclineInvite: _declineInvite,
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
