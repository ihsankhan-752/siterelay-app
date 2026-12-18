import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siterelay/controllers/company_controller.dart';
import 'package:siterelay/utils/custom_msg.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../widgets/badges/telemetry_status_pill.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import 'widgets/feature_thumbnail_card.dart';

class CreateCompanyScreen extends StatefulWidget {
  const CreateCompanyScreen({super.key});

  @override
  State<CreateCompanyScreen> createState() => _CreateCompanyScreenState();
}

class _CreateCompanyScreenState extends State<CreateCompanyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Create Company', showBackButton: true),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.xs,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TelemetryStatusPill(
                      label: 'STEP 1 OF 2',
                      dotColor: AppColors.tertiary,
                      textColor: AppColors.tertiary,
                      useMonospace: false,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Text(
                          'Create New Company',
                          style: AppTextStyles.headlineMd(),
                        ),
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.domain_add,
                          size: 20,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Set up a shared workspace for your organization to '
                      'collaborate on projects, track tasks, and manage team '
                      'members.',
                      style: AppTextStyles.bodyMd(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXxl,
                        ),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // CompanyLogoUploadZone(
                            //   hasLogo: _hasMockLogo,
                            //   onTap: _toggleMockLogo,
                            // ),
                            const SizedBox(height: AppSpacing.lg),
                            AppTextField(
                              label: 'Company Name *',
                              hintText: 'e.g. Acme Corporation',
                              controller: _nameController,
                              prefixIcon: Icons.business_outlined,
                              fillColor: AppColors.surfaceContainerLow,
                            ),

                            const SizedBox(height: AppSpacing.lg),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const Row(
                      children: [
                        Expanded(
                          child: FeatureThumbnailCard(
                            title: 'Multi-Region',
                            subtitle: 'Real-time sync',
                            icon: Icons.public,
                            accentColor: AppColors.tertiary,
                          ),
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: FeatureThumbnailCard(
                            title: 'Zero-Trust',
                            subtitle: 'RBAC & Audit',
                            assetPath: 'assets/images/company_shield.png',
                            icon: Icons.security,
                            accentColor: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<CompanyController>(
          builder: (context, controller, child) {
            return PrimaryButton(
              title: controller.isLoading
                  ? "Company Creating ...... "
                  : 'Create Company',
              leadingIcon: Icons.add_business_outlined,
              height: AppSpacing.inputHeight,
              onPressed: controller.isLoading
                  ? null
                  : () async {
                      final success = await controller.createCompany(
                        name: _nameController.text.trim(),
                      );
                      if (!context.mounted) return;

                      if (success) {
                        Navigator.pop(context);
                      } else {
                        showCustomErrorMsg(
                          controller.errorMessage ?? "Failed to create Company",
                          context,
                        );
                      }
                    },
            );
          },
        ),
      ),
    );
  }
}
