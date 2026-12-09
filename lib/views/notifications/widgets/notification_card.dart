import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/notification_model.dart';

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
                                _NotificationTagPill(
                                  label: notification.chipLabel!,
                                  type: notification.type,
                                ),
                              if (notification.codeTag != null)
                                Text(
                                  notification.codeTag!,
                                  style: AppTextStyles.dataMono(
                                    fontSize: 11.5,
                                    color: notification.type ==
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
                              _InviteActionButton(
                                label: 'Accept',
                                isPrimary: true,
                                onTap: onAcceptInvite,
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              _InviteActionButton(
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

class _NotificationTagPill extends StatelessWidget {
  final String label;
  final NotificationType type;

  const _NotificationTagPill({required this.label, required this.type});

  @override
  Widget build(BuildContext context) {
    final bg = switch (type) {
      NotificationType.projectAdded => AppColors.tertiary.withValues(alpha: 0.12),
      NotificationType.system => AppColors.surfaceContainerHighest,
      _ => AppColors.surfaceBright,
    };
    final fg = switch (type) {
      NotificationType.projectAdded ||
      NotificationType.system => AppColors.tertiary,
      NotificationType.deadline => AppColors.secondary,
      _ => AppColors.onSurfaceVariant,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (type == NotificationType.system) ...[
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.only(right: 5),
              decoration: const BoxDecoration(
                color: AppColors.tertiary,
                shape: BoxShape.circle,
              ),
            ),
          ],
          Text(label, style: AppTextStyles.labelSm(color: fg)),
        ],
      ),
    );
  }
}

class _InviteActionButton extends StatelessWidget {
  final String label;
  final bool isPrimary;
  final VoidCallback? onTap;

  const _InviteActionButton({
    required this.label,
    required this.isPrimary,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isPrimary ? AppColors.primary : AppColors.surfaceBright,
      borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Text(
            label,
            style: AppTextStyles.labelSm(
              color: isPrimary ? AppColors.onPrimary : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
