import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

/// Feature benefit card displayed on the Onboarding screen.
class OnboardingFeatureCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String tag;
  final String description;
  final Widget footer;
  final bool isLiveTag;

  const OnboardingFeatureCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.tag,
    required this.description,
    required this.footer,
    this.isLiveTag = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(
          color: AppColors.primaryWhite.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelLg(),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: isLiveTag
                                ? AppColors.tertiaryContainer.withValues(
                                    alpha: 0.2,
                                  )
                                : AppColors.surfaceContainerLowest,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusDefault,
                            ),
                          ),
                          child: Text(
                            tag,
                            style: AppTextStyles.dataMono(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: isLiveTag
                                  ? AppColors.tertiary
                                  : AppColors.outline,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      description,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ).copyWith(height: 1.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          footer,
        ],
      ),
    );
  }
}
