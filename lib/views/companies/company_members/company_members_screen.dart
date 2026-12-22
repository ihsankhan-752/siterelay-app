import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siterelay/views/companies/company_members/widgets/member_detail_dialog.dart';
import 'package:siterelay/widgets/buttons/primary_button.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../controllers/company_controller.dart';
import '../../../models/company_model.dart';
import '../../../models/membership_model.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import 'widgets/company_member_card.dart';
import 'widgets/company_members_widgets.dart';
import 'widgets/member_role_filter_row.dart';

class CompanyMembersScreen extends StatefulWidget {
  const CompanyMembersScreen({super.key});

  @override
  State<CompanyMembersScreen> createState() => _CompanyMembersScreenState();
}

class _CompanyMembersScreenState extends State<CompanyMembersScreen> {
  final TextEditingController _searchController = TextEditingController();

  late CompanyBackEndModel company;

  bool _isInitialized = false;

  String _searchQuery = '';
  MemberRoleFilter _roleFilter = MemberRoleFilter.all;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_isInitialized) return;

    final arguments = ModalRoute.of(context)?.settings.arguments;

    if (arguments is! CompanyBackEndModel) {
      throw FlutterError(
        'CompanyMembersScreen requires a CompanyBackEndModel '
        'as route arguments.',
      );
    }

    company = arguments;
    _isInitialized = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<CompanyController>().getCompanyMembers(
        companyId: company.id,
      );
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<MembershipModel> _filteredMembers(List<MembershipModel> members) {
    final query = _searchQuery.trim().toLowerCase();

    return members.where((member) {
      final role = member.roleInCompany.toLowerCase();

      final matchesRole = switch (_roleFilter) {
        MemberRoleFilter.all => true,
        MemberRoleFilter.owner => role == 'owner',
        MemberRoleFilter.admin => role == 'admin',
        MemberRoleFilter.member => role == 'member',
      };

      final name = member.member?.name.toLowerCase() ?? '';
      final email = member.member?.email.toLowerCase() ?? '';

      final matchesQuery =
          query.isEmpty || name.contains(query) || email.contains(query);

      return matchesRole && matchesQuery;
    }).toList();
  }

  int _countMembersByRole(
    List<MembershipModel> members,
    MemberRoleFilter filter,
  ) {
    return switch (filter) {
      MemberRoleFilter.all => members.length,
      MemberRoleFilter.owner =>
        members.where((m) => m.roleInCompany.toLowerCase() == 'owner').length,
      MemberRoleFilter.admin =>
        members.where((m) => m.roleInCompany.toLowerCase() == 'admin').length,
      MemberRoleFilter.member =>
        members.where((m) => m.roleInCompany.toLowerCase() == 'member').length,
    };
  }

  void _onSearchChanged(String value) {
    setState(() => _searchQuery = value);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  void _onFilterChanged(MemberRoleFilter filter) {
    setState(() => _roleFilter = filter);
  }

  void _resetFilters() {
    _searchController.clear();

    setState(() {
      _searchQuery = '';
      _roleFilter = MemberRoleFilter.all;
    });
  }

  void _openMemberDetails(String memberId) {
    Navigator.of(
      context,
    ).pushNamed(AppRoutes.memberDetails, arguments: memberId);
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CompanyController>();

    final allMembers = controller.companyMembers;
    final members = _filteredMembers(allMembers);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(title: 'Members', showBackButton: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.md,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  CompanyMembersSummaryHeader(
                    company: company,
                    memberCount: allMembers.length,
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  MemberSearchField(
                    controller: _searchController,
                    hasQuery: _searchQuery.isNotEmpty,
                    onChanged: _onSearchChanged,
                    onClear: _clearSearch,
                  ),

                  const SizedBox(height: AppSpacing.md),

                  MemberRoleFilterRow(
                    activeFilter: _roleFilter,
                    countForFilter: (filter) =>
                        _countMembersByRole(allMembers, filter),
                    onFilterChanged: _onFilterChanged,
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  if (controller.isLoading && allMembers.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(AppSpacing.xl),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else if (controller.errorMessage != null &&
                      allMembers.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          children: [
                            Text(
                              controller.errorMessage!,
                              textAlign: TextAlign.center,
                              style: TextStyle(color: AppColors.error),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            ElevatedButton(
                              onPressed: () {
                                context
                                    .read<CompanyController>()
                                    .getCompanyMembers(companyId: company.id);
                              },
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (members.isEmpty)
                    EmptyMembersSearchState(onResetFilters: _resetFilters)
                  else
                    ...members.map(
                      (member) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: CompanyMemberCard(
                          member: member,
                          onTap: () {
                            showDialog<void>(
                              context: context,
                              builder: (_) => MemberDetailsDialog(
                                member: member,
                                companyId: company.id,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: PrimaryButton(
          title: "Invite Member",
          foregroundColor: AppColors.primaryWhite,
          leadingIcon: Icons.insert_invitation,
          onPressed: () {
            Navigator.pushNamed(
              context,
              AppRoutes.inviteMember,
              arguments: company,
            );
          },
        ),
      ),
    );
  }
}
