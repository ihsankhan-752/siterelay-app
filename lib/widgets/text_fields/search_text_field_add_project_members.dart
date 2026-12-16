import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_text_styles.dart';

class SearchTextFieldAddProjectMember extends StatelessWidget {
  final String searchQuery;
  final TextEditingController searchController;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const SearchTextFieldAddProjectMember({
    super.key,
    required this.searchQuery,
    required this.searchController,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: searchController,
      onChanged: onChanged,
      style: AppTextStyles.bodyMd(),
      decoration: InputDecoration(
        hintText: 'Filter members by name or email...',
        hintStyle: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
        prefixIcon: const Icon(
          Icons.search,
          color: AppColors.onSurfaceVariant,
          size: 20,
        ),
        suffixIcon: searchQuery.isNotEmpty
            ? IconButton(
                onPressed: onClear,
                icon: const Icon(
                  Icons.close,
                  color: AppColors.onSurfaceVariant,
                  size: 18,
                ),
              )
            : null,
        filled: true,
        fillColor: AppColors.surfaceContainerLowest,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm + 4,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          borderSide: BorderSide(
            color: AppColors.outlineVariant.withValues(alpha: 0.25),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
      ),
    );
  }
}
