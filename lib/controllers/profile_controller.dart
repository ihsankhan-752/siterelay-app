import 'package:flutter/foundation.dart';

import '../models/profile_settings_model.dart';
import '../services/mock_profile_service.dart';

/// Frontend-only state controller for Module 7 Profile & Settings.
class ProfileController extends ChangeNotifier {
  ProfileSettingsModel _profile;

  ProfileController({MockProfileService? service})
      : _profile = (service ?? MockProfileService()).getInitialProfile();

  ProfileSettingsModel get profile => _profile;

  String _computeInitials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'AM';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  void updateProfile({
    required String fullName,
    required String jobTitle,
  }) {
    final trimmedName = fullName.trim();
    final trimmedTitle = jobTitle.trim();
    final firstWord = trimmedName.split(RegExp(r'\s+')).firstOrNull ?? trimmedName;

    _profile = _profile.copyWith(
      fullName: trimmedName,
      preferredName: firstWord,
      avatarInitials: _computeInitials(trimmedName),
      jobTitle: trimmedTitle.isEmpty ? 'Infrastructure Engineer' : trimmedTitle,
    );
    notifyListeners();
  }

  void setAvatarPhoto(bool hasPhoto) {
    _profile = _profile.copyWith(hasAvatarPhoto: hasPhoto);
    notifyListeners();
  }

  void setAppearanceMode(AppAppearanceMode mode) {
    if (_profile.appearanceMode == mode) return;
    _profile = _profile.copyWith(appearanceMode: mode);
    notifyListeners();
  }

  void setLanguageAndRegion({
    required String language,
    required String timezone,
  }) {
    _profile = _profile.copyWith(language: language, timezone: timezone);
    notifyListeners();
  }

  void toggleMfa() {
    _profile = _profile.copyWith(mfaEnabled: !_profile.mfaEnabled);
    notifyListeners();
  }

  void toggleBiometricSignIn() {
    _profile = _profile.copyWith(biometricSignIn: !_profile.biometricSignIn);
    notifyListeners();
  }

  void toggleIntrusionAlerts() {
    _profile = _profile.copyWith(
      intrusionIpAlerts: !_profile.intrusionIpAlerts,
    );
    notifyListeners();
  }

  void revokeOtherDeviceSessions() {
    final currentOnly =
        _profile.sessions.where((s) => s.isCurrentDevice).toList();
    _profile = _profile.copyWith(
      sessions: currentOnly.isEmpty ? _profile.sessions.take(1).toList() : currentOnly,
    );
    notifyListeners();
  }

  void markPasswordUpdated() {
    _profile = _profile.copyWith(
      lastPasswordRotationLabel: 'Rotated just now via Mobile Console',
    );
    notifyListeners();
  }
}
