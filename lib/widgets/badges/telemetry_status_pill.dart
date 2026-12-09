import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_text_styles.dart';

/// Reusable pill badge with an optional pulsing telemetry dot.
class TelemetryStatusPill extends StatelessWidget {
  final String label;
  final Color dotColor;
  final Color textColor;
  final Color backgroundColor;
  final Color? borderColor;
  final bool useMonospace;
  final EdgeInsetsGeometry padding;

  const TelemetryStatusPill({
    super.key,
    required this.label,
    this.dotColor = AppColors.tertiary,
    this.textColor = AppColors.onSurfaceVariant,
    this.backgroundColor = AppColors.surfaceContainerHigh,
    this.borderColor,
    this.useMonospace = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            label,
            style: useMonospace
                ? AppTextStyles.dataMono(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                    letterSpacing: 0.8,
                  )
                : AppTextStyles.labelSm(color: textColor),
          ),
        ],
      ),
    );
  }
}
