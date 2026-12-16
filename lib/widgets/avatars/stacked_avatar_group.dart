import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import 'avatar_chip.dart';

/// Reusable overlapping team initials avatar stack used in project cards.
class StackedAvatarGroup extends StatelessWidget {
  final List<String> initials;
  final String? extraBadge;
  final double avatarSize;
  final Color ringColor;

  const StackedAvatarGroup({
    super.key,
    required this.initials,
    this.extraBadge,
    this.avatarSize = 28,
    this.ringColor = AppColors.surfaceContainer,
  });

  @override
  Widget build(BuildContext context) {
    final items = <String>[
      ...initials,
      if (extraBadge != null && extraBadge!.isNotEmpty) extraBadge!,
    ];

    final step = avatarSize * 0.72;
    final totalWidth = items.isEmpty
        ? 0.0
        : avatarSize + (items.length - 1) * step;

    return SizedBox(
      width: totalWidth,
      height: avatarSize,
      child: Stack(
        children: List.generate(items.length, (index) {
          final isExtra = extraBadge != null && index == items.length - 1;
          return AvatarChip(
            left: index * step,
            size: avatarSize,
            label: items[index],
            ringColor: ringColor,
            backgroundColor: _chipBackground(index, isExtra),
            textColor: _chipForeground(index, isExtra),
          );
        }),
      ),
    );
  }

  Color _chipBackground(int index, bool isExtra) {
    if (isExtra) return AppColors.surfaceBright;
    switch (index % 3) {
      case 0:
        return AppColors.surfaceContainerHighest;
      case 1:
        return AppColors.surfaceBright;
      default:
        return AppColors.secondaryContainer;
    }
  }

  Color _chipForeground(int index, bool isExtra) {
    if (isExtra) return AppColors.onSurfaceVariant;
    if (index % 3 == 2) return AppColors.onSecondaryContainer;
    return AppColors.onSurface;
  }
}
