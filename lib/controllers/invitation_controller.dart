import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:siterelay/services/invitation_services.dart';
import 'package:siterelay/services/token_services.dart';

class InvitationController extends ChangeNotifier {
  final InvitationServices _invitationService;
  final TokenService _tokenService;

  InvitationController(this._invitationService, this._tokenService);

  bool _isSending = false;
  bool get isSending => _isSending;

  bool _isAccepting = false;
  bool get isAccepting => _isAccepting;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String? _successMessage;
  String? get successMessage => _successMessage;

  bool? _emailSent;
  bool? get emailSent => _emailSent;

  Future<bool> sendInvitation({
    required String companyId,
    required String email,
    required String role,
  }) async {
    if (email.trim().isEmpty) {
      _errorMessage = 'Email is required.';
      notifyListeners();
      return false;
    }

    _isSending = true;
    _errorMessage = null;
    _successMessage = null;
    _emailSent = null;
    notifyListeners();

    try {
      final token = await _tokenService.getToken();

      if (token == null || token.isEmpty) {
        _errorMessage = 'Authentication required. Please login again.';
        return false;
      }

      final response = await _invitationService.createInvitation(
        companyId: companyId,
        email: email.trim(),
        role: role,
        token: token,
      );

      _successMessage = response['message']?.toString();
      _emailSent = response['response']?['emailSent'] as bool?;

      return response['success'] == true;
    } on TimeoutException {
      _errorMessage = 'Request timed out. Please try again.';
      return false;
    } catch (e) {
      print(e.toString());
      _errorMessage = e.toString();
      return false;
    } finally {
      _isSending = false;
      notifyListeners();
    }
  }

  Future<bool> acceptInvitation({required String token}) async {
    if (token.trim().isEmpty) {
      _errorMessage = 'Invitation token is required.';
      notifyListeners();
      return false;
    }

    _isAccepting = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      final authToken = await _tokenService.getToken();

      if (authToken == null || authToken.isEmpty) {
        _errorMessage = 'Authentication required. Please login again.';
        return false;
      }

      final response = await _invitationService.acceptInvitation(
        invitationToken: token,
        authToken: authToken,
      );

      _successMessage = response['message']?.toString();

      return response['success'] == true;
    } on TimeoutException {
      _errorMessage = 'Request timed out. Please try again.';
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isAccepting = false;
      notifyListeners();
    }
  }

  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    _emailSent = null;
    notifyListeners();
  }
}
