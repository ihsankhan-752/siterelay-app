import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';

class TaskSearchAndFilterBar extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String searchQuery;
  final int activeFilterCount;
  final ValueChanged<String> onChanged;
  final VoidCallback onClearSearch;
  final VoidCallback onOpenFilters;

  const TaskSearchAndFilterBar({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.searchQuery,
    required this.activeFilterCount,
    required this.onChanged,
    required this.onClearSearch,
    required this.onOpenFilters,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            onChanged: onChanged,
            style: AppTextStyles.bodyMd(),
            decoration: InputDecoration(
              hintText: 'Search tasks by title, code, or tag...',
              hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
              filled: true,
              fillColor: AppColors.surfaceContainerLow,
              prefixIcon: const Icon(
                Icons.search,
                size: 20,
                color: AppColors.onSurfaceVariant,
              ),
              suffixIcon: searchQuery.isNotEmpty
                  ? IconButton(
                      onPressed: onClearSearch,
                      icon: const Icon(
                        Icons.close,
                        size: 18,
                        color: AppColors.outline,
                      ),
                    )
                  : null,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        SizedBox(
          width: 48,
          height: 48,
          child: Material(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              onTap: onOpenFilters,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(
                    Icons.tune,
                    size: 22,
                    color: AppColors.onSurface,
                  ),
                  if (activeFilterCount > 0)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 1,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.primaryContainer,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '$activeFilterCount',
                          style: AppTextStyles.dataMono(
                            fontSize: 9,
                            color: AppColors.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
