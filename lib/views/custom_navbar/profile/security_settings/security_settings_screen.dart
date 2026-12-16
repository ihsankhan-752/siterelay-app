import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../models/profile_settings_model.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import 'widgets/security_widgets.dart';

class SecuritySettingsScreen extends StatefulWidget {
  const SecuritySettingsScreen({super.key});

  @override
  State<SecuritySettingsScreen> createState() => _SecuritySettingsScreenState();
}

class _SecuritySettingsScreenState extends State<SecuritySettingsScreen> {
  late bool _mfaEnabled;
  late bool _biometricSignIn;
  late bool _intrusionIpAlerts;
  late List<DeviceSessionModel> _sessions;

  @override
  void initState() {
    super.initState();
    final profile = AppLists.userProfile;
    _mfaEnabled = profile.mfaEnabled;
    _biometricSignIn = profile.biometricSignIn;
    _intrusionIpAlerts = profile.intrusionIpAlerts;
    _sessions = List<DeviceSessionModel>.from(profile.sessions);
  }

  void _toggleMfa() {
    setState(() => _mfaEnabled = !_mfaEnabled);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            _mfaEnabled
                ? '2FA Hardware/TOTP enforcement enabled'
                : '2FA paused in preview mode',
          ),
        ),
      );
  }

  void _revokeOtherSessions() {
    final currentOnly = _sessions.where((s) => s.isCurrentDevice).toList();
    setState(() {
      _sessions = currentOnly.isEmpty
          ? _sessions.take(1).toList()
          : currentOnly;
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = AppLists.userProfile;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Security Settings', showBackButton: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  SecurityHealthOverviewCard(mfaEnabled: _mfaEnabled),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'AUTHENTICATION DIRECTIVES',
                        style: AppTextStyles.labelLg(
                          color: AppColors.onSurface.withValues(alpha: 0.85),
                        ),
                      ),
                      Text(
                        'RELAY-AUTH-V4',
                        style: AppTextStyles.dataMono(
                          fontSize: 11,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SecurityDirectiveButtonTile(
                    icon: Icons.key_outlined,
                    iconColor: AppColors.primary,
                    title: 'Master Passphrase',
                    subtitle: profile.lastPasswordRotationLabel,
                    onTap: () => Navigator.of(
                      context,
                    ).pushNamed(AppRoutes.changePassword),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SecurityDirectiveButtonTile(
                    icon: Icons.security_update_good,
                    iconColor: _mfaEnabled
                        ? AppColors.tertiary
                        : AppColors.warning,
                    title: 'Two-Factor Authentication',
                    subtitle: _mfaEnabled
                        ? 'Active via Authenticator App (TOTP)'
                        : 'Authenticator paused — tap to re-enable',
                    badgeText: _mfaEnabled ? 'CONFIGURED' : 'PAUSED',
                    trailingIcon: Icons.tune,
                    onTap: _toggleMfa,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            'DEVICE SESSIONS',
                            style: AppTextStyles.labelLg(
                              color: AppColors.onSurface.withValues(
                                alpha: 0.85,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.secondaryContainer,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              'Preview Mode',
                              style: AppTextStyles.labelSm(
                                color: AppColors.onSecondaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '${_sessions.length} Active',
                        style: AppTextStyles.dataMono(
                          fontSize: 12,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ..._sessions.map(
                    (session) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: SecurityDeviceSessionTile(session: session),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Material(
                    color: AppColors.errorContainer.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                      onTap: _sessions.length <= 1
                          ? null
                          : () => showRevokeOtherSessionsDialog(
                              context,
                              onConfirmed: _revokeOtherSessions,
                            ),
                      child: SizedBox(
                        height: 48,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.gpp_bad_outlined,
                              size: 20,
                              color: AppColors.errorSoft,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _sessions.length <= 1
                                  ? 'Only This Device Active'
                                  : 'Log Out of All Devices',
                              style: AppTextStyles.labelLg(
                                color: AppColors.errorSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Future backend capability • Revokes active bearer tokens across all physical nodes',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySm(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    'SECURITY RECOMMENDATIONS',
                    style: AppTextStyles.labelLg(
                      color: AppColors.onSurface.withValues(alpha: 0.85),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Column(
                      children: [
                        SecuritySwitchTile(
                          icon: Icons.fingerprint,
                          title: 'Biometric Sign-In',
                          description:
                              'Authorize rapid on-call responses using Face ID / Touch ID hardware enclaves.',
                          value: _biometricSignIn,
                          onChanged: (value) =>
                              setState(() => _biometricSignIn = value),
                        ),
                        const Divider(
                          height: AppSpacing.xl,
                          color: AppColors.surfaceContainerHigh,
                        ),
                        SecuritySwitchTile(
                          icon: Icons.mark_email_unread_outlined,
                          title: 'Intrusion & New IP Alerts',
                          description:
                              'Receive immediate out-of-band dispatch emails when a session originates from an unseen CIDR block.',
                          value: _intrusionIpAlerts,
                          onChanged: (value) =>
                              setState(() => _intrusionIpAlerts = value),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.verified_outlined,
                        size: 16,
                        color: AppColors.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'SOC2 TYPE II CERTIFIED INFRASTRUCTURE',
                        style: AppTextStyles.labelSm(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
