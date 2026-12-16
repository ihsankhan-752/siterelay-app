import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import 'widgets/company_governance_card.dart';
import 'widgets/company_header_card.dart';
import 'widgets/company_metrics_grid.dart';
import 'widgets/company_navigation_hub.dart';
import 'widgets/company_overview_options_sheet.dart';

/// Active company/workspace overview screen (`siterelay_company_overview`).
class CompanyOverviewScreen extends StatelessWidget {
  const CompanyOverviewScreen({super.key});

  void _openCompanyMembers(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.companyMembers);
  }

  void _openPendingInvitations(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.pendingInvitations);
  }

  void _openEditCompany(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.editCompany);
  }

  void _openInviteMember(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.inviteMember);
  }

  void _openCompanySelector(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.companySelector);
  }

  @override
  Widget build(BuildContext context) {
    final company = AppLists.companies.first;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Company Overview',
              showBackButton: true,
              onMoreTap: () => showCompanyOverviewOptionsSheet(context),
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
                      onManageMembers: () => _openCompanyMembers(context),
                      onPendingInvitations: () =>
                          _openPendingInvitations(context),
                      onEditCompany: () => _openEditCompany(context),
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
                      onPressed: () => _openInviteMember(context),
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
                      onPressed: () => _openCompanySelector(context),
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
