import 'package:flutter/foundation.dart';

import '../models/company_model.dart';
import '../services/mock_company_service.dart';

/// Filter tabs for the Company Members roster.
enum MemberRoleFilter { all, owner, admin, member }

/// Manages multi-tenant workspaces, company members, and invitations.
class CompanyController extends ChangeNotifier {
  final MockCompanyService _service;

  CompanyController({MockCompanyService? service})
      : _service = service ?? MockCompanyService() {
    _companies.addAll(_service.getCompanies());
    _incomingInvites.addAll(_service.getIncomingInvitations());
    _members.addAll(_service.getMembers());
    _pendingInvitations.addAll(_service.getPendingInvitations());
    if (_companies.isNotEmpty) {
      _selectedCompanyId = _companies.first.id;
    }
  }

  final List<CompanyModel> _companies = [];
  final List<CompanyInviteModel> _incomingInvites = [];
  final List<CompanyMemberModel> _members = [];
  final List<PendingInvitationModel> _pendingInvitations = [];

  String _selectedCompanyId = '';
  String _searchQuery = '';
  String _memberSearchQuery = '';
  MemberRoleFilter _memberRoleFilter = MemberRoleFilter.all;

  List<CompanyModel> get companies => List.unmodifiable(_companies);
  List<CompanyInviteModel> get incomingInvites =>
      List.unmodifiable(_incomingInvites);
  List<CompanyMemberModel> get members => List.unmodifiable(_members);
  List<PendingInvitationModel> get pendingInvitations =>
      List.unmodifiable(_pendingInvitations);

  String get searchQuery => _searchQuery;
  String get memberSearchQuery => _memberSearchQuery;
  MemberRoleFilter get memberRoleFilter => _memberRoleFilter;

  CompanyModel get activeCompany {
    if (_companies.isEmpty) {
      return const CompanyModel(
        id: 'comp-default',
        workspaceCode: 'ws_default',
        name: 'Acme Corporation',
        shortName: 'Acme Corp',
        initials: 'AC',
        slug: 'acme-corp',
        description: 'Default workspace.',
        billingOwnerName: 'Alex Morgan',
        billingOwnerEmail: 'alex@acme-corp.com',
        establishedDate: 'March 14, 2023',
        timezone: 'UTC-08:00 (Pacific Time - US & Canada)',
        planLabel: 'Enterprise',
        seatsLabel: '1 / 10 Nodes',
        currentUserRole: CompanyRole.owner,
        projectCount: 0,
        activeProjectCount: 0,
        memberCount: 1,
        invitedCount: 0,
        pendingInvitationsCount: 0,
      );
    }
    return _companies.firstWhere(
      (c) => c.id == _selectedCompanyId,
      orElse: () => _companies.first,
    );
  }

  List<CompanyModel> get filteredCompanies {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return List.unmodifiable(_companies);
    return _companies
        .where(
          (c) =>
              c.name.toLowerCase().contains(q) ||
              c.slug.toLowerCase().contains(q) ||
              c.roleLabel.toLowerCase().contains(q),
        )
        .toList();
  }

  List<CompanyMemberModel> get filteredMembers {
    final q = _memberSearchQuery.trim().toLowerCase();
    return _members.where((m) {
      final matchesRole = switch (_memberRoleFilter) {
        MemberRoleFilter.all => true,
        MemberRoleFilter.owner => m.role == CompanyRole.owner,
        MemberRoleFilter.admin => m.role == CompanyRole.admin,
        MemberRoleFilter.member => m.role == CompanyRole.member,
      };
      final matchesQuery = q.isEmpty ||
          m.fullName.toLowerCase().contains(q) ||
          m.email.toLowerCase().contains(q);
      return matchesRole && matchesQuery;
    }).toList();
  }

  int countMembersByRole(MemberRoleFilter filter) {
    if (filter == MemberRoleFilter.all) return _members.length;
    return _members.where((m) {
      return switch (filter) {
        MemberRoleFilter.all => true,
        MemberRoleFilter.owner => m.role == CompanyRole.owner,
        MemberRoleFilter.admin => m.role == CompanyRole.admin,
        MemberRoleFilter.member => m.role == CompanyRole.member,
      };
    }).length;
  }

  CompanyMemberModel? getMemberById(String id) {
    final idx = _members.indexWhere((m) => m.id == id);
    return idx == -1 ? null : _members[idx];
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setMemberSearchQuery(String query) {
    _memberSearchQuery = query;
    notifyListeners();
  }

  void setMemberRoleFilter(MemberRoleFilter filter) {
    if (_memberRoleFilter == filter) return;
    _memberRoleFilter = filter;
    notifyListeners();
  }

  void selectCompany(String companyId) {
    if (_selectedCompanyId == companyId) return;
    _selectedCompanyId = companyId;
    notifyListeners();
  }

  void respondToIncomingInvite(String inviteId, {required bool accept}) {
    final index = _incomingInvites.indexWhere((inv) => inv.id == inviteId);
    if (index == -1) return;
    final invite = _incomingInvites.removeAt(index);

    if (accept) {
      final newCompany = CompanyModel(
        id: 'comp-${DateTime.now().millisecondsSinceEpoch}',
        workspaceCode: 'ws_${invite.initials.toLowerCase()}_01',
        name: invite.companyName,
        shortName: invite.companyName,
        initials: invite.initials,
        slug: invite.companyName.toLowerCase().replaceAll(' ', '-'),
        description: 'Joined via workspace invitation.',
        billingOwnerName: invite.invitedBy,
        billingOwnerEmail: 'admin@hyperion.io',
        establishedDate: 'Oct 24, 2024',
        timezone: 'UTC-05:00 (Eastern Time - US & Canada)',
        planLabel: 'Enterprise',
        seatsLabel: '12 / 25 Nodes',
        currentUserRole: CompanyRole.member,
        projectCount: 6,
        activeProjectCount: 5,
        memberCount: 14,
        invitedCount: 1,
        pendingInvitationsCount: 0,
      );
      _companies.add(newCompany);
      _selectedCompanyId = newCompany.id;
    }

    notifyListeners();
  }

  CompanyModel createCompany({
    required String name,
    required String slug,
    required String description,
    bool hasCustomLogo = false,
  }) {
    final trimmedName = name.trim();
    final words = trimmedName
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    final initials = words.length >= 2
        ? '${words[0][0]}${words[1][0]}'.toUpperCase()
        : trimmedName
            .substring(0, trimmedName.length >= 2 ? 2 : 1)
            .toUpperCase();

    final created = CompanyModel(
      id: 'comp-${DateTime.now().millisecondsSinceEpoch}',
      workspaceCode: 'ws_${slug.replaceAll('-', '_')}',
      name: trimmedName,
      shortName: trimmedName,
      initials: initials,
      slug: slug.trim(),
      description: description.trim().isEmpty
          ? 'Distributed cloud systems and high-throughput telemetry pipelines.'
          : description.trim(),
      billingOwnerName: 'Alex Morgan',
      billingOwnerEmail: 'alex.morgan@cloudscale.io',
      establishedDate: 'Today',
      timezone: 'UTC-08:00 (Pacific Time - US & Canada)',
      planLabel: 'Starter Core Enterprise',
      seatsLabel: '1 / 10 Nodes',
      currentUserRole: CompanyRole.owner,
      projectCount: 0,
      activeProjectCount: 0,
      memberCount: 1,
      invitedCount: 0,
      pendingInvitationsCount: 0,
      hasCustomLogo: hasCustomLogo,
    );

    _companies.insert(0, created);
    _selectedCompanyId = created.id;
    notifyListeners();
    return created;
  }

  void updateActiveCompany({
    required String name,
    required String description,
    required String timezone,
    required bool criticalEscalationBypass,
    required bool hasCustomLogo,
  }) {
    final index = _companies.indexWhere((c) => c.id == activeCompany.id);
    if (index == -1) return;

    final trimmed = name.trim();
    final words =
        trimmed.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    final initials = words.length >= 2
        ? '${words[0][0]}${words[1][0]}'.toUpperCase()
        : trimmed.substring(0, trimmed.length >= 2 ? 2 : 1).toUpperCase();

    _companies[index] = _companies[index].copyWith(
      name: trimmed,
      shortName: trimmed,
      initials: initials,
      description: description.trim(),
      timezone: timezone,
      criticalEscalationBypass: criticalEscalationBypass,
      hasCustomLogo: hasCustomLogo,
    );
    notifyListeners();
  }

  void archiveActiveCompany() {
    final index = _companies.indexWhere((c) => c.id == activeCompany.id);
    if (index == -1) return;
    _companies[index] = _companies[index].copyWith(
      status: CompanyStatus.archived,
    );
    notifyListeners();
  }

  void deleteActiveCompany() {
    if (_companies.length <= 1) return;
    final id = activeCompany.id;
    _companies.removeWhere((c) => c.id == id);
    _selectedCompanyId = _companies.first.id;
    notifyListeners();
  }

  void sendMemberInvitation({
    required String email,
    required CompanyRole role,
    String invitedBy = 'Alex Morgan',
  }) {
    final invite = PendingInvitationModel(
      id: 'pinv-${DateTime.now().millisecondsSinceEpoch}',
      email: email.trim(),
      invitedBy: invitedBy,
      roleLabel: role == CompanyRole.admin ? 'Admin' : 'Member',
      sentLabel: 'Sent just now',
      expiresLabel: 'Expires in 7d',
    );
    _pendingInvitations.insert(0, invite);
    _syncActiveCompanyPendingCount();
    notifyListeners();
  }

  void resendPendingInvitation(String inviteId) {
    final index = _pendingInvitations.indexWhere((inv) => inv.id == inviteId);
    if (index == -1) return;
    _pendingInvitations[index] = _pendingInvitations[index].copyWith(
      sentLabel: 'Sent just now',
      expiresLabel: 'Expires in 7d',
      isExpiringSoon: false,
    );
    notifyListeners();
  }

  void revokePendingInvitation(String inviteId) {
    _pendingInvitations.removeWhere((inv) => inv.id == inviteId);
    _syncActiveCompanyPendingCount();
    notifyListeners();
  }

  void updateMemberRole(String memberId, CompanyRole nextRole) {
    final index = _members.indexWhere((m) => m.id == memberId);
    if (index == -1) return;
    if (_members[index].role == CompanyRole.owner) return;
    _members[index] = _members[index].copyWith(role: nextRole);
    notifyListeners();
  }

  void toggleSuspendMember(String memberId) {
    final index = _members.indexWhere((m) => m.id == memberId);
    if (index == -1 || _members[index].isCurrentUser) return;
    final current = _members[index];
    _members[index] = current.copyWith(
      status: current.isSuspended
          ? MemberStatus.active
          : MemberStatus.suspended,
    );
    notifyListeners();
  }

  void removeMember(String memberId) {
    final index = _members.indexWhere((m) => m.id == memberId);
    if (index == -1 || _members[index].isCurrentUser) return;
    _members.removeAt(index);

    final companyIdx = _companies.indexWhere((c) => c.id == activeCompany.id);
    if (companyIdx != -1 && _companies[companyIdx].memberCount > 1) {
      _companies[companyIdx] = _companies[companyIdx].copyWith(
        memberCount: _companies[companyIdx].memberCount - 1,
      );
    }
    notifyListeners();
  }

  void _syncActiveCompanyPendingCount() {
    final idx = _companies.indexWhere((c) => c.id == activeCompany.id);
    if (idx != -1) {
      _companies[idx] = _companies[idx].copyWith(
        pendingInvitationsCount: _pendingInvitations.length,
      );
    }
  }
}
