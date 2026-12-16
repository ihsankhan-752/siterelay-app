import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/notification_model.dart';
import 'notification_card.dart';

class NotificationFeedSection extends StatelessWidget {
  final String label;
  final String? trailingText;
  final List<NotificationModel> items;
  final ValueChanged<String> onTapNotification;
  final ValueChanged<String> onAcceptInvite;
  final ValueChanged<String> onDeclineInvite;

  const NotificationFeedSection({
    super.key,
    required this.label,
    this.trailingText,
    required this.items,
    required this.onTapNotification,
    required this.onAcceptInvite,
    required this.onDeclineInvite,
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
                  style: AppTextStyles.labelSm(
                    color: AppColors.outline,
                  ).copyWith(letterSpacing: 0.9),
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
                onTap: () => onTapNotification(notification.id),
                onAcceptInvite: () => onAcceptInvite(notification.id),
                onDeclineInvite: () => onDeclineInvite(notification.id),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
