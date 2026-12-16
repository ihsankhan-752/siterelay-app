import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

class UpdatedProgressSliderTile extends StatelessWidget {
  final int originalPercent;
  final int updatedPercent;
  final ValueChanged<int> onChanged;

  const UpdatedProgressSliderTile({
    super.key,
    required this.originalPercent,
    required this.updatedPercent,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Updated Progress',
                style: AppTextStyles.labelMd(color: AppColors.onSurface)
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '$updatedPercent%',
                    style: AppTextStyles.dataMono(
                      fontSize: 18,
                      color: AppColors.tertiary,
                    ).copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '(was $originalPercent%)',
                    style: AppTextStyles.labelSm(color: AppColors.outline),
                  ),
                ],
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.tertiary,
              inactiveTrackColor: AppColors.surfaceContainerHighest,
              thumbColor: AppColors.tertiary,
            ),
            child: Slider(
              value: updatedPercent.toDouble(),
              min: 0,
              max: 100,
              divisions: 100,
              onChanged: (v) => onChanged(v.round()),
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            child: LinearProgressIndicator(
              value: updatedPercent / 100.0,
              minHeight: 8,
              backgroundColor: AppColors.surfaceContainerHighest,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.tertiary),
            ),
          ),
        ],
      ),
    );
  }
}
