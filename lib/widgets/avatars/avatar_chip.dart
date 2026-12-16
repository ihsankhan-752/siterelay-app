import 'package:flutter/material.dart';

import '../../constants/app_text_styles.dart';

class AvatarChip extends StatelessWidget {
  final double left;
  final double size;
  final String label;
  final Color ringColor;
  final Color backgroundColor;
  final Color textColor;

  const AvatarChip({
    super.key,
    required this.left,
    required this.size,
    required this.label,
    required this.ringColor,
    required this.backgroundColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          border: Border.all(color: ringColor, width: 2),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelSm(
            color: textColor,
          ).copyWith(fontSize: 9.5, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
