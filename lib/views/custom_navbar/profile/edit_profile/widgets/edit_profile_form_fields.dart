import 'package:flutter/material.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_spacing.dart';
import '../../../../../constants/app_text_styles.dart';
import '../../../../../utils/validators.dart';

class FullNameInputCard extends StatelessWidget {
  final TextEditingController controller;

  const FullNameInputCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final len = controller.text.length;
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
              Text(
                'Full Name *',
                style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant),
              ),
              Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    size: 13,
                    color: AppColors.tertiary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$len/40',
                    style: AppTextStyles.labelSm(color: AppColors.tertiary),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          TextFormField(
            controller: controller,
            maxLength: 40,
            validator: (v) =>
                Validators.requiredField(v, fieldName: 'Full name'),
            style: AppTextStyles.bodyMd(),
            decoration: InputDecoration(
              counterText: '',
              hintText: 'e.g. Alex Morgan',
              hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
              filled: true,
              fillColor: AppColors.surfaceContainerLow,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SsoLockedEmailCard extends StatelessWidget {
  final String email;

  const SsoLockedEmailCard({super.key, required this.email});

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
              Text(
                'Email Address',
                style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.lock, size: 12, color: AppColors.outline),
                    const SizedBox(width: 4),
                    Text(
                      'Locked • Corporate SSO',
                      style: AppTextStyles.labelSm(color: AppColors.outline),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.dataMono(
                      fontSize: 13,
                      color: AppColors.outlineVariant,
                    ),
                  ),
                ),
                const Icon(
                  Icons.verified_outlined,
                  size: 18,
                  color: AppColors.outline,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.info_outline,
                    size: 14,
                    color: AppColors.outline,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'To update your verified email address, contact your workspace administrator or initiate an SSO re-verification flow.',
                    style: AppTextStyles.bodySm(color: AppColors.outline),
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

class JobTitleInputCard extends StatelessWidget {
  final TextEditingController controller;

  const JobTitleInputCard({super.key, required this.controller});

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
              Text(
                'Job Title / Headline',
                style: AppTextStyles.labelMd(color: AppColors.onSurfaceVariant),
              ),
              Text(
                'Optional',
                style: AppTextStyles.labelSm(color: AppColors.outline),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          TextFormField(
            controller: controller,
            style: AppTextStyles.bodyMd(),
            decoration: InputDecoration(
              hintText: 'e.g. SRE / On-call Lead',
              hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
              filled: true,
              fillColor: AppColors.surfaceContainerLow,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
