import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../models/profile_settings_model.dart';

class PersonalInfoSessionBanner extends StatelessWidget {
  final VoidCallback onEditTap;

  const PersonalInfoSessionBanner({super.key, required this.onEditTap});

  @override
  Widget build(BuildContext context) {
    return Row(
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
              'SRE SESSION • ACTIVE',
              style: AppTextStyles.dataMono(
                fontSize: 11,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        Material(
          color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            onTap: onEditTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.edit_outlined,
                    size: 14,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Edit',
                    style: AppTextStyles.labelMd(color: AppColors.primary),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class PersonalInfoOverviewCard extends StatelessWidget {
  final ProfileSettingsModel profile;
  final ValueChanged<String> onCopied;

  const PersonalInfoOverviewCard({
    super.key,
    required this.profile,
    required this.onCopied,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Text(
                      profile.avatarInitials,
                      style: AppTextStyles.headlineMd(color: AppColors.primary),
                    ),
                  ),
                  Positioned(
                    right: -2,
                    bottom: -2,
                    child: Container(
                      width: 20,
                      height: 20,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Container(
                        width: 11,
                        height: 11,
                        decoration: const BoxDecoration(
                          color: AppColors.tertiary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            profile.fullName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.headlineSm(),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.tertiaryContainer.withValues(
                              alpha: 0.3,
                            ),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.check,
                                size: 12,
                                color: AppColors.tertiary,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                'ACTIVE',
                                style: AppTextStyles.labelSm(
                                  color: AppColors.tertiary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    InkWell(
                      onTap: () {
                        Clipboard.setData(ClipboardData(text: profile.email));
                        onCopied('Email copied to clipboard');
                      },
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              profile.email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.dataMono(
                                fontSize: 12,
                                color: AppColors.secondary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.content_copy,
                            size: 14,
                            color: AppColors.outline,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.history,
                          size: 15,
                          color: AppColors.outline,
                        ),
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(
                            profile.joinedLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodySm(
                              color: AppColors.onSurfaceVariant,
                            ),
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
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.security,
                      size: 16,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'MFA Hardware Token',
                      style: AppTextStyles.labelMd(color: AppColors.onSurface),
                    ),
                  ],
                ),
                Text(
                  profile.mfaEnabled ? 'ENFORCED' : 'OPTIONAL',
                  style: AppTextStyles.dataMono(
                    fontSize: 11,
                    color: profile.mfaEnabled
                        ? AppColors.tertiary
                        : AppColors.warning,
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

/// Labeled section container for `PersonalInformationScreen`.
class PersonalInfoSectionCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String trailingTag;
  final List<Widget> children;

  const PersonalInfoSectionCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.trailingTag,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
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
              Row(
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: Icon(icon, size: 15, color: iconColor),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: AppTextStyles.headlineSm().copyWith(fontSize: 15),
                  ),
                ],
              ),
              Text(
                trailingTag.toUpperCase(),
                style: AppTextStyles.labelSm(color: AppColors.outline),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ...children,
        ],
      ),
    );
  }
}

/// Key/value metadata row inside `PersonalInfoSectionCard`.
class PersonalInfoFieldRow extends StatelessWidget {
  final String label;
  final String value;
  final String? subValue;
  final bool useMono;
  final Color? valueColor;
  final IconData? trailingIcon;
  final VoidCallback? onCopy;
  final Widget? customTrailing;

  const PersonalInfoFieldRow({
    super.key,
    required this.label,
    required this.value,
    this.subValue,
    this.useMono = false,
    this.valueColor,
    this.trailingIcon,
    this.onCopy,
    this.customTrailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label.toUpperCase(),
                    style: AppTextStyles.labelSm(color: AppColors.outline),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: useMono
                        ? AppTextStyles.dataMono(
                            fontSize: 13,
                            color: valueColor ?? AppColors.primary,
                          )
                        : AppTextStyles.bodyMd(
                            color: valueColor ?? AppColors.onSurface,
                          ).copyWith(fontWeight: FontWeight.w500),
                  ),
                  if (subValue != null)
                    Text(
                      subValue!,
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: AppColors.outline,
                      ),
                    ),
                ],
              ),
            ),
            if (customTrailing != null)
              customTrailing!
            else if (onCopy != null)
              InkWell(
                borderRadius: BorderRadius.circular(4),
                onTap: onCopy,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.content_copy,
                    size: 14,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              )
            else if (trailingIcon != null)
              Icon(trailingIcon, size: 18, color: AppColors.outlineVariant),
          ],
        ),
      ),
    );
  }
}
