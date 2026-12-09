import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';

/// Step indicator dots shared across Welcome and Onboarding screens.
class CarouselDotsIndicator extends StatelessWidget {
  final int count;
  final int activeIndex;

  const CarouselDotsIndicator({
    super.key,
    this.count = 3,
    this.activeIndex = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) => _CarouselDotItem(isActive: index == activeIndex),
      ),
    );
  }
}

class _CarouselDotItem extends StatelessWidget {
  final bool isActive;

  const _CarouselDotItem({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppSpacing.motionStandard,
      curve: AppSpacing.curveStandard,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      width: isActive ? 24 : 6,
      height: 5,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : AppColors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
    );
  }
}
