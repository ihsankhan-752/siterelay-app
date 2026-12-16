import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/company_model.dart';

Future<bool> showCompanyDangerConfirmDialog(
  BuildContext context, {
  required CompanyModel company,
  required bool isDelete,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: AppColors.surfaceContainer,
      title: Text(
        isDelete ? 'Delete Company?' : 'Archive Workspace?',
        style: AppTextStyles.headlineSm(),
      ),
      content: Text(
        isDelete
            ? 'Owner verification required: Permanently delete ${company.name}?'
            : 'Archiving ${company.name} halts all monitoring workers.',
        style: AppTextStyles.bodyMd(color: AppColors.onSurfaceVariant),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(
            isDelete ? 'Delete' : 'Archive',
            style: AppTextStyles.labelLg(color: AppColors.errorSoft),
          ),
        ),
      ],
    ),
  );
  return confirmed == true;
}

class EditCompanyIdentityHeaderCard extends StatelessWidget {
  final CompanyModel company;
  final bool hasCustomLogo;
  final VoidCallback onToggleLogo;
  final VoidCallback onSelectLogo;
  final VoidCallback onRemoveLogo;

  const EditCompanyIdentityHeaderCard({
    super.key,
    required this.company,
    required this.hasCustomLogo,
    required this.onToggleLogo,
    required this.onSelectLogo,
    required this.onRemoveLogo,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Row(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 76,
                    height: 76,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: hasCustomLogo
                          ? AppColors.primaryContainer
                          : AppColors.secondaryContainer,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
                    ),
                    child: hasCustomLogo
                        ? const Icon(
                            Icons.hub,
                            size: 36,
                            color: AppColors.onPrimaryContainer,
                          )
                        : Text(
                            company.initials,
                            style: AppTextStyles.headlineMd(
                              color: AppColors.onSecondaryContainer,
                            ).copyWith(fontWeight: FontWeight.w700),
                          ),
                  ),
                  Positioned(
                    right: -4,
                    bottom: -4,
                    child: Material(
                      color: AppColors.primary,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: onToggleLogo,
                        child: const SizedBox(
                          width: 28,
                          height: 28,
                          child: Icon(
                            Icons.photo_camera_outlined,
                            size: 15,
                            color: AppColors.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            company.shortName,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.headlineSm(),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.verified,
                          size: 17,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                    Text(
                      'Global production clusters',
                      style: AppTextStyles.bodySm(),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        LogoMiniAction(
                          icon: Icons.upload,
                          label: 'Change',
                          onTap: onSelectLogo,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        LogoMiniAction(
                          icon: Icons.delete_outline,
                          label: 'Remove',
                          isMuted: true,
                          onTap: onRemoveLogo,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.tertiary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'WORKSPACE STATUS: ${company.status.name.toUpperCase()}',
                        style: AppTextStyles.labelSm(color: AppColors.onSurface),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull,
                      ),
                    ),
                    child: Text(
                      company.planLabel,
                      style: AppTextStyles.labelSm(color: AppColors.primary),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: TelemetryMiniTile(
                      label: 'Created Date',
                      value: company.establishedDate,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: TelemetryMiniTile(
                      label: 'SRE Seats In Use',
                      value: company.seatsLabel,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class LogoMiniAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isMuted;
  final VoidCallback onTap;

  const LogoMiniAction({
    super.key,
    required this.icon,
    required this.label,
    this.isMuted = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fg = isMuted ? AppColors.outline : AppColors.onSurface;
    return Material(
      color: isMuted
          ? AppColors.surfaceContainerLow
          : AppColors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 14, color: fg),
              const SizedBox(width: 4),
              Text(label, style: AppTextStyles.labelMd(color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}

class TelemetryMiniTile extends StatelessWidget {
  final String label;
  final String value;

  const TelemetryMiniTile({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.bodySm()),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.dataMono(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
