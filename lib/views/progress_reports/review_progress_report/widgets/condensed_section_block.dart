import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_text_styles.dart';

class CondensedSectionBlock extends StatelessWidget {
  final String title;
  final Color color;
  final String body;

  const CondensedSectionBlock({
    super.key,
    required this.title,
    required this.color,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.labelSm(color: color)),
        const SizedBox(height: 4),
        Text(
          body,
          style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }
}
