import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_text_styles.dart';

class SearchTextFieldAddProjectMember extends StatefulWidget {
  String searchQuery;
  final TextEditingController searchController;
  SearchTextFieldAddProjectMember({
    super.key,
    required this.searchQuery,
    required this.searchController,
  });

  @override
  State<SearchTextFieldAddProjectMember> createState() =>
      _SearchTextFieldAddProjectMemberState();
}

class _SearchTextFieldAddProjectMemberState
    extends State<SearchTextFieldAddProjectMember> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.searchController,
      onChanged: (value) => setState(() => widget.searchQuery = value),
      style: AppTextStyles.bodyMd(),
      decoration: InputDecoration(
        hintText: 'Search company members by name or email...',
        hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
        filled: true,
        fillColor: AppColors.surfaceContainer,
        prefixIcon: const Icon(
          Icons.search,
          size: 20,
          color: AppColors.outline,
        ),
        suffixIcon: widget.searchQuery.isNotEmpty
            ? IconButton(
                onPressed: () {
                  widget.searchController.clear();
                  setState(() => widget.searchQuery = '');
                },
                icon: const Icon(
                  Icons.close,
                  size: 18,
                  color: AppColors.outline,
                ),
              )
            : null,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
