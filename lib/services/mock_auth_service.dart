import '../models/user_model.dart';

/// Frontend-only authentication exception for mock error states.
class MockAuthException implements Exception {
  final String message;

  const MockAuthException(this.message);

  @override
  String toString() => message;
}

/// Mock authentication service simulating local frontend interactions.
class MockAuthService {
  static const UserModel _defaultUser = UserModel(
    id: 'usr-alex-01',
    fullName: 'Alex Morgan',
    email: 'alex.morgan@cloudscale.io',
    role: 'Project Administrator',
    organization: 'Acme Corp',
    cluster: 'us-east-cluster-04',
  );

  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 650));

    if (email.trim().toLowerCase() == 'blocked@siterelay.io') {
      throw const MockAuthException(
        'This account is temporarily locked. Contact your workspace admin.',
      );
    }

    if (password.length < 6) {
      throw const MockAuthException('Invalid email or password.');
    }

    return _defaultUser.copyWith(email: email.trim());
  }

  Future<UserModel> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 750));

    if (email.trim().toLowerCase() == 'taken@siterelay.io') {
      throw const MockAuthException(
        'An account with this work email already exists.',
      );
    }

    return UserModel(
      id: 'usr-${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName.trim(),
      email: email.trim(),
      role: 'Workspace Member',
      organization: 'Acme Corp',
      cluster: 'us-east-cluster-04',
    );
  }

  Future<UserModel> signInWithProvider(String providerName) async {
    await Future<void>.delayed(const Duration(milliseconds: 550));
    return _defaultUser.copyWith(
      organization: providerName == 'Enterprise SSO'
          ? 'CloudScale Enterprise'
          : 'Acme Corp',
    );
  }

  Future<void> requestPasswordReset(String email) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
  }
}
