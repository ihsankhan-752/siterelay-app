import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../utils/validators.dart';

/// Four-segment password complexity indicator shown on Registration.
class PasswordStrengthMeter extends StatelessWidget {
  final String password;

  const PasswordStrengthMeter({super.key, required this.password});

  Color _activeColor(int score) {
    if (score <= 1) return AppColors.error;
    if (score == 2) return AppColors.googleYellow;
    if (score == 3) return AppColors.primary;
    return AppColors.tertiary;
  }

  @override
  Widget build(BuildContext context) {
    final result = Validators.evaluatePasswordStrength(password);
    final color = _activeColor(result.score);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Complexity',
                style: AppTextStyles.labelSm(color: AppColors.onSurfaceVariant),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (result.score >= 3) ...[
                    Icon(
                      Icons.verified_outlined,
                      size: 14,
                      color: color,
                    ),
                    const SizedBox(width: 4),
                  ],
                  Text(
                    result.label,
                    style: AppTextStyles.labelSm(color: color),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: List.generate(4, (index) {
              final filled = index < result.score;
              return Expanded(
                child: AnimatedContainer(
                  duration: AppSpacing.motionFast,
                  curve: AppSpacing.curveFast,
                  height: 5,
                  margin: EdgeInsets.only(right: index < 3 ? 6 : 0),
                  decoration: BoxDecoration(
                    color: filled
                        ? color
                        : AppColors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
