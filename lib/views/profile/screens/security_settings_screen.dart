import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/profile_controller.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/security_widgets.dart';

/// Security Settings screen matching `siterelay_security_settings`.
class SecuritySettingsScreen extends StatelessWidget {
  const SecuritySettingsScreen({super.key});

  void _showBatchTwoNotice(BuildContext context, String feature) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$feature connects in Module 7 Batch 2.')),
      );
  }

  Future<void> _confirmRevokeAll(
    BuildContext context,
    ProfileController controller,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerHigh,
        title: Text(
          'Log Out of All Other Devices?',
          style: AppTextStyles.headlineSm(),
        ),
        content: Text(
          'This revokes active bearer sessions on secondary desktop and CLI nodes while keeping this device signed in.',
          style: AppTextStyles.bodySm(color: AppColors.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              'Cancel',
              style: AppTextStyles.labelLg(color: AppColors.onSurfaceVariant),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              'Revoke All',
              style: AppTextStyles.labelLg(color: AppColors.errorSoft),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    controller.revokeOtherDeviceSessions();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Secondary device sessions revoked locally'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProfileController>();
    final profile = controller.profile;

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
                  SecurityHealthOverviewCard(mfaEnabled: profile.mfaEnabled),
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
                    onTap: () =>
                        _showBatchTwoNotice(context, 'Change Password'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SecurityDirectiveButtonTile(
                    icon: Icons.security_update_good,
                    iconColor: profile.mfaEnabled
                        ? AppColors.tertiary
                        : AppColors.warning,
                    title: 'Two-Factor Authentication',
                    subtitle: profile.mfaEnabled
                        ? 'Active via Authenticator App (TOTP)'
                        : 'Authenticator paused — tap to re-enable',
                    badgeText: profile.mfaEnabled ? 'CONFIGURED' : 'PAUSED',
                    trailingIcon: Icons.tune,
                    onTap: () {
                      controller.toggleMfa();
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: Text(
                              controller.profile.mfaEnabled
                                  ? '2FA Hardware/TOTP enforcement enabled'
                                  : '2FA paused in preview mode',
                            ),
                          ),
                        );
                    },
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
                              color: AppColors.onSurface.withValues(alpha: 0.85),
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
                        '${profile.sessions.length} Active',
                        style: AppTextStyles.dataMono(
                          fontSize: 12,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ...profile.sessions.map(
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
                      onTap: profile.sessions.length <= 1
                          ? null
                          : () => _confirmRevokeAll(context, controller),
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
                              profile.sessions.length <= 1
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
                          value: profile.biometricSignIn,
                          onChanged: (_) => controller.toggleBiometricSignIn(),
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
                          value: profile.intrusionIpAlerts,
                          onChanged: (_) => controller.toggleIntrusionAlerts(),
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
