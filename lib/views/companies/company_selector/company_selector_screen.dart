import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../models/company_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/buttons/secondary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import 'widgets/company_pending_invite_banner.dart';
import 'widgets/company_selector_tile.dart';
import 'widgets/join_invite_code_dialog.dart';

/// Workspace / company switcher screen (`siterelay_company_selector`).
class CompanySelectorScreen extends StatefulWidget {
  const CompanySelectorScreen({super.key});

  @override
  State<CompanySelectorScreen> createState() => _CompanySelectorScreenState();
}

class _CompanySelectorScreenState extends State<CompanySelectorScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  String _activeCompanyId = 'comp-acme';

  final List<CompanyModel> _companies = List<CompanyModel>.from(
    AppLists.companies,
  );

  final List<CompanyInviteModel> _incomingInvites =
      List<CompanyInviteModel>.from(AppLists.incomingCompanyInvites);

  List<CompanyModel> get _filteredCompanies {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _companies;
    return _companies.where((company) {
      return company.name.toLowerCase().contains(query) ||
          company.shortName.toLowerCase().contains(query) ||
          company.slug.toLowerCase().contains(query) ||
          company.roleLabel.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _acceptIncomingInvite(CompanyInviteModel invite) {
    final newCompany = CompanyModel(
      id: 'comp-${invite.id}',
      workspaceCode: 'ws_8420_hs',
      name: invite.companyName,
      shortName: invite.companyName,
      initials: invite.initials,
      slug: 'hyperion-systems',
      description: 'Joined workspace via incoming organization invitation.',
      billingOwnerName: invite.invitedBy,
      billingOwnerEmail: 'admin@hyperion.io',
      establishedDate: 'October 2024',
      timezone: 'UTC+00:00 (Greenwich Mean Time - London)',
      planLabel: 'Enterprise',
      seatsLabel: '10 / 25 Nodes',
      currentUserRole: CompanyRole.member,
      projectCount: 4,
      activeProjectCount: 3,
      memberCount: 14,
      invitedCount: 1,
      pendingInvitationsCount: 0,
    );
    setState(() {
      _incomingInvites.removeWhere((item) => item.id == invite.id);
      _companies.insert(0, newCompany);
      _activeCompanyId = newCompany.id;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Joined ${newCompany.name}.')));
  }

  void _declineIncomingInvite(CompanyInviteModel invite) {
    setState(() {
      _incomingInvites.removeWhere((item) => item.id == invite.id);
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Invitation declined.')));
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
    final companies = _filteredCompanies;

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
                        onChanged: (value) =>
                            setState(() => _searchQuery = value),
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
                                    setState(() => _searchQuery = '');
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
                      if (_incomingInvites.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.lg),
                        CompanyPendingInviteBanner(
                          invite: _incomingInvites.first,
                          totalPending: _incomingInvites.length,
                          onAccept: () =>
                              _acceptIncomingInvite(_incomingInvites.first),
                          onDecline: () =>
                              _declineIncomingInvite(_incomingInvites.first),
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
                              isSelected: company.id == _activeCompanyId,
                              onTap: () {
                                setState(() => _activeCompanyId = company.id);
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
