import 'package:siterelay/config/api_config.dart';
import 'package:siterelay/models/company_model.dart';
import 'package:siterelay/services/api_services.dart';

import '../models/membership_model.dart';

class CompanyServices {
  final ApiService _apiService;

  CompanyServices(this._apiService);

  Future<CompanyBackEndModel> createCompany({
    required String name,
    required String token,
  }) async {
    final response = await _apiService.post(
      ApiConfig.companies,
      body: {'name': name},
      token: token,
    );

    return CompanyBackEndModel.fromJson(response['company']);
  }

  Future<List<MembershipModel>> getMyCompanies({required String token}) async {
    final response = await _apiService.get(ApiConfig.companies, token: token);

    final List memberships = response['memberships'];

    return memberships.map((item) => MembershipModel.fromJson(item)).toList();
  }

  Future<CompanyBackEndModel> updateCompanyInformation({
    required String companyId,
    required String token,
    String? name,
    String? status,
  }) async {
    final Map<String, dynamic> body = {};
    if (name != null) {
      body['name'] = name;
    }
    if (status != null) {
      body['status'] = status;
    }

    final response = await _apiService.patch(
      ApiConfig.companyById(companyId),
      body: body,
      token: token,
    );

    return CompanyBackEndModel.fromJson(response['updatedInformation']);
  }

  Future<List<MembershipModel>> getCompanyMembers({
    required String companyId,
    required String token,
  }) async {
    final response = await _apiService.get(
      ApiConfig.companyMembers(companyId),
      token: token,
    );

    final List members = response['members'];

    return members.map((item) => MembershipModel.fromJson(item)).toList();
  }

  Future<Map<String, dynamic>> removeMember({
    required String companyId,
    required String memberId,
    required String token,
  }) async {
    final response = await _apiService.delete(
      "${ApiConfig.companies}/$companyId/members/$memberId",
      token: token,
    );
    return Map<String, dynamic>.from(response);
  }
}
