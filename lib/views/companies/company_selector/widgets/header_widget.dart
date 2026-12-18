import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

class HeaderWidget extends StatelessWidget {
  final TextEditingController searchController;
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;

  const HeaderWidget({
    super.key,
    required this.searchController,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.onClearSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Switch Company', style: AppTextStyles.headlineMd()),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Select a workspace to continue managing your projects.',
          style: AppTextStyles.bodySm(),
        ),
        const SizedBox(height: AppSpacing.lg),
        TextField(
          controller: searchController,
          onChanged: onSearchChanged,
          style: AppTextStyles.bodyMd(),
          decoration: InputDecoration(
            hintText: 'Search companies...',
            filled: true,
            fillColor: AppColors.surfaceContainerLow,
            prefixIcon: const Icon(Icons.search, size: 20),
            suffixIcon: searchQuery.isNotEmpty
                ? IconButton(
                    onPressed: onClearSearch,
                    icon: const Icon(Icons.close, size: 18),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
