import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../models/company_model.dart';
import '../../../utils/lists/app_lists.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import 'widgets/company_member_card.dart';
import 'widgets/company_members_widgets.dart';
import 'widgets/member_role_filter_row.dart';
import 'widgets/quick_invite_bottom_sheet.dart';

/// Company members directory & quick invite screen (`siterelay_company_members`).
class CompanyMembersScreen extends StatefulWidget {
  const CompanyMembersScreen({super.key});

  @override
  State<CompanyMembersScreen> createState() => _CompanyMembersScreenState();
}

class _CompanyMembersScreenState extends State<CompanyMembersScreen> {
  final TextEditingController _searchController = TextEditingController();
  late List<CompanyMemberModel> _members;
  String _searchQuery = '';
  MemberRoleFilter _roleFilter = MemberRoleFilter.all;

  @override
  void initState() {
    super.initState();
    _members = List<CompanyMemberModel>.from(AppLists.companyMembers);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CompanyMemberModel> get _filteredMembers {
    final q = _searchQuery.trim().toLowerCase();
    return _members.where((m) {
      final matchesRole = switch (_roleFilter) {
        MemberRoleFilter.all => true,
        MemberRoleFilter.owner => m.role == CompanyRole.owner,
        MemberRoleFilter.admin => m.role == CompanyRole.admin,
        MemberRoleFilter.member => m.role == CompanyRole.member,
      };
      final matchesQuery =
          q.isEmpty ||
          m.fullName.toLowerCase().contains(q) ||
          m.email.toLowerCase().contains(q);
      return matchesRole && matchesQuery;
    }).toList();
  }

  int _countMembersByRole(MemberRoleFilter filter) {
    return switch (filter) {
      MemberRoleFilter.all => _members.length,
      MemberRoleFilter.owner =>
        _members.where((m) => m.role == CompanyRole.owner).length,
      MemberRoleFilter.admin =>
        _members.where((m) => m.role == CompanyRole.admin).length,
      MemberRoleFilter.member =>
        _members.where((m) => m.role == CompanyRole.member).length,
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

  void _toggleSuspendMember(String memberId) {
    final idx = _members.indexWhere((m) => m.id == memberId);
    if (idx == -1) return;
    final current = _members[idx];
    if (current.role == CompanyRole.owner) return;
    setState(() {
      _members[idx] = current.copyWith(
        status: current.isSuspended
            ? MemberStatus.active
            : MemberStatus.suspended,
      );
    });
  }

  void _handleSendInvite(String email, CompanyRole role) {
    // Frontend-only static demo; member list displays existing company directory.
  }

  void _openPendingInvitations() {
    Navigator.of(context).pushNamed(AppRoutes.pendingInvitations);
  }

  void _openInviteMember() {
    Navigator.of(context).pushNamed(AppRoutes.inviteMember);
  }

  void _openMemberDetails(String memberId) {
    Navigator.of(
      context,
    ).pushNamed(AppRoutes.memberDetails, arguments: memberId);
  }

  @override
  Widget build(BuildContext context) {
    final company = AppLists.companies.first;
    final members = _filteredMembers;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Members',
              showBackButton: true,
              onMoreTap: () => showMembersMoreSheet(context),
            ),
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
                    onPendingTap: _openPendingInvitations,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ScaleUnitBanner(
                    companyShortName: company.shortName,
                    onQuickInvite: () => showQuickInviteBottomSheet(
                      context,
                      companyShortName: company.shortName,
                      onSendInvite: _handleSendInvite,
                    ),
                    onFullInvite: _openInviteMember,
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
                    countForFilter: _countMembersByRole,
                    onFilterChanged: _onFilterChanged,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (members.isEmpty)
                    EmptyMembersSearchState(onResetFilters: _resetFilters)
                  else
                    ...members.map(
                      (member) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: CompanyMemberCard(
                          member: member,
                          onTap: () => _openMemberDetails(member.id),
                          onMoreTap: () => showMemberQuickActionsSheet(
                            context,
                            member,
                            onToggleSuspend: () =>
                                _toggleSuspendMember(member.id),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
