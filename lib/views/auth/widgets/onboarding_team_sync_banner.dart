import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';

/// Team sync pulse banner at the bottom of the Onboarding feature stack.
class OnboardingTeamSyncBanner extends StatelessWidget {
  const OnboardingTeamSyncBanner({super.key});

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
          const SizedBox(
            width: 60,
            height: 24,
            child: Stack(
              children: [
                _StackedAvatarBadge(
                  leftOffset: 0,
                  backgroundColor: AppColors.surfaceContainerHigh,
                  textColor: AppColors.onSurface,
                  label: 'JD',
                ),
                _StackedAvatarBadge(
                  leftOffset: 18,
                  backgroundColor: AppColors.primaryContainer,
                  textColor: AppColors.onPrimary,
                  label: 'SK',
                ),
                _StackedAvatarBadge(
                  leftOffset: 36,
                  backgroundColor: AppColors.secondaryContainer,
                  textColor: AppColors.onSecondaryContainer,
                  label: '+5',
                ),
              ],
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

class _StackedAvatarBadge extends StatelessWidget {
  final double leftOffset;
  final Color backgroundColor;
  final Color textColor;
  final String label;

  const _StackedAvatarBadge({
    required this.leftOffset,
    required this.backgroundColor,
    required this.textColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: leftOffset,
      child: Container(
        width: 24,
        height: 24,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.surface, width: 2),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelSm(color: textColor).copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
