import 'package:siterelay/config/api_config.dart';
import 'package:siterelay/models/company_model.dart';
import 'package:siterelay/services/api_services.dart';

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
}
