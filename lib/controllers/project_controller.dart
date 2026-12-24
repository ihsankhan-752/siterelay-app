import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:siterelay/models/project_model.dart';
import 'package:siterelay/services/project_services.dart';
import 'package:siterelay/services/token_services.dart';

class ProjectController extends ChangeNotifier {
  final ProjectServices _projectServices;
  final TokenService _tokenService;

  ProjectController(this._projectServices, this._tokenService);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  ProjectBackEndModel? _createdProject;
  ProjectBackEndModel? get createdProject => _createdProject;

  List<ProjectBackEndModel> _projects = [];
  List<ProjectBackEndModel> get projects => _projects;

  Future<bool> createProject({
    required String companyId,
    required String name,
    required String description,
    required DateTime startDate,
    required DateTime targetEndDate,
  }) async {
    if (name.trim().length < 3) {
      _errorMessage = 'Project name should be at least 3 characters.';
      notifyListeners();
      return false;
    }

    if (targetEndDate.isBefore(startDate)) {
      _errorMessage = 'Expected end date cannot be earlier than start date.';
      notifyListeners();
      return false;
    }

    _setLoading(true);
    _errorMessage = null;

    try {
      final token = await _tokenService.getToken();

      if (token == null || token.isEmpty) {
        _errorMessage = 'Authentication required. Please login again.';
        return false;
      }

      final project = await _projectServices.createProject(
        companyId: companyId,
        token: token,
        name: name,
        description: description,
        startDate: startDate,
        targetEndDate: targetEndDate,
      );

      _createdProject = project;

      return true;
    } on TimeoutException {
      _errorMessage = "Request Time out. Please try again.";
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> getCompanyProjects({required String companyId}) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final token = await _tokenService.getToken();

      if (token == null || token.isEmpty) {
        _errorMessage = 'Authentication required. Please login again.';
        return false;
      }

      _projects = await _projectServices.getCompanyProjects(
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

  void _setLoading(bool newValue) {
    _isLoading = newValue;
    notifyListeners();
  }
}
