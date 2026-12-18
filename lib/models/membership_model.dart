import 'company_model.dart';

class MembershipModel {
  final String id;
  final String userId;
  final CompanyBackEndModel company;
  final String roleInCompany;
  final String status;

  const MembershipModel({
    required this.id,
    required this.userId,
    required this.company,
    required this.roleInCompany,
    required this.status,
  });

  factory MembershipModel.fromJson(Map<String, dynamic> json) {
    return MembershipModel(
      id: json['_id'],
      userId: json['userId'],
      company: CompanyBackEndModel.fromJson(json['companyId']),
      roleInCompany: json['roleInCompany'],
      status: json['status'],
    );
  }
}
