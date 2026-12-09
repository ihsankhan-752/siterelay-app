import '../models/profile_settings_model.dart';

/// Frontend-only mock dataset matching Stitch Module 7 Profile & Settings screens.
class MockProfileService {
  ProfileSettingsModel getInitialProfile() {
    return const ProfileSettingsModel(
      fullName: 'Alex Morgan',
      preferredName: 'Alex',
      clusterAlias: '@alexmorgan',
      email: 'alex@acme-corp.com',
      jobTitle: 'Senior Infrastructure Engineer',
      roleBadge: 'SRE Staff Lead',
      hasAvatarPhoto: true,
      avatarInitials: 'AM',
      language: 'English (US)',
      timezone: 'UTC-08:00 (Pacific Time)',
      localTimeLabel: 'Local 09:42 AM PST',
      universalAccountId: 'usr_9942_relayer',
      identityProvider: 'Google Workspace SAML SSO',
      organizationName: 'Acme Corporation',
      dataResidency: 'US East (Cluster 04)',
      dataClusterCode: 'iad-04',
      joinedLabel: 'Joined Mar 14, 2023 • 1.5 yrs active',
      appearanceMode: AppAppearanceMode.dark,
      mfaEnabled: true,
      biometricSignIn: true,
      intrusionIpAlerts: true,
      lastPasswordRotationLabel: 'Rotated 18 days ago via Hardware Token',
      sessions: [
        DeviceSessionModel(
          id: 'sess_iphone',
          deviceName: 'iPhone 15 Pro',
          locationAndClient: 'San Francisco, CA • SiteRelay Mobile Client',
          ipAddress: '192.0.2.45',
          lastActiveLabel: 'Active Now',
          isCurrentDevice: true,
          iconKind: 'phone',
        ),
        DeviceSessionModel(
          id: 'sess_macbook',
          deviceName: 'MacBook Pro 16"',
          locationAndClient: 'San Francisco, CA • Chrome 124.0.0',
          ipAddress: '192.0.2.102',
          lastActiveLabel: '2 hours ago',
          iconKind: 'laptop',
        ),
        DeviceSessionModel(
          id: 'sess_linux',
          deviceName: 'Linux Workstation',
          locationAndClient: 'Ashburn, VA • CLI Telemetry Daemon',
          ipAddress: '198.51.100.8',
          lastActiveLabel: '1 day ago',
          iconKind: 'terminal',
        ),
      ],
    );
  }
}
