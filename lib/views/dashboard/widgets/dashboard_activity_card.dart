import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/dashboard_models.dart';

/// Recent activity log container displayed at the bottom of Home Dashboard.
class DashboardActivityCard extends StatelessWidget {
  final List<DashboardActivityItem> items;

  const DashboardActivityCard({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: List.generate(items.length, (index) {
          final item = items[index];
          return Padding(
            padding: EdgeInsets.only(
              bottom: index < items.length - 1 ? AppSpacing.md : 0,
            ),
            child: _ActivityRow(item: item),
          );
        }),
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final DashboardActivityItem item;

  const _ActivityRow({required this.item});

  @override
  Widget build(BuildContext context) {
    final badgeBg = item.isPositive
        ? AppColors.tertiaryContainer.withValues(alpha: 0.2)
        : AppColors.primaryContainer.withValues(alpha: 0.2);
    final iconColor = item.isPositive ? AppColors.tertiary : AppColors.primary;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          margin: const EdgeInsets.only(top: 2),
          decoration: BoxDecoration(
            color: badgeBg,
            shape: BoxShape.circle,
          ),
          child: Icon(item.icon, size: 16, color: iconColor),
        ),
        const SizedBox(width: AppSpacing.sm + 2),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: AppTextStyles.bodySm(color: AppColors.onSurface),
                  children: [
                    TextSpan(
                      text: item.actorName,
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurface,
                      ).copyWith(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(text: ' ${item.actionVerb} '),
                    TextSpan(
                      text: item.targetName,
                      style: item.isPositive
                          ? AppTextStyles.dataMono(
                              fontSize: 12,
                              color: AppColors.primary,
                            )
                          : AppTextStyles.bodySm(
                              color: AppColors.secondary,
                            ).copyWith(fontWeight: FontWeight.w600),
                    ),
                    if (item.trailingText.isNotEmpty)
                      TextSpan(text: ' ${item.trailingText}'),
                  ],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.timeAgo,
                style: AppTextStyles.dataMono(
                  fontSize: 10.5,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
