import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../widgets/company_empty_state_card.dart';
import 'widgets/empty_state_segment_bar.dart';

/// Company empty states showcase (`siterelay_company_empty_states`).
class CompanyEmptyStatesScreen extends StatefulWidget {
  const CompanyEmptyStatesScreen({super.key});

  @override
  State<CompanyEmptyStatesScreen> createState() =>
      _CompanyEmptyStatesScreenState();
}

class _CompanyEmptyStatesScreenState extends State<CompanyEmptyStatesScreen> {
  int _activeTab = 0; // 0 = Empty Members, 1 = Empty Invites

  void _selectTab(int index) {
    setState(() => _activeTab = index);
  }

  void _openInviteMember() {
    Navigator.of(context).pushNamed(AppRoutes.inviteMember);
  }

  void _showAuditFeedback() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Pulling historical audit stream...')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Empty States',
              showBackButton: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Column(
                  children: [
                    EmptyStateSegmentBar(
                      activeTab: _activeTab,
                      onSelectTab: _selectTab,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.hub_outlined,
                                size: 18,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Text(
                                'org_context: production-us-east',
                                style: AppTextStyles.dataMono(
                                  fontSize: 12,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.tertiaryContainer.withValues(
                                alpha: 0.2,
                              ),
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              'READY',
                              style: AppTextStyles.labelSm(
                                color: AppColors.tertiary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    CompanyEmptyMembersCard(
                      isDimmed: _activeTab != 0,
                      onInviteMember: _openInviteMember,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    CompanyEmptyInvitesCard(
                      isDimmed: _activeTab != 1,
                      onSendInvitation: _openInviteMember,
                      onViewAudit: _showAuditFeedback,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
