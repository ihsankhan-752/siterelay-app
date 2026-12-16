import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

class ReportPeriodPickerSheet extends StatelessWidget {
  final List<String> periods;
  final String selectedPeriod;
  final ValueChanged<String> onSelect;

  const ReportPeriodPickerSheet({
    super.key,
    required this.periods,
    required this.selectedPeriod,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select Reporting Period', style: AppTextStyles.headlineSm()),
            const SizedBox(height: AppSpacing.md),
            ...periods.map(
              (period) => ListTile(
                leading: const Icon(
                  Icons.date_range_outlined,
                  color: AppColors.primary,
                ),
                title: Text(period, style: AppTextStyles.labelLg()),
                trailing: period == selectedPeriod
                    ? const Icon(Icons.check_circle, color: AppColors.tertiary)
                    : null,
                onTap: () => onSelect(period),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
