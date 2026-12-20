import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../controllers/company_controller.dart';
import '../../../models/company_model.dart';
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

  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_isInitialized) return;

    final arguments = ModalRoute.of(context)?.settings.arguments;

    if (arguments is! MembershipModel) {
      throw FlutterError(
        'CompanyOverviewScreen requires a MembershipModel as route arguments.',
      );
    }

    membership = arguments;
    _isInitialized = true;
  }

  void _openCompanyMembers(BuildContext context) {
    Navigator.of(
      context,
    ).pushNamed(AppRoutes.companyMembers, arguments: membership.company);
  }

  void _openPendingInvitations(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.pendingInvitations);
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
                      company: company!,
                      role: membership.roleInCompany,
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    const SizedBox(height: AppSpacing.lg),
                    CompanyNavigationHub(
                      company: company,
                      memberCount: context
                          .watch<CompanyController>()
                          .companyMembers
                          .length,
                      onManageMembers: () => _openCompanyMembers(context),
                      onPendingInvitations: () =>
                          _openPendingInvitations(context),
                      onEditCompany: () => _openEditCompany(context),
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

  Future<void> _openEditCompany(BuildContext context) async {
    final updatedCompany = await Navigator.of(
      context,
    ).pushNamed(AppRoutes.editCompany, arguments: membership.company);

    debugPrint('RETURNED COMPANY: $updatedCompany');
    debugPrint('RETURNED TYPE: ${updatedCompany.runtimeType}');

    if (!mounted || updatedCompany == null) return;

    if (updatedCompany is CompanyBackEndModel) {
      debugPrint('UPDATED NAME: ${updatedCompany.name}');
      debugPrint('UPDATED STATUS: ${updatedCompany.status}');

      setState(() {
        membership = MembershipModel(
          id: membership.id,
          userId: membership.userId,
          company: updatedCompany,
          roleInCompany: membership.roleInCompany,
          status: membership.status,
        );
      });
    }
  }
}
