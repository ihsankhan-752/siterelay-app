import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_routes.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/buttons/secondary_button.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import 'widgets/personal_info_widgets.dart';

class PersonalInformationScreen extends StatelessWidget {
  const PersonalInformationScreen({super.key});

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _copyValue(BuildContext context, String value, String message) {
    Clipboard.setData(ClipboardData(text: value));
    _showMessage(context, message);
  }

  void _openEditProfile(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.editProfile);
  }

  @override
  Widget build(BuildContext context) {
    final profile = AppLists.userProfile;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Personal Information',
              showBackButton: true,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  PersonalInfoSessionBanner(
                    onEditTap: () => _openEditProfile(context),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  PersonalInfoOverviewCard(
                    profile: profile,
                    onCopied: (msg) => _showMessage(context, msg),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  PersonalInfoSectionCard(
                    icon: Icons.badge_outlined,
                    iconColor: AppColors.primary,
                    title: 'Personal Details',
                    trailingTag: 'Public Profile',
                    children: [
                      PersonalInfoFieldRow(
                        label: 'Full Legal Name',
                        value: profile.fullName,
                        trailingIcon: Icons.person_outline,
                      ),
                      PersonalInfoFieldRow(
                        label: 'Preferred Name',
                        value: profile.preferredName,
                        trailingIcon: Icons.sentiment_satisfied_outlined,
                      ),
                      PersonalInfoFieldRow(
                        label: 'Display Handle',
                        value: profile.clusterAlias,
                        useMono: true,
                        onCopy: () => _copyValue(
                          context,
                          profile.clusterAlias,
                          'Handle copied to clipboard',
                        ),
                      ),
                      PersonalInfoFieldRow(
                        label: 'Primary Language',
                        value: profile.language,
                        trailingIcon: Icons.translate,
                      ),
                      PersonalInfoFieldRow(
                        label: 'Operational Timezone',
                        value: profile.timezone,
                        subValue: profile.localTimeLabel,
                        trailingIcon: Icons.schedule,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  PersonalInfoSectionCard(
                    icon: Icons.hub_outlined,
                    iconColor: AppColors.secondary,
                    title: 'Account & Scope',
                    trailingTag: 'Enterprise',
                    children: [
                      PersonalInfoFieldRow(
                        label: 'Universal Account ID',
                        value: profile.universalAccountId,
                        useMono: true,
                        valueColor: AppColors.secondary,
                        onCopy: () => _copyValue(
                          context,
                          profile.universalAccountId,
                          'Account ID copied to clipboard',
                        ),
                      ),
                      PersonalInfoFieldRow(
                        label: 'Identity Provider',
                        value: profile.identityProvider,
                        customTrailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.secondaryContainer.withValues(
                              alpha: 0.4,
                            ),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.verified_user_outlined,
                                size: 12,
                                color: AppColors.onSecondaryContainer,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Verified',
                                style: AppTextStyles.labelSm(
                                  color: AppColors.onSecondaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      PersonalInfoFieldRow(
                        label: 'Primary Organization',
                        value: profile.organizationName,
                        trailingIcon: Icons.corporate_fare,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  PersonalInfoSectionCard(
                    icon: Icons.shield_outlined,
                    iconColor: AppColors.tertiary,
                    title: 'Data & Privacy',
                    trailingTag: 'SOC2 Tier 1',
                    children: [
                      PersonalInfoFieldRow(
                        label: 'Data Residency',
                        value: profile.dataResidency,
                        customTrailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            profile.dataClusterCode,
                            style: AppTextStyles.dataMono(
                              fontSize: 11,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                      PersonalInfoFieldRow(
                        label: 'Activity Logging',
                        value: 'Strict Telemetry Enabled',
                        customTrailing: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: AppColors.tertiary,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  SecondaryButton(
                    title: 'Edit Profile',
                    backgroundColor: AppColors.surfaceContainerHigh,
                    foregroundColor: AppColors.onSurface,
                    leading: const Icon(
                      Icons.tune,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    onPressed: () => _openEditProfile(context),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Organizational constraints managed by SAML Administrator policy.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySm(color: AppColors.outline),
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
