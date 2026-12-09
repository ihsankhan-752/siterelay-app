import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/company_governance_card.dart';
import '../widgets/company_header_card.dart';
import '../widgets/company_metrics_grid.dart';
import '../widgets/company_navigation_hub.dart';

/// Active company/workspace overview screen (`siterelay_company_overview`).
class CompanyOverviewScreen extends StatelessWidget {
  const CompanyOverviewScreen({super.key});

  void _openOptionsSheet(BuildContext context) {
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
                  Navigator.of(context).pushNamed(AppRoutes.createCompany);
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
                  Navigator.of(context).pushNamed(AppRoutes.editCompany);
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
                  Navigator.of(context).pushNamed(AppRoutes.companyEmptyStates);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final company = context.select<CompanyController, dynamic>(
      (controller) => controller.activeCompany,
    );

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Company Overview',
              showBackButton: true,
              onMoreTap: () => _openOptionsSheet(context),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.md,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Column(
                  children: [
                    CompanyHeaderCard(company: company),
                    const SizedBox(height: AppSpacing.lg),
                    CompanyMetricsGrid(company: company),
                    const SizedBox(height: AppSpacing.lg),
                    CompanyNavigationHub(
                      company: company,
                      onManageMembers: () {
                        Navigator.of(context).pushNamed(
                          AppRoutes.companyMembers,
                        );
                      },
                      onPendingInvitations: () {
                        Navigator.of(context).pushNamed(
                          AppRoutes.pendingInvitations,
                        );
                      },
                      onEditCompany: () {
                        Navigator.of(context).pushNamed(AppRoutes.editCompany);
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    CompanyGovernanceCard(company: company),
                    const SizedBox(height: AppSpacing.xl),
                    PrimaryButton(
                      title: '+ Invite Member',
                      leadingIcon: Icons.person_add_outlined,
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimaryContainer,
                      height: AppSpacing.inputHeight,
                      onPressed: () {
                        Navigator.of(context).pushNamed(AppRoutes.inviteMember);
                      },
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    SecondaryButton(
                      title: 'Switch Workspace',
                      leading: const Icon(
                        Icons.sync_alt,
                        size: 18,
                        color: AppColors.outline,
                      ),
                      backgroundColor: AppColors.surfaceContainer,
                      foregroundColor: AppColors.onSurface,
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.companySelector);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
