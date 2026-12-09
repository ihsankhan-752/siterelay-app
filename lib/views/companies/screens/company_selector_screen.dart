import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../controllers/dashboard_controller.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/company_pending_invite_banner.dart';
import '../widgets/company_selector_tile.dart';
import '../widgets/join_invite_code_dialog.dart';

/// Workspace / company switcher screen (`siterelay_company_selector`).
class CompanySelectorScreen extends StatefulWidget {
  const CompanySelectorScreen({super.key});

  @override
  State<CompanySelectorScreen> createState() => _CompanySelectorScreenState();
}

class _CompanySelectorScreenState extends State<CompanySelectorScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openJoinInviteDialog(BuildContext context) async {
    final code = await showDialog<String>(
      context: context,
      builder: (_) => const JoinInviteCodeDialog(),
    );
    if (!context.mounted || code == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Invite code "$code" verified (mock mode).')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final companyController = context.watch<CompanyController>();
    final dashboardController = context.read<DashboardController>();
    final companies = companyController.filteredCompanies;
    final activeId = companyController.activeCompany.id;
    final pendingInvites = companyController.incomingInvites;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Company Selector',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xl,
                ),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 36,
                          height: 4,
                          margin: const EdgeInsets.only(bottom: AppSpacing.md),
                          decoration: BoxDecoration(
                            color: AppColors.outline.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Switch Company',
                                  style: AppTextStyles.headlineMd(),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Select a workspace or organization to manage.',
                                  style: AppTextStyles.bodySm(),
                                ),
                              ],
                            ),
                          ),
                          Material(
                            color: AppColors.surfaceContainerHigh,
                            shape: const CircleBorder(),
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () => Navigator.of(context).maybePop(),
                              child: const SizedBox(
                                width: 36,
                                height: 36,
                                child: Icon(
                                  Icons.close,
                                  size: 18,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      TextField(
                        controller: _searchController,
                        onChanged: companyController.setSearchQuery,
                        style: AppTextStyles.bodyMd(),
                        decoration: InputDecoration(
                          hintText: 'Search companies or organizations...',
                          fillColor: AppColors.surfaceContainerLow,
                          filled: true,
                          prefixIcon: const Icon(
                            Icons.search,
                            size: 20,
                            color: AppColors.outline,
                          ),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  onPressed: () {
                                    _searchController.clear();
                                    companyController.setSearchQuery('');
                                    setState(() {});
                                  },
                                  icon: const Icon(
                                    Icons.cancel,
                                    size: 18,
                                    color: AppColors.outline,
                                  ),
                                )
                              : null,
                        ),
                      ),
                      if (pendingInvites.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.lg),
                        CompanyPendingInviteBanner(
                          invite: pendingInvites.first,
                          totalPending: pendingInvites.length,
                          onAccept: () {
                            companyController.respondToIncomingInvite(
                              pendingInvites.first.id,
                              accept: true,
                            );
                            final active = companyController.activeCompany;
                            dashboardController.switchCompany(
                              name: active.shortName,
                              initials: active.initials,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Joined ${active.name}.'),
                              ),
                            );
                          },
                          onDecline: () {
                            companyController.respondToIncomingInvite(
                              pendingInvites.first.id,
                              accept: false,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Invitation declined.'),
                              ),
                            );
                          },
                        ),
                      ],
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'YOUR WORKSPACES (${companies.length})',
                            style: AppTextStyles.labelSm(
                              color: AppColors.outline,
                            ).copyWith(letterSpacing: 0.8),
                          ),
                          Text(
                            'Sort: Recent',
                            style: AppTextStyles.labelSm(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      if (companies.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.lg,
                          ),
                          child: Center(
                            child: Text(
                              'No workspaces match "${_searchController.text}".',
                              style: AppTextStyles.bodySm(),
                            ),
                          ),
                        )
                      else
                        ...companies.map(
                          (company) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.sm,
                            ),
                            child: CompanySelectorTile(
                              company: company,
                              isSelected: company.id == activeId,
                              onTap: () {
                                companyController.selectCompany(company.id);
                                dashboardController.switchCompany(
                                  name: company.shortName,
                                  initials: company.initials,
                                );
                                Navigator.of(context).pushReplacementNamed(
                                  AppRoutes.companyOverview,
                                );
                              },
                            ),
                          ),
                        ),
                      const SizedBox(height: AppSpacing.md),
                      PrimaryButton(
                        title: 'Create New Company',
                        leadingIcon: Icons.add_circle_outline,
                        height: AppSpacing.inputHeight,
                        onPressed: () {
                          Navigator.of(
                            context,
                          ).pushNamed(AppRoutes.createCompany);
                        },
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SecondaryButton(
                        title: 'Join with Workspace Invite Code',
                        leading: const Icon(
                          Icons.key_outlined,
                          size: 18,
                          color: AppColors.outline,
                        ),
                        backgroundColor: AppColors.surfaceContainerLow,
                        foregroundColor: AppColors.onSurface,
                        onPressed: () => _openJoinInviteDialog(context),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
