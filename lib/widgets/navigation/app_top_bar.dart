import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_text_styles.dart';

/// Shared top bar supporting both tab-shell headers and stack screen headers.
class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final bool showHubBadge;
  final int unreadNotificationCount;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onProfileTap;
  final VoidCallback? onMoreTap;
  final List<Widget>? trailingActions;

  const AppTopBar({
    super.key,
    required this.title,
    this.showBackButton = false,
    this.showHubBadge = false,
    this.unreadNotificationCount = 0,
    this.onNotificationsTap,
    this.onProfileTap,
    this.onMoreTap,
    this.trailingActions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.92),
        border: Border(
          bottom: BorderSide(
            color: AppColors.white.withValues(alpha: 0.04),
          ),
        ),
      ),
      child: Row(
        children: [
          if (showBackButton) ...[
            IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 20,
                color: AppColors.onSurface,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            ),
            const SizedBox(width: AppSpacing.xs),
          ] else if (showHubBadge) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: const Icon(
                Icons.hub_outlined,
                size: 18,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.headlineSm(),
            ),
          ),
          ...?trailingActions,
          if (onNotificationsTap != null)
            _NotificationBellButton(
              unreadCount: unreadNotificationCount,
              onTap: onNotificationsTap!,
            ),
          if (onMoreTap != null)
            IconButton(
              onPressed: onMoreTap,
              icon: const Icon(
                Icons.more_vert,
                size: 20,
                color: AppColors.onSurfaceVariant,
              ),
              constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            ),
          if (onProfileTap != null) ...[
            const SizedBox(width: AppSpacing.xs),
            InkWell(
              customBorder: const CircleBorder(),
              onTap: onProfileTap,
              child: Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person,
                  size: 18,
                  color: AppColors.onPrimary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _NotificationBellButton extends StatelessWidget {
  final int unreadCount;
  final VoidCallback onTap;

  const _NotificationBellButton({
    required this.unreadCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: onTap,
          icon: const Icon(
            Icons.notifications_none_outlined,
            size: 22,
            color: AppColors.onSurfaceVariant,
          ),
          constraints: const BoxConstraints(minWidth: 42, minHeight: 42),
        ),
        if (unreadCount > 0)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.tertiary,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}
