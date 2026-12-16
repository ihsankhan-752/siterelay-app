import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';

void showCompanyOverviewOptionsSheet(BuildContext context) {
  final navigator = Navigator.of(context);
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusXxl),
      ),
    ),
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.add_business_outlined,
                color: AppColors.primary,
              ),
              title: Text(
                'Create New Company',
                style: AppTextStyles.labelLg(),
              ),
              onTap: () {
                Navigator.of(sheetContext).pop();
                navigator.pushNamed(AppRoutes.createCompany);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.edit_outlined,
                color: AppColors.secondary,
              ),
              title: Text(
                'Edit Company Details',
                style: AppTextStyles.labelLg(),
              ),
              onTap: () {
                Navigator.of(sheetContext).pop();
                navigator.pushNamed(AppRoutes.editCompany);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.layers_clear_outlined,
                color: AppColors.tertiary,
              ),
              title: Text(
                'Preview Empty States',
                style: AppTextStyles.labelLg(),
              ),
              onTap: () {
                Navigator.of(sheetContext).pop();
                navigator.pushNamed(AppRoutes.companyEmptyStates);
              },
            ),
          ],
        ),
      ),
    ),
  );
}
