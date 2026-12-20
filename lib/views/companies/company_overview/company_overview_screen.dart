import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../models/membership_model.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import 'widgets/company_header_card.dart';
import 'widgets/company_navigation_hub.dart';

class CompanyOverviewScreen extends StatefulWidget {
  const CompanyOverviewScreen({super.key});

  @override
  State<CompanyOverviewScreen> createState() => _CompanyOverviewScreenState();
}

class _CompanyOverviewScreenState extends State<CompanyOverviewScreen> {
  late MembershipModel membership;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final arguments = ModalRoute.of(context)?.settings.arguments;

    if (arguments is! MembershipModel) {
      throw FlutterError(
        'CompanyOverviewScreen requires a MembershipModel as route arguments.',
      );
    }

    membership = arguments;
  }

  void _openCompanyMembers(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.companyMembers);
  }

  void _openPendingInvitations(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.pendingInvitations);
  }

  void _openEditCompany(BuildContext context) {
    debugPrint('Company argument: ${membership.company}');
    debugPrint('Company type: ${membership.company.runtimeType}');

    Navigator.of(
      context,
    ).pushNamed(AppRoutes.editCompany, arguments: membership.company);
  }

  void _openInviteMember(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.inviteMember);
  }

  void _openCompanySelector(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.companySelector);
  }

  @override
  Widget build(BuildContext context) {
    final company = membership.company;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Company Overview',
              showBackButton: true,
              // onMoreTap: () => showCompanyOverviewOptionsSheet(context),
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
                    CompanyHeaderCard(
                      company: company,
                      role: membership.roleInCompany,
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    const SizedBox(height: AppSpacing.lg),
                    CompanyNavigationHub(
                      company: company,
                      onManageMembers: () => _openCompanyMembers(context),
                      onPendingInvitations: () =>
                          _openPendingInvitations(context),
                      onEditCompany: () {
                        final company = membership.company;

                        Navigator.pushNamed(
                          context,
                          AppRoutes.editCompany,
                          arguments: company,
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),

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
