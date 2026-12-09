import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';

/// Toggle switch row inside Notification Preferences sections.
class NotificationPreferenceTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool isCritical;
  final String? badgeLabel;

  const NotificationPreferenceTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.isCritical = false,
    this.badgeLabel,
  });

  @override
  Widget build(BuildContext context) {
    final iconBg = isCritical
        ? AppColors.errorContainer.withValues(alpha: 0.4)
        : AppColors.surfaceContainerHigh;
    final iconColor = isCritical
        ? AppColors.errorSoft
        : (value ? AppColors.primary : AppColors.onSurfaceVariant);

    return InkWell(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: Icon(icon, size: 20, color: iconColor),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.labelLg(),
                      ),
                      if (badgeLabel != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.errorSoft.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusDefault,
                            ),
                          ),
                          child: Text(
                            badgeLabel!,
                            style: AppTextStyles.labelSm(
                              color: AppColors.errorSoft,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySm(
                      color: AppColors.onSurfaceVariant,
                    ).copyWith(height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Switch.adaptive(
              value: value,
              onChanged: onChanged,
              activeThumbColor: AppColors.onSurface,
              activeTrackColor: AppColors.primaryContainer,
              inactiveThumbColor: AppColors.onSurface,
              inactiveTrackColor: AppColors.surfaceBright,
            ),
          ],
        ),
      ),
    );
  }
}
