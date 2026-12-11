import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../widgets/badges/telemetry_status_pill.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../widgets/profile_secondary_widgets.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  int? _expandedFaqIndex = 0;
  String? _statusFeedbackMessage;

  static const _faqs = [
    (
      '01',
      'How do I create a company?',
      'Navigate to the Company Selector from your top navigation bar and tap "+ Create New Company". Specify your organization workspace slug, customize billing thresholds, and dispatch instant invitations to initial team members.',
    ),
    (
      '02',
      'How do I invite team members?',
      'Owners and Admins can invite teammates via corporate email with standard 7-day cryptographically expiring tokens directly from the Company Members settings view.',
    ),
    (
      '03',
      'How do I create a project?',
      'Open the Projects tab and select "Create Project". Newly initialized projects default into the Planning phase with your account provisioned as the primary Project Manager.',
    ),
    (
      '04',
      'How do I assign tasks?',
      'All newly spawned incident and sprint tasks are created unassigned by design. From Task Details, tap "Assign Task" to pick any verified active member on that project workspace.',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final filteredFaqs = <int>[];
    for (var i = 0; i < _faqs.length; i++) {
      final item = _faqs[i];
      if (q.isEmpty ||
          item.$2.toLowerCase().contains(q) ||
          item.$3.toLowerCase().contains(q)) {
        filteredFaqs.add(i);
      }
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Help & Support', showBackButton: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                children: [
                  TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _query = value),
                    style: AppTextStyles.bodyMd(),
                    decoration: InputDecoration(
                      hintText: 'Search guides, runbooks, FAQs...',
                      hintStyle: AppTextStyles.bodyMd(color: AppColors.outline),
                      filled: true,
                      fillColor: AppColors.surfaceContainer,
                      prefixIcon: const Icon(
                        Icons.search,
                        size: 20,
                        color: AppColors.outline,
                      ),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _query = '');
                              },
                              icon: const Icon(
                                Icons.close,
                                size: 18,
                                color: AppColors.outline,
                              ),
                            )
                          : null,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  SupportQuickActionCard(
                    icon: Icons.chat_bubble,
                    iconColor: AppColors.primary,
                    iconBgColor: AppColors.secondaryContainer.withValues(
                      alpha: 0.4,
                    ),
                    title: 'Contact Support',
                    subtitle: 'Instant on-call engineer assistance',
                    statusBadge: const TelemetryStatusPill(
                      label: 'Online • 4m',
                      dotColor: AppColors.tertiary,
                      textColor: AppColors.tertiary,
                      backgroundColor: Color(0x3300A74B),
                      useMonospace: false,
                    ),
                    footerLeft: const _SupportAgentAvatarStrip(),
                    buttonLabel: 'Start Chat',
                    buttonIcon: Icons.arrow_forward,
                    isPrimaryButton: true,
                    onPressed: () {
                      setState(() {
                        _statusFeedbackMessage =
                            'Connecting to on-call support queue (Position #1)...';
                      });
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SupportQuickActionCard(
                    icon: Icons.bug_report_outlined,
                    iconColor: AppColors.errorSoft,
                    iconBgColor: AppColors.errorContainer.withValues(
                      alpha: 0.3,
                    ),
                    title: 'Report a Problem',
                    subtitle: 'Submit ticket or diagnostic telemetry',
                    footerLeft: Row(
                      children: [
                        const Icon(
                          Icons.tune,
                          size: 14,
                          color: AppColors.outline,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Auto-attach logs',
                          style: AppTextStyles.dataMono(
                            fontSize: 11,
                            color: AppColors.outline,
                          ),
                        ),
                      ],
                    ),
                    buttonLabel: 'Report Issue',
                    buttonIcon: Icons.send,
                    onPressed: () {
                      setState(() {
                        _statusFeedbackMessage =
                            'Packaging client telemetry & stack trace logs...';
                      });
                    },
                  ),
                  if (_statusFeedbackMessage != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.secondaryContainer.withValues(
                          alpha: 0.3,
                        ),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.mark_chat_unread_outlined,
                            size: 18,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              _statusFeedbackMessage!,
                              style: AppTextStyles.bodySm(
                                color: AppColors.onSecondaryContainer,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () =>
                                setState(() => _statusFeedbackMessage = null),
                            child: const Icon(
                              Icons.close,
                              size: 16,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.help_center_outlined,
                            size: 20,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Frequently Asked Questions',
                            style: AppTextStyles.headlineSm(),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusFull,
                          ),
                        ),
                        child: Text(
                          '${_faqs.length} guides',
                          style: AppTextStyles.labelSm(
                            color: AppColors.outline,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (filteredFaqs.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                      ),
                      child: Column(
                        children: [
                          const CircleAvatar(
                            radius: 24,
                            backgroundColor: AppColors.surfaceContainerHigh,
                            child: Icon(
                              Icons.search_off,
                              color: AppColors.outline,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            'No matching articles',
                            style: AppTextStyles.headlineSm(),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'We could not find guides for that query. Try pinging support directly!',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.bodySm(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...filteredFaqs.map((index) {
                      final faq = _faqs[index];
                      final expanded = _expandedFaqIndex == index;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: SupportFaqAccordionTile(
                          numberLabel: faq.$1,
                          question: faq.$2,
                          answer: faq.$3,
                          isExpanded: expanded,
                          onToggle: () {
                            setState(() {
                              _expandedFaqIndex = expanded ? null : index;
                            });
                          },
                        ),
                      );
                    }),
                  const SizedBox(height: AppSpacing.md),
                  Material(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                      onTap: () {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Developer Runbooks open in SiteRelay Docs portal',
                              ),
                            ),
                          );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.menu_book_outlined,
                              size: 20,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Developer Runbooks',
                                    style: AppTextStyles.labelLg(),
                                  ),
                                  Text(
                                    'CLI setup, API keys & webhooks',
                                    style: AppTextStyles.bodySm(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.open_in_new,
                              size: 18,
                              color: AppColors.outline,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const Center(
                    child: TelemetryStatusPill(
                      label: 'Systems Operational 99.99%',
                      dotColor: AppColors.tertiary,
                      textColor: AppColors.onSurface,
                      backgroundColor: AppColors.surfaceContainer,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'SiteRelay v2.4.0 (Build 4192)',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.dataMono(
                      fontSize: 11,
                      color: AppColors.outline,
                    ),
                  ),
                  Text(
                    'Enterprise Edition • US-East Cluster Node',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySm(
                      color: AppColors.onSurfaceVariant,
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

class _SupportAgentAvatarStrip extends StatelessWidget {
  const _SupportAgentAvatarStrip();

  @override
  Widget build(BuildContext context) {
    const badges = [
      ('SR', AppColors.surfaceContainerHigh, AppColors.onSurfaceVariant),
      ('JD', AppColors.primaryContainer, AppColors.onPrimaryContainer),
      ('AI', Color(0x334AE176), AppColors.tertiary),
    ];

    return Row(
      children: badges.map((b) {
        return Container(
          width: 24,
          height: 24,
          margin: const EdgeInsets.only(right: 4),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: b.$2,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.surfaceContainer, width: 1.5),
          ),
          child: Text(
            b.$1,
            style: AppTextStyles.labelSm(color: b.$3).copyWith(fontSize: 9),
          ),
        );
      }).toList(),
    );
  }
}
