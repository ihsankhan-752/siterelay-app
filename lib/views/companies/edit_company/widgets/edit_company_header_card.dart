import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

class LogoMiniAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isMuted;
  final VoidCallback onTap;

  const LogoMiniAction({
    super.key,
    required this.icon,
    required this.label,
    this.isMuted = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fg = isMuted ? AppColors.outline : AppColors.onSurface;
    return Material(
      color: isMuted
          ? AppColors.surfaceContainerLow
          : AppColors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 14, color: fg),
              const SizedBox(width: 4),
              Text(label, style: AppTextStyles.labelMd(color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}

class TelemetryMiniTile extends StatelessWidget {
  final String label;
  final String value;

  const TelemetryMiniTile({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.bodySm()),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.dataMono(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
