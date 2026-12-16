import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

/// 2x2 Checkbox grid for flagging report sections on `siterelay_request_revision`.
class RevisionFlaggedSectionGrid extends StatelessWidget {
  final List<String> allSections;
  final Set<String> selectedSections;
  final ValueChanged<String> onToggleSection;

  const RevisionFlaggedSectionGrid({
    super.key,
    required this.allSections,
    required this.selectedSections,
    required this.onToggleSection,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: AppSpacing.sm,
      mainAxisSpacing: AppSpacing.sm,
      childAspectRatio: 2.9,
      children: allSections.map((section) {
        final isSelected = selectedSections.contains(section);
        return Material(
          color: isSelected
              ? AppColors.warning.withValues(alpha: 0.14)
              : AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: () => onToggleSection(section),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                border: Border.all(
                  color: isSelected
                      ? AppColors.warning.withValues(alpha: 0.5)
                      : AppColors.transparent,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isSelected
                        ? Icons.check_box
                        : Icons.check_box_outline_blank,
                    size: 19,
                    color: isSelected ? AppColors.warning : AppColors.outline,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      section,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySm(color: AppColors.onSurface),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Selectable quick-reason chips on `siterelay_request_revision`.
class RevisionReasonChipRow extends StatelessWidget {
  final List<String> reasons;
  final String selectedReason;
  final ValueChanged<String> onSelected;

  const RevisionReasonChipRow({
    super.key,
    required this.reasons,
    required this.selectedReason,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: reasons.map((reason) {
        final isSelected = selectedReason == reason;
        return ChoiceChip(
          label: Text(
            reason,
            style: AppTextStyles.labelSm(
              color: isSelected
                  ? AppColors.warning
                  : AppColors.onSurfaceVariant,
            ).copyWith(
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          selected: isSelected,
          showCheckmark: false,
          backgroundColor: AppColors.surfaceContainer,
          selectedColor: AppColors.warning.withValues(alpha: 0.2),
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          ),
          onSelected: (_) => onSelected(reason),
        );
      }).toList(),
    );
  }
}
