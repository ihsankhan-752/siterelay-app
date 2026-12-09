import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';

/// Custom styled "Remember me" checkbox matching the Login HTML design.
class RememberMeCheckbox extends StatelessWidget {
  final bool value;
  final VoidCallback onToggle;

  const RememberMeCheckbox({
    super.key,
    required this.value,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      onTap: onToggle,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: AppSpacing.motionFast,
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: value
                    ? AppColors.primaryContainer
                    : AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: value
                  ? const Icon(
                      Icons.check,
                      size: 14,
                      color: AppColors.onPrimaryContainer,
                    )
                  : null,
            ),
            const SizedBox(width: 10),
            Text(
              'Remember me',
              style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
