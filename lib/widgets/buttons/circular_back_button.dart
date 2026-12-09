import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';

/// Circular navigation back button matching the Stitch stack/auth headers.
class CircularBackButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const CircularBackButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainer,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed ?? () => Navigator.of(context).maybePop(),
        child: const SizedBox(
          width: 36,
          height: 36,
          child: Icon(
            Icons.arrow_back,
            size: 20,
            color: AppColors.onSurface,
          ),
        ),
      ),
    );
  }
}
