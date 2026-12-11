import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';

/// Tenant switcher bar, live status pill, greeting, and sprint badge.
class DashboardTenantHeader extends StatelessWidget {
  final String companyName;
  final String companyInitials;
  final String userFirstName;
  final VoidCallback onCompanyTap;

  const DashboardTenantHeader({
    super.key,
    required this.companyName,
    required this.companyInitials,
    required this.userFirstName,
    required this.onCompanyTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Material(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                onTap: onCompanyTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: 6,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer.withValues(
                            alpha: 0.2,
                          ),
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusLg,
                          ),
                        ),
                        child: Text(
                          companyInitials,
                          style: AppTextStyles.dataMono(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        companyName,
                        style: AppTextStyles.labelLg(),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.expand_more,
                        size: 18,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const TelemetryStatusPill(
              label: 'RELAY STABLE',
              dotColor: AppColors.tertiary,
              textColor: AppColors.tertiary,
              backgroundColor: AppColors.surfaceContainer,
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'WEDNESDAY, OCT 24',
                    style: AppTextStyles.labelSm(
                      color: AppColors.onSurfaceVariant,
                    ).copyWith(letterSpacing: 0.8),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Good morning, $userFirstName ✨',
                    style: AppTextStyles.headlineMd(),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: Text(
                'Sprint 42',
                style: AppTextStyles.dataMono(
                  fontSize: 10.5,
                  color: AppColors.secondary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
