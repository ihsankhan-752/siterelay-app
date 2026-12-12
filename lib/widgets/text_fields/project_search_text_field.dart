import 'package:flutter/material.dart';
import 'package:siterelay/controllers/project_controller.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_text_styles.dart';

class ProjectSearchTextField extends StatelessWidget {
  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final ProjectController projectController;
  const ProjectSearchTextField({
    super.key,
    required this.searchController,
    required this.searchFocusNode,
    required this.projectController,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: searchController,
      focusNode: searchFocusNode,
      onChanged: projectController.setSearchQuery,
      style: AppTextStyles.bodyMd(),
      decoration: InputDecoration(
        hintText: 'Search projects by name, tag or manager...',
        hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
        filled: true,
        fillColor: AppColors.surfaceContainer,
        prefixIcon: const Icon(
          Icons.search,
          size: 20,
          color: AppColors.outline,
        ),
        suffixIcon: projectController.searchQuery.isNotEmpty
            ? IconButton(
                onPressed: () {
                  searchController.clear();
                  projectController.setSearchQuery('');
                },
                icon: const Icon(
                  Icons.close,
                  size: 18,
                  color: AppColors.outline,
                ),
              )
            : const Icon(
                Icons.keyboard_outlined,
                size: 18,
                color: AppColors.outlineVariant,
              ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          borderSide: BorderSide(
            color: AppColors.primary.withValues(alpha: 0.4),
          ),
        ),
      ),
    );
  }
}
