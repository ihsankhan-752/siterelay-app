import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/navigation_controller.dart';
import '../../../controllers/notification_controller.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/notification_linked_context_card.dart';
import '../widgets/notification_quick_reply_bar.dart';
import '../widgets/notification_sender_card.dart';

/// Detailed notification view (`siterelay_notification_details`).
class NotificationDetailsScreen extends StatelessWidget {
  final String? notificationId;

  const NotificationDetailsScreen({super.key, this.notificationId});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<NotificationController>();
    final notification = (notificationId != null
            ? controller.getById(notificationId!)
            : null) ??
        controller.allNotifications.firstOrNull;

    if (notification == null) {
      return Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              const AppTopBar(
                title: 'Notification Details',
                showBackButton: true,
              ),
              Expanded(
                child: Center(
                  child: Text(
                    'Notification not found.',
                    style: AppTextStyles.bodyMd(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final senderFirstName = notification.senderName.split(' ').first;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Notification Details',
              showBackButton: true,
              onProfileTap: () {
                context.read<NavigationController>().setTab(3);
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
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
                        Flexible(
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.sm,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryContainer.withValues(
                                    alpha: 0.2,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusFull,
                                  ),
                                ),
                                child: Text(
                                  notification.categoryLabel,
                                  style: AppTextStyles.labelSm(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                              Text(
                                '• ${notification.fullTimestamp}',
                                style: AppTextStyles.bodySm(),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Material(
                          color: AppColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusLg,
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusLg,
                            ),
                            onTap: () {
                              controller.toggleReadStatus(notification.id);
                              final nowUnread =
                                  controller.getById(notification.id)?.isUnread ??
                                      false;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    nowUnread
                                        ? 'Marked as unread'
                                        : 'Marked as read',
                                  ),
                                ),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.sm,
                                vertical: 5,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 7,
                                    height: 7,
                                    decoration: BoxDecoration(
                                      color: notification.isUnread
                                          ? AppColors.outlineVariant
                                          : AppColors.primary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    notification.isUnread
                                        ? 'Mark as Read'
                                        : 'Mark as Unread',
                                    style: AppTextStyles.labelSm(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    NotificationSenderCard(
                      notification: notification,
                      onAttachmentTap: (fileName) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Opening preview: $fileName')),
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    NotificationLinkedContextCard(notification: notification),
                    if (notification.linkedTaskCode != null) ...[
                      const SizedBox(height: AppSpacing.md),
                      PrimaryButton(
                        title: 'View Task (${notification.linkedTaskCode})',
                        trailingIcon: Icons.arrow_forward,
                        height: AppSpacing.inputHeight,
                        onPressed: () {
                          context.read<NavigationController>().setTab(2);
                          Navigator.of(
                            context,
                          ).popUntil((route) => route.isFirst);
                        },
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SecondaryButton(
                        title: 'View Project Workspace',
                        leading: const Icon(
                          Icons.folder_outlined,
                          size: 18,
                          color: AppColors.outline,
                        ),
                        backgroundColor: AppColors.surfaceContainerHigh,
                        foregroundColor: AppColors.onSurface,
                        onPressed: () {
                          context.read<NavigationController>().setTab(1);
                          Navigator.of(
                            context,
                          ).popUntil((route) => route.isFirst);
                        },
                      ),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    NotificationQuickReplyBar(
                      recipientFirstName: senderFirstName,
                      onSend: (reply) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Reply dispatched to $senderFirstName: "$reply"',
                            ),
                          ),
                        );
                      },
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
