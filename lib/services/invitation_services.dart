import 'package:siterelay/config/api_config.dart';
import 'package:siterelay/services/api_services.dart';

class InvitationServices {
  final ApiService _apiService;

  InvitationServices(this._apiService);

  Future<Map<String, dynamic>> createInvitation({
    required String companyId,
    required String email,
    required String token,
    required String role,
  }) async {
    final response = await _apiService.post(
      ApiConfig.companyInvitations(companyId),
      body: {'email': email, 'role': role},
      token: token,
    );

    return Map<String, dynamic>.from(response);
  }
}
