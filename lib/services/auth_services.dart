import 'package:siterelay/config/api_config.dart';
import 'package:siterelay/services/api_services.dart';

import '../models/auth_response_model.dart';

class AuthServices {
  final ApiService _apiService;

  AuthServices(this._apiService);

  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    await _apiService.post(
      ApiConfig.register,
      body: {'username': username, 'email': email, 'password': password},
    );
  }

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiService.post(
      ApiConfig.login,
      body: {'email': email, 'password': password},
    );

    return AuthResponseModel.fromJson(response);
  }
}
