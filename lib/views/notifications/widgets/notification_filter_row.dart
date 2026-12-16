import 'package:flutter/material.dart';

import '../../../constants/app_spacing.dart';
import '../../../models/notification_model.dart';
import 'notification_filter_chip_button.dart';

/// Filter pill tabs ("All" and "Unread") for Notifications screens.
class NotificationFilterRow extends StatelessWidget {
  final NotificationFilter activeFilter;
  final int totalCount;
  final int unreadCount;
  final ValueChanged<NotificationFilter> onFilterChanged;

  const NotificationFilterRow({
    super.key,
    required this.activeFilter,
    required this.totalCount,
    required this.unreadCount,
    required this.onFilterChanged,
  });

  void _selectAll() => onFilterChanged(NotificationFilter.all);

  void _selectUnread() => onFilterChanged(NotificationFilter.unread);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        NotificationFilterChipButton(
          label: 'All',
          count: totalCount,
          isSelected: activeFilter == NotificationFilter.all,
          onTap: _selectAll,
        ),
        const SizedBox(width: AppSpacing.sm),
        NotificationFilterChipButton(
          label: 'Unread',
          count: unreadCount,
          isSelected: activeFilter == NotificationFilter.unread,
          onTap: _selectUnread,
        ),
      ],
    );
  }
}
