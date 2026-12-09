import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/notification_controller.dart';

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

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _FilterChipButton(
          label: 'All',
          count: totalCount,
          isSelected: activeFilter == NotificationFilter.all,
          onTap: () => onFilterChanged(NotificationFilter.all),
        ),
        const SizedBox(width: AppSpacing.sm),
        _FilterChipButton(
          label: 'Unread',
          count: unreadCount,
          isSelected: activeFilter == NotificationFilter.unread,
          onTap: () => onFilterChanged(NotificationFilter.unread),
        ),
      ],
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChipButton({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isSelected ? AppColors.primary : AppColors.surfaceContainerHigh;
    final fg = isSelected ? AppColors.onPrimary : AppColors.onSurfaceVariant;
    final badgeBg = isSelected
        ? AppColors.onPrimary.withValues(alpha: 0.18)
        : AppColors.surfaceBright;
    final badgeFg = isSelected ? AppColors.onPrimary : AppColors.primary;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: AppTextStyles.labelMd(color: fg)),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  '$count',
                  style: AppTextStyles.labelSm(color: badgeFg),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
