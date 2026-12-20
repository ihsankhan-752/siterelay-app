class CompanyMemberUserModel {
  final String id;
  final String name;
  final String email;

  const CompanyMemberUserModel({
    required this.id,
    required this.name,
    required this.email,
  });

  factory CompanyMemberUserModel.fromJson(Map<String, dynamic> json) {
    return CompanyMemberUserModel(
      id: json['_id'] ?? '',
      name: json['username'] ?? '',
      email: json['email'] ?? '',
    );
  }
}
