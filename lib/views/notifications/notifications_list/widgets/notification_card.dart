import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/notification_model.dart';
import 'invite_action_button.dart';
import 'notification_tag_pill.dart';

/// Individual notification item card matching `siterelay_notifications/code.html`.
class NotificationCard extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback onTap;
  final VoidCallback? onAcceptInvite;
  final VoidCallback? onDeclineInvite;

  const NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
    this.onAcceptInvite,
    this.onDeclineInvite,
  });

  @override
  Widget build(BuildContext context) {
    final (icon, iconBg, iconColor) = _iconVisuals(notification.type);
    final cardColor = notification.isUnread
        ? AppColors.surfaceContainerHigh
        : AppColors.surfaceContainer;

    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Stack(
          children: [
            if (notification.isUnread)
              Positioned(
                left: 10,
                top: 16,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.md,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: iconBg,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, size: 20, color: iconColor),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                notification.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.labelLg(),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Text(
                              notification.timeAgo,
                              style: AppTextStyles.dataMono(
                                fontSize: 11,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          notification.body,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodyMd(
                            color: AppColors.onSurfaceVariant,
                          ).copyWith(height: 1.35),
                        ),
                        if (notification.chipLabel != null ||
                            notification.codeTag != null) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Wrap(
                            spacing: AppSpacing.sm,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              if (notification.chipLabel != null)
                                NotificationTagPill(
                                  label: notification.chipLabel!,
                                  type: notification.type,
                                ),
                              if (notification.codeTag != null)
                                Text(
                                  notification.codeTag!,
                                  style: AppTextStyles.dataMono(
                                    fontSize: 11.5,
                                    color:
                                        notification.type ==
                                            NotificationType.taskAssigned
                                        ? AppColors.primary
                                        : AppColors.onSurfaceVariant,
                                  ),
                                ),
                            ],
                          ),
                        ],
                        if (notification.hasInviteActions) ...[
                          const SizedBox(height: AppSpacing.md),
                          Row(
                            children: [
                              InviteActionButton(
                                label: 'Accept',
                                isPrimary: true,
                                onTap: onAcceptInvite,
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              InviteActionButton(
                                label: 'Decline',
                                isPrimary: false,
                                onTap: onDeclineInvite,
                              ),
                            ],
                          ),
                        ] else if (notification.inviteAccepted != null) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            notification.inviteAccepted!
                                ? 'Invitation accepted'
                                : 'Invitation declined',
                            style: AppTextStyles.labelSm(
                              color: notification.inviteAccepted!
                                  ? AppColors.tertiary
                                  : AppColors.outline,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  (IconData, Color, Color) _iconVisuals(NotificationType type) {
    return switch (type) {
      NotificationType.taskAssigned => (
        Icons.playlist_add_check,
        AppColors.primaryContainer.withValues(alpha: 0.3),
        AppColors.primary,
      ),
      NotificationType.projectAdded => (
        Icons.create_new_folder,
        AppColors.tertiaryContainer.withValues(alpha: 0.3),
        AppColors.tertiary,
      ),
      NotificationType.deadline => (
        Icons.schedule,
        AppColors.surfaceBright,
        AppColors.secondary,
      ),
      NotificationType.taskStatus => (
        Icons.task_alt,
        AppColors.surfaceContainerHigh,
        AppColors.onSurfaceVariant,
      ),
      NotificationType.companyInvite => (
        Icons.domain,
        AppColors.secondaryContainer.withValues(alpha: 0.5),
        AppColors.secondaryFixed,
      ),
      NotificationType.system => (
        Icons.notifications_active,
        AppColors.surfaceBright,
        AppColors.tertiary,
      ),
    };
  }
}
