import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siterelay/views/companies/company_selector/widgets/company_your_state_widget.dart';
import 'package:siterelay/views/companies/company_selector/widgets/header_widget.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_routes.dart';
import '../../../constants/app_spacing.dart';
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
      if (mounted) {
        _loadCompanies();
      }
    });
  }

  Future<void> _loadCompanies() async {
    final controller = context.read<CompanyController>();

    await controller.getMyCompanies();

    if (!mounted) return;

    if (_activeCompanyId == null && controller.memberships.isNotEmpty) {
      setState(() {
        _activeCompanyId = controller.memberships.first.company!.id;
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
      _activeCompanyId = membership.company!.id;
    });

    Navigator.of(
      context,
    ).pushReplacementNamed(AppRoutes.companyOverview, arguments: membership);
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

    final query = _searchQuery.trim().toLowerCase();

    final memberships = controller.memberships.where((membership) {
      final company = membership.company;

      return company!.name.toLowerCase().contains(query) ||
          company.slug.toLowerCase().contains(query) ||
          membership.roleInCompany.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: 'Company Selector', showBackButton: true),

            // Header and search section.
            SingleChildScrollView(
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
                    HeaderWidget(
                      searchController: _searchController,
                      searchQuery: _searchQuery,
                      onSearchChanged: _onSearchChanged,
                      onClearSearch: _clearSearch,
                    ),
                  ],
                ),
              ),
            ),

            // Company list section.
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  0,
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
                      CompanyYourSpaceWidget(
                        memberships: memberships,
                        isLoading: controller.isLoading,
                        hasCompanies: controller.memberships.isNotEmpty,
                        errorMessage: controller.errorMessage,
                        searchQuery: _searchQuery,
                        activeCompanyId: _activeCompanyId,
                        onRetry: _loadCompanies,
                        onCompanySelected: _selectCompany,
                      ),

                      const SizedBox(height: AppSpacing.md),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // Create company button.
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: PrimaryButton(
          title: 'Create New Company',
          leadingIcon: Icons.add_circle_outline,
          height: AppSpacing.inputHeight,
          onPressed: _openCreateCompany,
        ),
      ),
    );
  }
}
