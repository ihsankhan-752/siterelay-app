import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/notification_model.dart';

/// Main notification details card showing sender metadata, headline, body, and specs.
class NotificationSenderCard extends StatelessWidget {
  final NotificationModel notification;
  final ValueChanged<String> onAttachmentTap;

  const NotificationSenderCard({
    super.key,
    required this.notification,
    required this.onAttachmentTap,
  });

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      shape: BoxShape.circle,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: notification.senderAvatarAsset != null
                        ? Image.asset(
                            notification.senderAvatarAsset!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Center(
                              child: Text(
                                _initials(notification.senderName),
                                style: AppTextStyles.labelLg(
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          )
                        : Center(
                            child: Text(
                              _initials(notification.senderName),
                              style: AppTextStyles.labelLg(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                  ),
                  Positioned(
                    right: -2,
                    bottom: -2,
                    child: Container(
                      width: 17,
                      height: 17,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.verified,
                        size: 11,
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.senderName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.headlineSm(),
                    ),
                    Text(
                      notification.senderRole,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySm(),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
                ),
                child: Text(
                  notification.senderBadge,
                  style: AppTextStyles.dataMono(
                    fontSize: 10,
                    color: AppColors.outline,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            notification.detailHeadline,
            style: AppTextStyles.headlineSm(),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            notification.detailBody,
            style: AppTextStyles.bodyMd(
              color: AppColors.onSurfaceVariant,
            ).copyWith(height: 1.5),
          ),
          if (notification.attachments.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: notification.attachments
                  .map(
                    (file) => ActionChip(
                      onPressed: () => onAttachmentTap(file),
                      backgroundColor: AppColors.surfaceContainerLow,
                      side: BorderSide.none,
                      avatar: Icon(
                        file.endsWith('.yaml') ? Icons.terminal : Icons.link,
                        size: 14,
                        color: AppColors.primary,
                      ),
                      label: Text(
                        file,
                        style: AppTextStyles.labelSm(color: AppColors.primary),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
