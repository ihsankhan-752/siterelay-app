import 'package:flutter/foundation.dart';

import '../models/user_model.dart';
import '../services/mock_auth_service.dart';

/// Manages frontend authentication and onboarding interaction state.
class AuthController extends ChangeNotifier {
  final MockAuthService _authService;

  AuthController({MockAuthService? authService})
      : _authService = authService ?? MockAuthService();

  bool _isLoading = false;
  bool _rememberMe = true;
  bool _acceptedTerms = true;
  String _selectedLanguage = 'EN';
  String? _errorMessage;
  UserModel? _currentUser;

  bool get isLoading => _isLoading;
  bool get rememberMe => _rememberMe;
  bool get acceptedTerms => _acceptedTerms;
  String get selectedLanguage => _selectedLanguage;
  String? get errorMessage => _errorMessage;
  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

  void toggleRememberMe() {
    _rememberMe = !_rememberMe;
    notifyListeners();
  }

  void toggleAcceptedTerms() {
    _acceptedTerms = !_acceptedTerms;
    if (_acceptedTerms && _errorMessage != null) {
      _errorMessage = null;
    }
    notifyListeners();
  }

  void setLanguage(String code) {
    if (_selectedLanguage == code) return;
    _selectedLanguage = code;
    notifyListeners();
  }

  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      _currentUser = await _authService.signIn(
        email: email,
        password: password,
      );
      return true;
    } on MockAuthException catch (e) {
      _errorMessage = e.message;
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    if (!_acceptedTerms) {
      _errorMessage = 'Please accept the Terms of Service and Privacy Policy.';
      notifyListeners();
      return false;
    }

    _setLoading(true);
    _errorMessage = null;
    try {
      _currentUser = await _authService.register(
        fullName: fullName,
        email: email,
        password: password,
      );
      return true;
    } on MockAuthException catch (e) {
      _errorMessage = e.message;
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> signInWithProvider(String providerName) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      _currentUser = await _authService.signInWithProvider(providerName);
      return true;
    } on MockAuthException catch (e) {
      _errorMessage = e.message;
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> requestPasswordReset(String email) async {
    await _authService.requestPasswordReset(email);
  }

  void updateCurrentUserDisplay({String? fullName, String? role}) {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(
      fullName: fullName ?? _currentUser!.fullName,
      role: role ?? _currentUser!.role,
    );
    notifyListeners();
  }

  void signOut() {
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
