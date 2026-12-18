/// Organization/company role within a SiteRelay workspace.
enum CompanyRole { owner, admin, member }

/// Workspace status for company governance.
enum CompanyStatus { active, archived }

/// Membership state for a company user.
enum MemberStatus { active, suspended }

/// Filter tabs for the Company Members roster.
enum MemberRoleFilter { all, owner, admin, member }

/// Company/tenant model used across Company Management and Dashboard.
class CompanyModel {
  final String id;
  final String workspaceCode;
  final String name;
  final String shortName;
  final String initials;
  final String slug;
  final String description;
  final String billingOwnerName;
  final String billingOwnerEmail;
  final String establishedDate;
  final String timezone;
  final String planLabel;
  final String seatsLabel;
  final CompanyRole currentUserRole;
  final CompanyStatus status;
  final int projectCount;
  final int activeProjectCount;
  final int memberCount;
  final int invitedCount;
  final int pendingInvitationsCount;
  final bool criticalEscalationBypass;
  final bool hasCustomLogo;

  const CompanyModel({
    required this.id,
    required this.workspaceCode,
    required this.name,
    required this.shortName,
    required this.initials,
    required this.slug,
    required this.description,
    required this.billingOwnerName,
    required this.billingOwnerEmail,
    required this.establishedDate,
    required this.timezone,
    required this.planLabel,
    required this.seatsLabel,
    required this.currentUserRole,
    this.status = CompanyStatus.active,
    required this.projectCount,
    required this.activeProjectCount,
    required this.memberCount,
    required this.invitedCount,
    required this.pendingInvitationsCount,
    this.criticalEscalationBypass = true,
    this.hasCustomLogo = false,
  });

  String get roleLabel => switch (currentUserRole) {
    CompanyRole.owner => 'Owner',
    CompanyRole.admin => 'Admin',
    CompanyRole.member => 'Member',
  };

  CompanyModel copyWith({
    String? name,
    String? shortName,
    String? initials,
    String? slug,
    String? description,
    String? timezone,
    CompanyStatus? status,
    int? memberCount,
    int? pendingInvitationsCount,
    bool? criticalEscalationBypass,
    bool? hasCustomLogo,
  }) {
    return CompanyModel(
      id: id,
      workspaceCode: workspaceCode,
      name: name ?? this.name,
      shortName: shortName ?? this.shortName,
      initials: initials ?? this.initials,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      billingOwnerName: billingOwnerName,
      billingOwnerEmail: billingOwnerEmail,
      establishedDate: establishedDate,
      timezone: timezone ?? this.timezone,
      planLabel: planLabel,
      seatsLabel: seatsLabel,
      currentUserRole: currentUserRole,
      status: status ?? this.status,
      projectCount: projectCount,
      activeProjectCount: activeProjectCount,
      memberCount: memberCount ?? this.memberCount,
      invitedCount: invitedCount,
      pendingInvitationsCount:
          pendingInvitationsCount ?? this.pendingInvitationsCount,
      criticalEscalationBypass:
          criticalEscalationBypass ?? this.criticalEscalationBypass,
      hasCustomLogo: hasCustomLogo ?? this.hasCustomLogo,
    );
  }
}

/// Incoming workspace invitation shown in Company Selector.
class CompanyInviteModel {
  final String id;
  final String companyName;
  final String initials;
  final String invitedRole;
  final String timeAgo;
  final String invitedBy;

  const CompanyInviteModel({
    required this.id,
    required this.companyName,
    required this.initials,
    required this.invitedRole,
    required this.timeAgo,
    required this.invitedBy,
  });
}

/// Company member directory entry shown in Company Members & Member Details.
class CompanyMemberModel {
  final String id;
  final String fullName;
  final String initials;
  final String email;
  final CompanyRole role;
  final MemberStatus status;
  final bool isCurrentUser;
  final String joinedLabel;
  final int assignedProjectsCount;
  final int completedTasksCount;
  final double completionRate;
  final String recentActivityTitle;
  final String recentActivitySubtitle;
  final String recentActivityTimeAgo;

  const CompanyMemberModel({
    required this.id,
    required this.fullName,
    required this.initials,
    required this.email,
    required this.role,
    this.status = MemberStatus.active,
    this.isCurrentUser = false,
    required this.joinedLabel,
    required this.assignedProjectsCount,
    required this.completedTasksCount,
    required this.completionRate,
    required this.recentActivityTitle,
    required this.recentActivitySubtitle,
    required this.recentActivityTimeAgo,
  });

  String get roleLabel => switch (role) {
    CompanyRole.owner => 'Owner',
    CompanyRole.admin => 'Admin',
    CompanyRole.member => 'Member',
  };

  bool get isSuspended => status == MemberStatus.suspended;

  CompanyMemberModel copyWith({CompanyRole? role, MemberStatus? status}) {
    return CompanyMemberModel(
      id: id,
      fullName: fullName,
      initials: initials,
      email: email,
      role: role ?? this.role,
      status: status ?? this.status,
      isCurrentUser: isCurrentUser,
      joinedLabel: joinedLabel,
      assignedProjectsCount: assignedProjectsCount,
      completedTasksCount: completedTasksCount,
      completionRate: completionRate,
      recentActivityTitle: recentActivityTitle,
      recentActivitySubtitle: recentActivitySubtitle,
      recentActivityTimeAgo: recentActivityTimeAgo,
    );
  }
}

/// Outbound pending invitation sent by an Admin/Owner for a workspace.
class PendingInvitationModel {
  final String id;
  final String email;
  final String invitedBy;
  final String roleLabel;
  final String sentLabel;
  final String expiresLabel;
  final bool isExpiringSoon;

  const PendingInvitationModel({
    required this.id,
    required this.email,
    required this.invitedBy,
    required this.roleLabel,
    required this.sentLabel,
    required this.expiresLabel,
    this.isExpiringSoon = false,
  });

  PendingInvitationModel copyWith({
    String? sentLabel,
    String? expiresLabel,
    bool? isExpiringSoon,
  }) {
    return PendingInvitationModel(
      id: id,
      email: email,
      invitedBy: invitedBy,
      roleLabel: roleLabel,
      sentLabel: sentLabel ?? this.sentLabel,
      expiresLabel: expiresLabel ?? this.expiresLabel,
      isExpiringSoon: isExpiringSoon ?? this.isExpiringSoon,
    );
  }
}

class CompanyBackEndModel {
  final String id;
  final String ownerId;
  final String name;
  final String slug;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CompanyBackEndModel({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.slug,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory CompanyBackEndModel.fromJson(Map<String, dynamic> json) {
    return CompanyBackEndModel(
      id: json['_id'],
      ownerId: json['ownerId'],
      name: json['name'],
      slug: json['slug'],
      status: json['status'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
    );
  }
}
