import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

/// Team sync pulse banner at the bottom of the Onboarding feature stack.
class OnboardingTeamSyncBanner extends StatelessWidget {
  const OnboardingTeamSyncBanner({super.key});

  static const _avatars = [
    (0.0, AppColors.surfaceContainerHigh, AppColors.onSurface, 'JD'),
    (18.0, AppColors.primaryContainer, AppColors.onPrimary, 'SK'),
    (36.0, AppColors.secondaryContainer, AppColors.onSecondaryContainer, '+5'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            height: 24,
            child: Stack(
              children: _avatars
                  .map(
                    (item) => Positioned(
                      left: item.$1,
                      child: Container(
                        width: 24,
                        height: 24,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: item.$2,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.surface,
                            width: 2,
                          ),
                        ),
                        child: Text(
                          item.$4,
                          style: AppTextStyles.labelSm(color: item.$3).copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
                children: [
                  const TextSpan(text: 'Team sync active in '),
                  TextSpan(
                    text: '#us-east',
                    style: AppTextStyles.dataMono(
                      fontSize: 12,
                      color: AppColors.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Icon(
            Icons.cell_tower,
            color: AppColors.tertiary,
            size: 18,
          ),
        ],
      ),
    );
  }
}
