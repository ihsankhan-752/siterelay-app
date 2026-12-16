import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';

class SupportAgentAvatarStrip extends StatelessWidget {
  const SupportAgentAvatarStrip({super.key});

  @override
  Widget build(BuildContext context) {
    const badges = [
      ('SR', AppColors.surfaceContainerHigh, AppColors.onSurfaceVariant),
      ('JD', AppColors.primaryContainer, AppColors.onPrimaryContainer),
      ('AI', Color(0x334AE176), AppColors.tertiary),
    ];

    return Row(
      children: badges.map((b) {
        return Container(
          width: 24,
          height: 24,
          margin: const EdgeInsets.only(right: 4),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: b.$2,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.surfaceContainer, width: 1.5),
          ),
          child: Text(
            b.$1,
            style: AppTextStyles.labelSm(color: b.$3).copyWith(fontSize: 9),
          ),
        );
      }).toList(),
    );
  }
}

class DeveloperRunbooksTile extends StatelessWidget {
  final VoidCallback onTap;

  const DeveloperRunbooksTile({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              const Icon(
                Icons.menu_book_outlined,
                size: 20,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Developer Runbooks', style: AppTextStyles.labelLg()),
                    Text(
                      'CLI setup, API keys & webhooks',
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.open_in_new,
                size: 18,
                color: AppColors.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
