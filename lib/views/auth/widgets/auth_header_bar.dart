import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../widgets/brand/site_relay_logo_mark.dart';
import '../../../widgets/buttons/circular_back_button.dart';

/// Top navigation header shared across Login and Registration screens.
class AuthHeaderBar extends StatelessWidget {
  final bool showBrandTitlePill;
  final VoidCallback? onBack;

  const AuthHeaderBar({
    super.key,
    this.showBrandTitlePill = false,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircularBackButton(onPressed: onBack),
        if (showBrandTitlePill)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SiteRelayLogoMark(size: 26),
                const SizedBox(width: 6),
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Text(
                    'SiteRelay',
                    style: AppTextStyles.headlineSm(),
                  ),
                ),
              ],
            ),
          )
        else
          const SiteRelayLogoMark(size: 36),
        const SizedBox(width: 36, height: 36),
      ],
    );
  }
}
