import '../models/project_model.dart';
import '../utils/lists/app_lists.dart';

/// Frontend-only mock dataset for Module 4 Project Management.
class MockProjectService {
  List<ProjectModel> getInitialProjects() => AppLists.projects;

  List<EligibleCompanyMember> getEligibleCompanyMembers() {
    return const [
      EligibleCompanyMember(
        id: 'ecm-mc',
        fullName: 'Marcus Cole',
        initials: 'MC',
        email: 'marcus.cole@cloudscale.io',
        companyRoleSubtitle: 'Member • Cloud Infra',
      ),
      EligibleCompanyMember(
        id: 'ecm-jl',
        fullName: 'Jennifer Liu',
        initials: 'JL',
        email: 'j.liu@acme-corp.com',
        companyRoleSubtitle: 'Member • QA Lead',
      ),
      EligibleCompanyMember(
        id: 'ecm-rv',
        fullName: 'Rahul Verma',
        initials: 'RV',
        email: 'rahul.v@acme-corp.com',
        companyRoleSubtitle: 'Admin • SRE Lead',
        tagBadge: 'SRE',
      ),
      EligibleCompanyMember(
        id: 'ecm-sc',
        fullName: 'Sarah Chen',
        initials: 'SC',
        email: 'sarah.chen@acme-corp.com',
        companyRoleSubtitle: 'Member • Mobile Engineer',
      ),
    ];
  }
}
