import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/company_model.dart';

/// Horizontal scrollable role filter chips for Company Members.
class MemberRoleFilterRow extends StatelessWidget {
  final MemberRoleFilter activeFilter;
  final int Function(MemberRoleFilter filter) countForFilter;
  final ValueChanged<MemberRoleFilter> onFilterChanged;

  const MemberRoleFilterRow({
    super.key,
    required this.activeFilter,
    required this.countForFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    const items = [
      (MemberRoleFilter.all, 'All'),
      (MemberRoleFilter.owner, 'Owners'),
      (MemberRoleFilter.admin, 'Admins'),
      (MemberRoleFilter.member, 'Members'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: items.map((entry) {
          final isSelected = activeFilter == entry.$1;
          final count = countForFilter(entry.$1);
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs + 2),
            child: MemberRoleFilterChip(
              label: entry.$2,
              count: count,
              isSelected: isSelected,
              onTap: () => onFilterChanged(entry.$1),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class MemberRoleFilterChip extends StatelessWidget {
  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  const MemberRoleFilterChip({
    super.key,
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isSelected ? AppColors.primary : AppColors.surfaceContainerHigh;
    final fg = isSelected ? AppColors.onPrimary : AppColors.onSurfaceVariant;
    final countColor = isSelected
        ? AppColors.onPrimary.withValues(alpha: 0.8)
        : AppColors.onSurfaceVariant.withValues(alpha: 0.7);

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: 7,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: AppTextStyles.labelMd(color: fg)),
              const SizedBox(width: 4),
              Text(
                '($count)',
                style: AppTextStyles.dataMono(
                  fontSize: 10,
                  color: countColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
