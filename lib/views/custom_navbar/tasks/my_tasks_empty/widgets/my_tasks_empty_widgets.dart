import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../widgets/badges/telemetry_status_pill.dart';
import '../../../../../widgets/buttons/primary_button.dart';
import '../../../../../widgets/buttons/secondary_button.dart';

class MyTasksEmptyHeroCard extends StatelessWidget {
  final String companyName;
  final VoidCallback onExploreProjects;
  final VoidCallback onViewCompleted;

  const MyTasksEmptyHeroCard({
    super.key,
    required this.companyName,
    required this.onExploreProjects,
    required this.onViewCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          const TelemetryStatusPill(
            label: 'Sprint 42: All personal milestones closed',
            dotColor: AppColors.tertiary,
            textColor: AppColors.tertiary,
            backgroundColor: AppColors.surfaceContainer,
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            width: 112,
            height: 112,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 112,
                  height: 112,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                      colors: [
                        AppColors.secondaryContainer.withValues(alpha: 0.3),
                        AppColors.tertiaryContainer.withValues(alpha: 0.2),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 96,
                  height: 96,
                  decoration: const BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.verified_user_outlined,
                    size: 46,
                    color: AppColors.primary,
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: AppColors.tertiaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.verified,
                      size: 18,
                      color: AppColors.onTertiaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text('You\'re All Clear!', style: AppTextStyles.headlineMd()),
          const SizedBox(height: AppSpacing.xs),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 280),
            child: Text(
              'No tasks are currently assigned to you in $companyName. Enjoy the breathing room, or explore team projects to pick up new work items.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          PrimaryButton(
            title: 'Explore Projects',
            leadingIcon: Icons.explore_outlined,
            height: AppSpacing.inputHeight,
            onPressed: onExploreProjects,
          ),
          const SizedBox(height: AppSpacing.sm),
          SecondaryButton(
            title: 'View Completed Tasks',
            backgroundColor: AppColors.surfaceContainer,
            foregroundColor: AppColors.onSurface,
            leading: const Icon(
              Icons.history,
              size: 20,
              color: AppColors.outline,
            ),
            onPressed: onViewCompleted,
          ),
        ],
      ),
    );
  }
}

class AvailableWorkspaceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String unassignedLabel;
  final IconData clusterIcon;
  final String clusterLabel;
  final VoidCallback onViewBoard;

  const AvailableWorkspaceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.unassignedLabel,
    required this.clusterIcon,
    required this.clusterLabel,
    required this.onViewBoard,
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
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Icon(icon, size: 22, color: AppColors.primary),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.headlineSm().copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: AppColors.tertiary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          unassignedLabel,
                          style: AppTextStyles.dataMono(
                            fontSize: 11,
                            color: AppColors.tertiary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(clusterIcon, size: 16, color: AppColors.outline),
                    const SizedBox(width: 6),
                    Text(
                      clusterLabel,
                      style: AppTextStyles.labelSm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: onViewBoard,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondaryContainer,
                    foregroundColor: AppColors.onSecondaryContainer,
                    elevation: 0,
                    minimumSize: const Size(0, 36),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View Board',
                        style: AppTextStyles.labelMd(
                          color: AppColors.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(width: 3),
                      const Icon(Icons.chevron_right, size: 16),
                    ],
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
