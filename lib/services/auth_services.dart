import 'package:siterelay/services/api_services.dart';

class AuthServices {
  final ApiService _apiService;

  AuthServices(this._apiService);

  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {}
}
