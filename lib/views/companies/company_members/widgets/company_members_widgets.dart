import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/company_model.dart';

class CompanyMembersSummaryHeader extends StatelessWidget {
  final CompanyBackEndModel company;
  final int memberCount;

  const CompanyMembersSummaryHeader({
    super.key,
    required this.company,
    required this.memberCount,
  });

  @override
  Widget build(BuildContext context) {
    final companyName = company.name.trim();

    final initials = companyName.isNotEmpty
        ? companyName[0].toUpperCase()
        : '?';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.secondaryContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Text(
              initials,
              style: AppTextStyles.labelLg(color: AppColors.primaryFixed),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  company.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.headlineSm().copyWith(fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  '$memberCount Total Members',
                  style: AppTextStyles.bodySm(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MemberSearchField extends StatelessWidget {
  final TextEditingController controller;
  final bool hasQuery;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const MemberSearchField({
    super.key,
    required this.controller,
    required this.hasQuery,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: AppTextStyles.bodyMd(),
      decoration: InputDecoration(
        hintText: 'Search by name or email...',
        hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
        filled: true,
        fillColor: AppColors.surfaceContainerLow,
        prefixIcon: const Icon(
          Icons.search,
          color: AppColors.outline,
          size: 20,
        ),
        suffixIcon: hasQuery
            ? IconButton(
                onPressed: onClear,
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
          borderSide: BorderSide(
            color: AppColors.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          borderSide: BorderSide(
            color: AppColors.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
      ),
    );
  }
}

class EmptyMembersSearchState extends StatelessWidget {
  final VoidCallback onResetFilters;

  const EmptyMembersSearchState({super.key, required this.onResetFilters});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xxl,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: const Icon(
              Icons.group_off,
              size: 26,
              color: AppColors.outline,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text('No members found', style: AppTextStyles.headlineSm()),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'No company members match your current search or role filter.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.lg),
          TextButton(
            onPressed: onResetFilters,
            child: Text(
              'Reset Filters',
              style: AppTextStyles.labelLg(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
