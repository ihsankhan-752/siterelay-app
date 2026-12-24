import 'package:siterelay/config/api_config.dart';
import 'package:siterelay/models/project_model.dart';
import 'package:siterelay/services/api_services.dart';

class ProjectServices {
  final ApiService _apiService;

  ProjectServices(this._apiService);

  Future<ProjectBackEndModel> createProject({
    required String companyId,
    required String token,
    required String name,
    required String description,
    required DateTime startDate,
    required DateTime targetEndDate,
  }) async {
    final response = await _apiService.post(
      ApiConfig.companyProjects(companyId),
      body: {
        'name': name,
        'description': description,
        'startDate': startDate,
        'targetEndDate': targetEndDate,
      },
      token: token,
    );

    return ProjectBackEndModel.fromJson(response);
  }

  Future<List<ProjectBackEndModel>> getCompanyProjects({
    required String companyId,
    required String token,
  }) async {
    final response = await _apiService.get(
      ApiConfig.companyProjects(companyId),
      token: token,
    );

    final List projects = response['projects'];

    return projects
        .map((project) => ProjectBackEndModel.fromJson(project))
        .toList();
  }
}
