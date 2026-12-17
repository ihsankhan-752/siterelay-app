import 'dart:async';

import 'package:flutter/material.dart';
import 'package:siterelay/models/auth_response_model.dart';
import 'package:siterelay/services/auth_services.dart';
import 'package:siterelay/services/token_services.dart';

class AuthController extends ChangeNotifier {
  final AuthServices _authServices;
  final TokenService _tokenService;

  AuthController(this._tokenService, this._authServices);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  AuthResponseModel? _authResponse;
  AuthResponseModel? get authResponse => _authResponse;

  Future<bool> register({
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    if (username.isEmpty) {
      _errorMessage = "username required";
      notifyListeners();
      return false;
    }
    if (email.isEmpty) {
      _errorMessage = "email required";
      notifyListeners();
      return false;
    }
    if (password.isEmpty) {
      _errorMessage = "password required";
      notifyListeners();
      return false;
    }
    if (confirmPassword != password) {
      _errorMessage = "Password doesn't match";
      notifyListeners();
      return false;
    }

    _setLoading(true);
    _errorMessage = null;
    try {
      await _authServices.register(
        username: username,
        email: email,
        password: password,
      );
      return true;
    } on TimeoutException {
      _errorMessage = 'Request timed out. Please try again.';
      return false;
    } catch (e) {
      _setLoading(false);
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> login({required String email, required String password}) async {
    if (email.isEmpty) {
      _errorMessage = "email required";
      notifyListeners();
      return false;
    }
    if (password.isEmpty) {
      _errorMessage = "password required";
      notifyListeners();
      return false;
    }
    _setLoading(true);
    _errorMessage = null;
    try {
      final response = await _authServices.login(
        email: email,
        password: password,
      );
      await _tokenService.saveToken(response.token);

      _authResponse = response;
      _isAuthenticated = true;
      return true;
    } on TimeoutException {
      _errorMessage = 'Request timed out. Please try again.';
      return false;
    } catch (e) {
      _setLoading(false);
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    await _tokenService.deleteToken();

    _authResponse = null;
    _isAuthenticated = false;
    notifyListeners();
  }

  Future<void> checkAuthStatus() async {
    _setLoading(true);

    try {
      final token = await _tokenService.getToken();

      _isAuthenticated = token != null && token.isNotEmpty;
    } catch (e) {
      _isAuthenticated = false;
      _errorMessage = 'Unable to verify authentication status';
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool newValue) {
    _isLoading = newValue;
    notifyListeners();
  }
}
