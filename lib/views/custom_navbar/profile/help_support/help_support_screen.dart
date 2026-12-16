import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/app_text_styles.dart';
import '../../../../utils/lists/app_lists.dart';
import '../../../../widgets/badges/telemetry_status_pill.dart';
import '../../../../widgets/navigation/app_top_bar.dart';
import '../widgets/profile_secondary_widgets.dart';
import 'widgets/help_support_widgets.dart';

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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<int> get _filteredFaqIndices {
    final q = _query.trim().toLowerCase();
    final filtered = <int>[];
    for (var i = 0; i < AppLists.helpSupportFaqs.length; i++) {
      final item = AppLists.helpSupportFaqs[i];
      if (q.isEmpty ||
          item.$2.toLowerCase().contains(q) ||
          item.$3.toLowerCase().contains(q)) {
        filtered.add(i);
      }
    }
    return filtered;
  }

  void _openDeveloperRunbooks() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Developer Runbooks open in SiteRelay Docs portal'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final filteredFaqs = _filteredFaqIndices;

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
                    footerLeft: const SupportAgentAvatarStrip(),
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
                          '${AppLists.helpSupportFaqs.length} guides',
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
                      final faq = AppLists.helpSupportFaqs[index];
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
                  DeveloperRunbooksTile(onTap: _openDeveloperRunbooks),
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
