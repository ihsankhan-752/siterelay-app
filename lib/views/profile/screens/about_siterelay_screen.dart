import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../widgets/brand/site_relay_logo_mark.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/profile_overview_widgets.dart';

/// About SiteRelay screen matching `siterelay_about_siterelay`.
class AboutSiteRelayScreen extends StatefulWidget {
  const AboutSiteRelayScreen({super.key});

  @override
  State<AboutSiteRelayScreen> createState() => _AboutSiteRelayScreenState();
}

class _AboutSiteRelayScreenState extends State<AboutSiteRelayScreen> {
  bool _copiedVersion = false;

  Future<void> _copyVersion() async {
    await Clipboard.setData(
      const ClipboardData(text: 'SiteRelay v2.4.0 (Build 4192)'),
    );
    if (!mounted) return;
    setState(() => _copiedVersion = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _copiedVersion = false);
  }

  void _showGovernanceNotice(String title) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$title opens in the offline legal bundle')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'About SiteRelay', showBackButton: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  Column(
                    children: [
                      const SizedBox(height: AppSpacing.sm),
                      const SiteRelayLogoMark(size: 88),
                      const SizedBox(height: AppSpacing.md),
                      Text('SiteRelay', style: AppTextStyles.headlineLg()),
                      const SizedBox(height: 4),
                      Text(
                        'Work Together. Deliver Better.',
                        style: AppTextStyles.bodyMd(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Material(
                        color: AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusFull,
                          ),
                          onTap: _copyVersion,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.verified_outlined,
                                  size: 15,
                                  color: AppColors.primary,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'v2.4.0 (Build 4192) • Enterprise Release',
                                  style: AppTextStyles.dataMono(
                                    fontSize: 11,
                                    color: AppColors.primary,
                                  ),
                                ),
                                if (_copiedVersion) ...[
                                  const SizedBox(width: 6),
                                  const Icon(
                                    Icons.check,
                                    size: 14,
                                    color: AppColors.tertiary,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const _AboutMissionCard(),
                  const SizedBox(height: AppSpacing.lg),
                  ProfileMenuSection(
                    sectionTitle: 'Resources & Governance',
                    trailingHeader: Text(
                      'SEC-READY',
                      style: AppTextStyles.dataMono(
                        fontSize: 11,
                        color: AppColors.outline,
                      ),
                    ),
                    children: [
                      ProfileMenuRowTile(
                        icon: Icons.public,
                        title: 'Website & Documentation',
                        subtitle: 'siterelay.io/docs',
                        trailingIcon: Icons.open_in_new,
                        onTap: () =>
                            _showGovernanceNotice('Website & Documentation'),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.description_outlined,
                        iconColor: AppColors.secondary,
                        title: 'Terms of Service',
                        subtitle: 'Enterprise master services agreement',
                        onTap: () => _showGovernanceNotice('Terms of Service'),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.security_outlined,
                        iconColor: AppColors.tertiary,
                        title: 'Privacy Policy',
                        subtitle: 'GDPR, HIPAA, and SOC-2 Type II standards',
                        onTap: () => _showGovernanceNotice('Privacy Policy'),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.terminal,
                        iconColor: AppColors.onSurfaceVariant,
                        title: 'Open Source Licenses',
                        subtitle: 'Attributions & dependency manifests',
                        onTap: () => showLicensePage(
                          context: context,
                          applicationName: 'SiteRelay',
                          applicationVersion: 'v2.4.0 (Build 4192)',
                        ),
                      ),
                      ProfileMenuRowTile(
                        icon: Icons.auto_awesome,
                        iconColor: AppColors.secondaryFixed,
                        iconBgColor: AppColors.secondaryContainer,
                        title: 'Release Notes & Changelog',
                        subtitle: 'Explore the latest telemetry improvements',
                        showDivider: false,
                        trailingBadge: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryContainer,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Text(
                            'New v2.4',
                            style: AppTextStyles.labelSm(
                              color: AppColors.onPrimary,
                            ),
                          ),
                        ),
                        onTap: () => _showGovernanceNotice(
                          'Release Notes v2.4.0',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                color: AppColors.tertiary,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Global Relay Network',
                              style: AppTextStyles.bodySm(
                                color: AppColors.onSurface,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              'ALL SYSTEMS NORMAL',
                              style: AppTextStyles.labelSm(
                                color: AppColors.tertiary,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.check_circle,
                              size: 16,
                              color: AppColors.tertiary,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.fingerprint,
                        size: 16,
                        color: AppColors.outline,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Crafted with precision for Flutter iOS & Android.',
                        style: AppTextStyles.bodySm(color: AppColors.outline),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '© 2025 SiteRelay Technologies, Inc. All rights reserved.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySm(color: AppColors.outline),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'CLUSTER NODE: US-EAST-VA',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.dataMono(
                      fontSize: 10,
                      color: AppColors.outline,
                    ),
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

class _AboutMissionCard extends StatelessWidget {
  const _AboutMissionCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXxl),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: const Icon(
                  Icons.hub_outlined,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ARCHITECTURE & PURPOSE',
                      style: AppTextStyles.labelSm(color: AppColors.primary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'SiteRelay is the unified mobile command center built for engineering organizations, project managers, and distributed teams to orchestrate projects, track live velocity, and manage multi-tenant enterprise workspaces.',
                      style: AppTextStyles.bodySm(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '99.99%',
                        style: AppTextStyles.dataMono(
                          fontSize: 12,
                          color: AppColors.onSurface,
                        ),
                      ),
                      Text(
                        'Reliability SLA',
                        style: AppTextStyles.labelSm(color: AppColors.outline),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '<14ms',
                        style: AppTextStyles.dataMono(
                          fontSize: 12,
                          color: AppColors.tertiary,
                        ),
                      ),
                      Text(
                        'Telemetry Sync',
                        style: AppTextStyles.labelSm(color: AppColors.outline),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        'AES-256',
                        style: AppTextStyles.dataMono(
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                      ),
                      Text(
                        'Zero-Trust Enc',
                        style: AppTextStyles.labelSm(color: AppColors.outline),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
