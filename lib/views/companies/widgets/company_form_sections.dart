import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';

/// Interactive mock logo upload drop-zone for Create Company.
class CompanyLogoUploadZone extends StatelessWidget {
  final bool hasLogo;
  final VoidCallback onTap;

  const CompanyLogoUploadZone({
    super.key,
    required this.hasLogo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Company Logo', style: AppTextStyles.labelLg()),
            Text(
              'Optional',
              style: AppTextStyles.labelSm(color: AppColors.onSurfaceVariant),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs + 2),
        Material(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Center(
                child: Column(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: hasLogo
                            ? AppColors.tertiaryContainer.withValues(alpha: 0.25)
                            : AppColors.surfaceContainerHighest,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        hasLogo ? Icons.check_circle_outline : Icons.cloud_upload_outlined,
                        size: 24,
                        color: hasLogo ? AppColors.tertiary : AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      hasLogo
                          ? 'company-emblem.png Selected'
                          : 'Upload Company Logo',
                      style: AppTextStyles.labelMd(color: AppColors.onSurface),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hasLogo
                          ? 'Tap to clear or replace mock logo'
                          : 'SVG, PNG or JPG (max. 2MB)',
                      style: AppTextStyles.bodySm(),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                      ),
                      child: Text(
                        'Recommended 256×256px',
                        style: AppTextStyles.labelSm(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Danger Zone card on Edit Company with Archive and Delete confirmation actions.
class CompanyDangerZoneCard extends StatelessWidget {
  final VoidCallback onArchive;
  final VoidCallback onDelete;

  const CompanyDangerZoneCard({
    super.key,
    required this.onArchive,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                size: 20,
                color: AppColors.errorSoft,
              ),
              const SizedBox(width: AppSpacing.xs + 2),
              Text(
                'Danger Zone',
                style: AppTextStyles.headlineSm(color: AppColors.errorSoft),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Archiving halts all monitoring workers and disconnects cluster '
            'ingest pipelines. Only workspace owners may initiate deletion.',
            style: AppTextStyles.bodySm(),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton.icon(
              onPressed: onArchive,
              icon: const Icon(Icons.archive_outlined, size: 18),
              label: const Text('Archive Workspace'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.errorContainer,
                foregroundColor: AppColors.onErrorContainer,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                textStyle: AppTextStyles.labelLg(
                  color: AppColors.onErrorContainer,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton.icon(
              onPressed: onDelete,
              icon: const Icon(Icons.delete_forever_outlined, size: 18),
              label: const Text('Delete Company Permanently'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.surfaceContainer,
                foregroundColor: AppColors.errorSoft,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                textStyle: AppTextStyles.labelLg(color: AppColors.errorSoft),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
