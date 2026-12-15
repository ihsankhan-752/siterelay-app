import 'package:flutter/material.dart';

import '../../../../../../constants/app_colors.dart';
import '../../../../../../constants/app_spacing.dart';
import '../../../../../../constants/app_text_styles.dart';

class CreateProjectDropzoneWidget extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;

  const CreateProjectDropzoneWidget({
    super.key,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainer,
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        onTap: onTap,
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xl,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.6)
                      : AppColors.transparent,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Icon(
                      isSelected
                          ? Icons.check_circle_outline
                          : Icons.add_photo_alternate_outlined,
                      size: 26,
                      color: isSelected
                          ? AppColors.onPrimary
                          : AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    isSelected
                        ? 'Telemetry Cover Selected'
                        : 'Upload Project Icon / Banner',
                    style: AppTextStyles.labelLg(),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'SVG, PNG or JPG (max 2MB) • 16:9 or square recommended',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySm(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest.withValues(
                    alpha: 0.8,
                  ),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Text(
                  isSelected ? 'Attached' : 'Optional',
                  style: AppTextStyles.labelSm(
                    color: isSelected
                        ? AppColors.tertiary
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
