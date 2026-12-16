import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

class EmptyStateSegmentBar extends StatelessWidget {
  final int activeTab;
  final ValueChanged<int> onSelectTab;

  const EmptyStateSegmentBar({
    super.key,
    required this.activeTab,
    required this.onSelectTab,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        children: [
          Expanded(
            child: EmptyStateSegmentButton(
              icon: Icons.group_outlined,
              label: 'Empty Members',
              isSelected: activeTab == 0,
              onTap: () => onSelectTab(0),
            ),
          ),
          Expanded(
            child: EmptyStateSegmentButton(
              icon: Icons.mark_email_read_outlined,
              label: 'Empty Invites',
              isSelected: activeTab == 1,
              onTap: () => onSelectTab(1),
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyStateSegmentButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const EmptyStateSegmentButton({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fg = isSelected ? AppColors.onSurface : AppColors.outline;
    return Material(
      color: isSelected
          ? AppColors.surfaceContainerHigh
          : AppColors.transparent,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: fg),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelMd(color: fg),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
