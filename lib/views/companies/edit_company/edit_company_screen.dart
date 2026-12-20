import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:siterelay/utils/custom_msg.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../models/company_model.dart';
import '../../../utils/validators.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';
import '../../../widgets/text_fields/app_text_field.dart';

class EditCompanyScreen extends StatefulWidget {
  const EditCompanyScreen({super.key});

  @override
  State<EditCompanyScreen> createState() => _EditCompanyScreenState();
}

class _EditCompanyScreenState extends State<EditCompanyScreen> {
  final _formKey = GlobalKey<FormState>();

  late CompanyBackEndModel _company;
  late final TextEditingController _nameController;

  late String _selectedStatus;

  bool _initialized = false;

  static const List<String> _companyStatuses = [
    'active',
    'inactive',
    'suspended',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_initialized) return;

    final arguments = ModalRoute.of(context)?.settings.arguments;

    if (arguments is! CompanyBackEndModel) {
      throw FlutterError(
        'EditCompanyScreen requires CompanyBackEndModel as route arguments.',
      );
    }

    _company = arguments;

    _nameController = TextEditingController(text: _company.name);

    _selectedStatus = _company.status;

    _initialized = true;
  }

  @override
  void dispose() {
    if (_initialized) {
      _nameController.dispose();
    }

    super.dispose();
  }

  void _onNameChanged(String _) {
    setState(() {});
  }

  String? _validateCompanyName(String? value) {
    return Validators.requiredField(value, fieldName: 'Company name');
  }

  void _copySlugUrl() {
    Clipboard.setData(
      ClipboardData(text: 'https://siterelay.io/${_company.slug}'),
    );

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Company URL copied')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Edit Company', showBackButton: true),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.md,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 36,
                            backgroundColor: AppColors.primaryContainer,
                            child: Text(
                              _company.name.isNotEmpty
                                  ? _company.name[0].toUpperCase()
                                  : 'C',
                              style: AppTextStyles.labelLg(
                                color: AppColors.onPrimaryContainer,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            _company.name,
                            style: AppTextStyles.labelLg(
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Company Logo',
                            style: AppTextStyles.bodySm(
                              color: AppColors.outline,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTextField(
                            label: 'Company Name *',
                            trailingLabel: Text(
                              '${_nameController.text.length}/40',
                              style: AppTextStyles.dataMono(
                                fontSize: 11,
                                color: AppColors.outline,
                              ),
                            ),
                            hintText: 'Acme Corporation',
                            controller: _nameController,
                            fillColor: AppColors.surfaceContainer,
                            suffixIcon: const Icon(
                              Icons.apartment,
                              size: 20,
                              color: AppColors.outlineVariant,
                            ),
                            validator: _validateCompanyName,
                            onChanged: _onNameChanged,
                          ),

                          const SizedBox(height: AppSpacing.lg),

                          // Fixed Company Slug
                          Text(
                            'Company URL Slug',
                            style: AppTextStyles.labelMd(
                              color: AppColors.onSurface,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Container(
                            height: 48,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerLowest,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusXl,
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.lock_outline,
                                  size: 18,
                                  color: AppColors.outline,
                                ),

                                const SizedBox(width: AppSpacing.sm),

                                Expanded(
                                  child: Text(
                                    'siterelay.io/${_company.slug}',
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.dataMono(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ),

                                IconButton(
                                  onPressed: _copySlugUrl,
                                  icon: const Icon(
                                    Icons.content_copy,
                                    size: 18,
                                    color: AppColors.outline,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: AppSpacing.xl),

                          Text(
                            'Company Status',
                            style: AppTextStyles.labelMd(
                              color: AppColors.onSurface,
                            ),
                          ),

                          const SizedBox(height: 6),

                          DropdownButtonFormField<String>(
                            initialValue: _selectedStatus,
                            dropdownColor: AppColors.surfaceContainerHigh,
                            icon: const Icon(
                              Icons.expand_more,
                              color: AppColors.outline,
                            ),
                            style: AppTextStyles.bodyMd(),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.surfaceContainer,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusXl,
                                ),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            items: _companyStatuses.map((status) {
                              return DropdownMenuItem<String>(
                                value: status,
                                child: Text(status.toUpperCase()),
                              );
                            }).toList(),
                            onChanged: (value) {
                              if (value == null) return;

                              setState(() {
                                _selectedStatus = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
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
              title: controller.isLoading ? "Updating......." : 'Save Changes',
              leadingIcon: Icons.save_outlined,
              backgroundColor: AppColors.primaryContainer,
              foregroundColor: AppColors.onPrimary,
              height: AppSpacing.inputHeight,
              onPressed: () async {
                final success = await controller.updateCompanyInformation(
                  companyId: _company.id,
                  name: _nameController.text.trim().isNotEmpty
                      ? _nameController.text.trim()
                      : _company.name,

                  status: _selectedStatus.isNotEmpty
                      ? _selectedStatus
                      : _company.status,
                );
                if (!context.mounted) return;
                if (success) {
                  showCustomErrorMsg(
                    "Information Updated Successfully",
                    context,
                  );
                  Navigator.pop(context, controller.updatedCompany);
                } else {
                  showCustomErrorMsg(
                    controller.errorMessage ?? "Failed to Updated Information",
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
