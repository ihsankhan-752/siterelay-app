import 'company_member_user_model.dart';
import 'company_model.dart';

class MembershipModel {
  final String id;
  final String userId;
  final CompanyBackEndModel? company;
  final CompanyMemberUserModel? member;
  final String roleInCompany;
  final String status;

  const MembershipModel({
    required this.id,
    required this.userId,
    this.company,
    this.member,
    required this.roleInCompany,
    required this.status,
  });

  factory MembershipModel.fromJson(Map<String, dynamic> json) {
    final userData = json['userId'];
    final companyData = json['companyId'];

    return MembershipModel(
      id: json['_id'] ?? '',
      userId: userData is Map ? userData['_id'] ?? '' : userData ?? '',
      company: companyData is Map
          ? CompanyBackEndModel.fromJson(Map<String, dynamic>.from(companyData))
          : null,
      member: userData is Map
          ? CompanyMemberUserModel.fromJson(Map<String, dynamic>.from(userData))
          : null,
      roleInCompany: json['roleInCompany'] ?? '',
      status: json['status'] ?? '',
    );
  }
}
