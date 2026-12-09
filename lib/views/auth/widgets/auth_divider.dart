import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';

/// Horizontal divider with centered uppercase label.
class AuthDivider extends StatelessWidget {
  final String label;

  const AuthDivider({super.key, this.label = 'OR CONTINUE WITH'});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Divider(
            color: AppColors.surfaceContainerHighest,
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            label,
            style: AppTextStyles.labelSm(color: AppColors.outline).copyWith(
              letterSpacing: 1.0,
            ),
          ),
        ),
        const Expanded(
          child: Divider(
            color: AppColors.surfaceContainerHighest,
            thickness: 1,
          ),
        ),
      ],
    );
  }
}
