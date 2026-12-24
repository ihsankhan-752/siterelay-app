class ApiConfig {
  ApiConfig._();

  static const String baseUrl = 'http://10.0.2.2:8000/api/v1';

  static const String register = '/auth/register';
  static const String login = '/auth/login';

  static const String companies = '/companies';
  static String companyById(String companyId) => '$companies/$companyId';
  static String companyMembers(String companyId) =>
      '$companies/$companyId/members';

  static String companyInvitations(String companyId) =>
      'invitations/$companyId/invitations';
  static const String acceptInvitation = 'invitations/accept';

  static String companyProjects(String companyId) =>
      '$companies/$companyId/projects';
}
