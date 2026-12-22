import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:siterelay/models/company_model.dart';
import 'package:siterelay/services/company_services.dart';
import 'package:siterelay/services/token_services.dart';

import '../models/membership_model.dart';

class CompanyController extends ChangeNotifier {
  final CompanyServices _companyServices;
  final TokenService _tokenService;

  CompanyController(this._companyServices, this._tokenService);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  CompanyBackEndModel? _createdCompany;
  CompanyBackEndModel? get createdCompany => _createdCompany;

  List<MembershipModel> _memberships = [];
  List<MembershipModel> get memberships => _memberships;

  CompanyBackEndModel? _updatedCompany;
  CompanyBackEndModel? get updatedCompany => _updatedCompany;

  List<MembershipModel> _companyMembers = [];
  List<MembershipModel> get companyMembers => _companyMembers;

  Future<bool> createCompany({required String name}) async {
    if (name.trim().isEmpty) {
      _errorMessage = "Company Name required";
      notifyListeners();
      return false;
    }
    _setLoading(true);
    _errorMessage = null;
    try {
      final token = await _tokenService.getToken();

      if (token == null || token.isEmpty) {
        _errorMessage = "Authentication required. Please Login Again";
        return false;
      }

      final company = await _companyServices.createCompany(
        name: name,
        token: token,
      );

      _createdCompany = company;
      return true;
    } on TimeoutException {
      _errorMessage = 'Request timed out. Please try again.';
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> getMyCompanies() async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final token = await _tokenService.getToken();

      if (token == null || token.isEmpty) {
        _errorMessage = 'Authentication required. Please login again.';
        return false;
      }

      _memberships = await _companyServices.getMyCompanies(token: token);

      return true;
    } on TimeoutException {
      _errorMessage = 'Request timed out. Please try again.';
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updateCompanyInformation({
    required String companyId,
    String? name,
    String? status,
  }) async {
    if (name != null && name.trim().isEmpty) {
      _errorMessage = 'Company name is required.';
      notifyListeners();
      return false;
    }
    _setLoading(true);
    _errorMessage = null;
    try {
      final token = await _tokenService.getToken();
      if (token == null || token.isEmpty) {
        _errorMessage = "Authentication required. Please login again";
        return false;
      }
      final company = await _companyServices.updateCompanyInformation(
        companyId: companyId,
        token: token,
        name: name?.trim(),
        status: status,
      );

      _updatedCompany = company;
      return true;
    } on TimeoutException {
      _errorMessage = "Request time out. Please try again";
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> getCompanyMembers({required String companyId}) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final token = await _tokenService.getToken();

      if (token == null || token.isEmpty) {
        _errorMessage = 'Authentication required. Please login again.';
        return false;
      }

      _companyMembers = await _companyServices.getCompanyMembers(
        companyId: companyId,
        token: token,
      );

      return true;
    } on TimeoutException {
      _errorMessage = 'Request timed out. Please try again.';
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> removeMember({
    required String companyId,
    required String memberId,
  }) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final token = await _tokenService.getToken();

      if (token == null || token.isEmpty) {
        _errorMessage = 'Authentication required. Please login again.';
        return false;
      }

      await _companyServices.removeMember(
        companyId: companyId,
        memberId: memberId,
        token: token,
      );

      _companyMembers = await _companyServices.getCompanyMembers(
        companyId: companyId,
        token: token,
      );

      return true;
    } on TimeoutException {
      _errorMessage = 'Request timed out. Please try again.';
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
