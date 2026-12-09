/// Selected UI theme preference in `AppearanceSettingsScreen`.
enum AppAppearanceMode { dark, light, system }

/// Active physical or CLI device session shown in `SecuritySettingsScreen`.
class DeviceSessionModel {
  final String id;
  final String deviceName;
  final String locationAndClient;
  final String ipAddress;
  final String lastActiveLabel;
  final bool isCurrentDevice;
  final String iconKind; // 'phone', 'laptop', 'terminal'

  const DeviceSessionModel({
    required this.id,
    required this.deviceName,
    required this.locationAndClient,
    required this.ipAddress,
    required this.lastActiveLabel,
    this.isCurrentDevice = false,
    required this.iconKind,
  });
}

/// Complete frontend state entity for Module 7 Profile & Settings.
class ProfileSettingsModel {
  final String fullName;
  final String preferredName;
  final String clusterAlias;
  final String email;
  final String jobTitle;
  final String roleBadge;
  final bool hasAvatarPhoto;
  final String avatarInitials;
  final String language;
  final String timezone;
  final String localTimeLabel;
  final String universalAccountId;
  final String identityProvider;
  final String organizationName;
  final String dataResidency;
  final String dataClusterCode;
  final String joinedLabel;
  final AppAppearanceMode appearanceMode;
  final bool mfaEnabled;
  final bool biometricSignIn;
  final bool intrusionIpAlerts;
  final String lastPasswordRotationLabel;
  final List<DeviceSessionModel> sessions;

  const ProfileSettingsModel({
    required this.fullName,
    required this.preferredName,
    required this.clusterAlias,
    required this.email,
    required this.jobTitle,
    required this.roleBadge,
    this.hasAvatarPhoto = true,
    required this.avatarInitials,
    required this.language,
    required this.timezone,
    required this.localTimeLabel,
    required this.universalAccountId,
    required this.identityProvider,
    required this.organizationName,
    required this.dataResidency,
    required this.dataClusterCode,
    required this.joinedLabel,
    required this.appearanceMode,
    required this.mfaEnabled,
    required this.biometricSignIn,
    required this.intrusionIpAlerts,
    required this.lastPasswordRotationLabel,
    required this.sessions,
  });

  String get appearanceModeLabel => switch (appearanceMode) {
        AppAppearanceMode.dark => 'Dark',
        AppAppearanceMode.light => 'Light',
        AppAppearanceMode.system => 'System',
      };

  String get appearanceSubtitle => switch (appearanceMode) {
        AppAppearanceMode.dark => 'Obsidian Dark (OLED tuned)',
        AppAppearanceMode.light => 'Daylight High-Contrast',
        AppAppearanceMode.system => 'Automatic (Matches Device OS)',
      };

  ProfileSettingsModel copyWith({
    String? fullName,
    String? preferredName,
    String? clusterAlias,
    String? email,
    String? jobTitle,
    String? roleBadge,
    bool? hasAvatarPhoto,
    String? avatarInitials,
    String? language,
    String? timezone,
    String? localTimeLabel,
    AppAppearanceMode? appearanceMode,
    bool? mfaEnabled,
    bool? biometricSignIn,
    bool? intrusionIpAlerts,
    String? lastPasswordRotationLabel,
    List<DeviceSessionModel>? sessions,
  }) {
    return ProfileSettingsModel(
      fullName: fullName ?? this.fullName,
      preferredName: preferredName ?? this.preferredName,
      clusterAlias: clusterAlias ?? this.clusterAlias,
      email: email ?? this.email,
      jobTitle: jobTitle ?? this.jobTitle,
      roleBadge: roleBadge ?? this.roleBadge,
      hasAvatarPhoto: hasAvatarPhoto ?? this.hasAvatarPhoto,
      avatarInitials: avatarInitials ?? this.avatarInitials,
      language: language ?? this.language,
      timezone: timezone ?? this.timezone,
      localTimeLabel: localTimeLabel ?? this.localTimeLabel,
      universalAccountId: universalAccountId,
      identityProvider: identityProvider,
      organizationName: organizationName,
      dataResidency: dataResidency,
      dataClusterCode: dataClusterCode,
      joinedLabel: joinedLabel,
      appearanceMode: appearanceMode ?? this.appearanceMode,
      mfaEnabled: mfaEnabled ?? this.mfaEnabled,
      biometricSignIn: biometricSignIn ?? this.biometricSignIn,
      intrusionIpAlerts: intrusionIpAlerts ?? this.intrusionIpAlerts,
      lastPasswordRotationLabel:
          lastPasswordRotationLabel ?? this.lastPasswordRotationLabel,
      sessions: sessions ?? this.sessions,
    );
  }
}
