import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';
import '../../../controllers/company_controller.dart';
import '../../../models/membership_model.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/navigation/app_top_bar.dart';

class CompanySelectorScreen extends StatefulWidget {
  const CompanySelectorScreen({super.key});

  @override
  State<CompanySelectorScreen> createState() => _CompanySelectorScreenState();
}

class _CompanySelectorScreenState extends State<CompanySelectorScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';
  String? _activeCompanyId;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadCompanies();
    });
  }

  Future<void> _loadCompanies() async {
    final controller = context.read<CompanyController>();

    await controller.getMyCompanies();

    if (!mounted) return;

    if (controller.memberships.isNotEmpty && _activeCompanyId == null) {
      setState(() {
        _activeCompanyId = controller.memberships.first.company.id;
      });
    }
  }

  Future<void> _openCreateCompany() async {
    await Navigator.of(context).pushNamed(AppRoutes.createCompany);

    if (!mounted) return;

    await _loadCompanies();
  }

  void _selectCompany(MembershipModel membership) {
    setState(() {
      _activeCompanyId = membership.company.id;
    });

    Navigator.of(context).pushReplacementNamed(AppRoutes.companyOverview);
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
    });
  }

  void _clearSearch() {
    _searchController.clear();

    setState(() {
      _searchQuery = '';
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CompanyController>();
    final memberships = controller.memberships;

    final query = _searchQuery.trim().toLowerCase();

    final filteredMemberships = memberships.where((membership) {
      final company = membership.company;

      return company.name.toLowerCase().contains(query) ||
          company.slug.toLowerCase().contains(query) ||
          membership.roleInCompany.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Company Selector', showBackButton: true),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.md,
                  AppSpacing.screenMargin,
                  AppSpacing.xl,
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Switch Company', style: AppTextStyles.headlineMd()),

                      const SizedBox(height: AppSpacing.xs),

                      Text(
                        'Select a workspace to continue managing your projects.',
                        style: AppTextStyles.bodySm(),
                      ),

                      const SizedBox(height: AppSpacing.lg),

                      // Search
                      TextField(
                        controller: _searchController,
                        onChanged: _onSearchChanged,
                        style: AppTextStyles.bodyMd(),
                        decoration: InputDecoration(
                          hintText: 'Search companies...',
                          filled: true,
                          fillColor: AppColors.surfaceContainerLow,
                          prefixIcon: const Icon(Icons.search, size: 20),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  onPressed: _clearSearch,
                                  icon: const Icon(Icons.close, size: 18),
                                )
                              : null,
                        ),
                      ),

                      const SizedBox(height: AppSpacing.lg),

                      // Section heading
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'YOUR WORKSPACES',
                            style: AppTextStyles.labelSm(
                              color: AppColors.outline,
                            ).copyWith(letterSpacing: 0.8),
                          ),
                          Text(
                            '${filteredMemberships.length}',
                            style: AppTextStyles.labelSm(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: AppSpacing.md),

                      // Loading state
                      if (controller.isLoading && memberships.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: AppSpacing.xl,
                          ),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      // Error state
                      else if (controller.errorMessage != null &&
                          memberships.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.lg,
                          ),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.error_outline,
                                size: 36,
                                color: Colors.redAccent,
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                controller.errorMessage!,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.bodySm(),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              TextButton(
                                onPressed: _loadCompanies,
                                child: const Text('Try Again'),
                              ),
                            ],
                          ),
                        )
                      // No companies
                      else if (memberships.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.xl,
                          ),
                          child: Center(
                            child: Column(
                              children: [
                                Icon(
                                  Icons.business_outlined,
                                  size: 42,
                                  color: AppColors.outline,
                                ),
                                const SizedBox(height: AppSpacing.md),
                                Text(
                                  'No Workspaces Yet',
                                  style: AppTextStyles.bodyMd(),
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  'Create your first company to get started.',
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles.bodySm(),
                                ),
                              ],
                            ),
                          ),
                        )
                      // No search results
                      else if (filteredMemberships.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.xl,
                          ),
                          child: Center(
                            child: Text(
                              'No workspaces found for "$_searchQuery".',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.bodySm(),
                            ),
                          ),
                        )
                      // Company list
                      else
                        ...filteredMemberships.map((membership) {
                          final company = membership.company;
                          final isSelected = company.id == _activeCompanyId;

                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.sm,
                            ),
                            child: Material(
                              color: AppColors.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(16),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(16),
                                onTap: () => _selectCompany(membership),
                                child: Container(
                                  padding: const EdgeInsets.all(AppSpacing.md),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.primary
                                          : AppColors.outline.withValues(
                                              alpha: 0.2,
                                            ),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 46,
                                        height: 46,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: AppColors.primary.withValues(
                                            alpha: 0.12,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          company.name.isNotEmpty
                                              ? company.name[0].toUpperCase()
                                              : '?',
                                          style: AppTextStyles.bodyMd(
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(width: AppSpacing.md),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              company.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: AppTextStyles.bodyMd(),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              membership.roleInCompany,
                                              style: AppTextStyles.bodySm(),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              company.slug,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: AppTextStyles.labelSm(
                                                color: AppColors.outline,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      const SizedBox(width: AppSpacing.sm),

                                      if (isSelected)
                                        Icon(
                                          Icons.check_circle,
                                          color: AppColors.primary,
                                        )
                                      else
                                        Icon(
                                          Icons.arrow_forward_ios,
                                          size: 16,
                                          color: AppColors.outline,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),

                      const SizedBox(height: AppSpacing.md),

                      // Create company
                      PrimaryButton(
                        title: 'Create New Company',
                        leadingIcon: Icons.add_circle_outline,
                        height: AppSpacing.inputHeight,
                        onPressed: _openCreateCompany,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
