import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/company_model.dart';

/// Two-column Bento metrics grid for Company Overview.
class CompanyMetricsGrid extends StatelessWidget {
  final CompanyModel company;

  const CompanyMetricsGrid({super.key, required this.company});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CompanyMetricCard(
            icon: Icons.group_outlined,
            iconColor: AppColors.primary,
            badgeText: '+${company.invitedCount} invited',
            badgeColor: AppColors.secondary,
            value: '${company.memberCount}',
            label: 'Total Members',
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: CompanyMetricCard(
            icon: Icons.space_dashboard_outlined,
            iconColor: AppColors.tertiary,
            badgeText: '${company.activeProjectCount} active',
            badgeColor: AppColors.tertiary,
            value: '${company.projectCount}',
            label: 'Total Projects',
          ),
        ),
      ],
    );
  }
}

class CompanyMetricCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String badgeText;
  final Color badgeColor;
  final String value;
  final String label;

  const CompanyMetricCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.badgeText,
    required this.badgeColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Icon(icon, size: 18, color: iconColor),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
                ),
                child: Text(
                  badgeText,
                  style: AppTextStyles.labelSm(color: badgeColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            value,
            style: AppTextStyles.headlineMd().copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
