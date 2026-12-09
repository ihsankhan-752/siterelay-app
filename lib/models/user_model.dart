/// Authenticated SiteRelay user representation for frontend state.
class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String role;
  final String organization;
  final String cluster;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    required this.organization,
    required this.cluster,
  });

  UserModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? role,
    String? organization,
    String? cluster,
  }) {
    return UserModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      role: role ?? this.role,
      organization: organization ?? this.organization,
      cluster: cluster ?? this.cluster,
    );
  }
}
