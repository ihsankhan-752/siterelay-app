import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/membership_model.dart';
import 'company_list_items.dart';
import 'empty_state_widget.dart';

class CompanyYourSpaceWidget extends StatelessWidget {
  final List<MembershipModel> memberships;
  final bool isLoading;
  final bool hasCompanies;
  final String? errorMessage;
  final String searchQuery;
  final String? activeCompanyId;
  final VoidCallback onRetry;
  final ValueChanged<String> onCompanySelected;

  const CompanyYourSpaceWidget({
    super.key,
    required this.memberships,
    required this.isLoading,
    required this.hasCompanies,
    required this.errorMessage,
    required this.searchQuery,
    required this.activeCompanyId,
    required this.onRetry,
    required this.onCompanySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'YOUR WORKSPACES',
              style: AppTextStyles.headlineMd().copyWith(fontSize: 16),
            ),
            Text(
              '${memberships.length}',
              style: AppTextStyles.labelSm(color: AppColors.primary),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.lg),

        if (isLoading && !hasCompanies)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (errorMessage != null && !hasCompanies)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Column(
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 36,
                  color: Colors.redAccent,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  errorMessage!,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySm(),
                ),
                const SizedBox(height: AppSpacing.md),
                TextButton(onPressed: onRetry, child: const Text('Try Again')),
              ],
            ),
          )
        else if (!hasCompanies)
          emptyStateWidget(
            icon: Icons.business_outlined,
            title: 'No Workspaces Yet',
            description: 'Create your first company to get started.',
          )
        else if (memberships.isEmpty)
          emptyStateWidget(
            icon: Icons.search_off,
            title: 'No Workspaces Found',
            description: 'No results found for "$searchQuery".',
          )
        else
          ...memberships.map(
            (membership) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: CompanyCardWidget(
                membership: membership,
                isSelected: membership.company.id == activeCompanyId,
                onTap: () => onCompanySelected(membership.company.id),
              ),
            ),
          ),
      ],
    );
  }
}
