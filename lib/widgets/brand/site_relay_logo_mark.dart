import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_spacing.dart';

/// Hexagonal SiteRelay emblem with soft ambient glow halo.
class SiteRelayLogoMark extends StatelessWidget {
  final double size;
  final double containerPadding;
  final bool showContainer;

  const SiteRelayLogoMark({
    super.key,
    this.size = 36,
    this.containerPadding = 0,
    this.showContainer = false,
  });

  @override
  Widget build(BuildContext context) {
    final logoImage = Image.asset(
      'assets/images/logo.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => Icon(
        Icons.hexagon_outlined,
        color: AppColors.primary,
        size: size * 0.72,
      ),
    );

    if (!showContainer) {
      return Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size * 1.15,
            height: size * 1.15,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryContainer.withValues(alpha: 0.28),
                  blurRadius: 16,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
          logoImage,
        ],
      );
    }

    return Container(
      width: size + containerPadding * 2,
      height: size + containerPadding * 2,
      padding: EdgeInsets.all(containerPadding),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryContainer.withValues(alpha: 0.25),
            blurRadius: 28,
            spreadRadius: 4,
          ),
        ],
      ),
      child: logoImage,
    );
  }
}
