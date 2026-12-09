import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_text_styles.dart';
import '../../controllers/navigation_controller.dart';
import '../../views/dashboard/screens/home_dashboard_screen.dart';
import '../../views/projects/screens/projects_list_screen.dart';
import '../states/empty_state_view.dart';

/// Four-tab bottom navigation shell matching Stitch `mobile_tab` layout.
class MainBottomNavShell extends StatelessWidget {
  const MainBottomNavShell({super.key});

  @override
  Widget build(BuildContext context) {
    final currentIndex = context.select<NavigationController, int>(
      (controller) => controller.currentIndex,
    );
    final navController = context.read<NavigationController>();

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: IndexedStack(
        index: currentIndex,
        children: const [
          HomeDashboardScreen(),
          ProjectsListScreen(),
          _ModulePlaceholderTab(
            icon: Icons.task_alt_outlined,
            title: 'Tasks Module',
            subtitle: 'Task screens will be integrated in Module 5.',
          ),
          _ModulePlaceholderTab(
            icon: Icons.account_circle_outlined,
            title: 'Profile & Settings',
            subtitle: 'Profile screens will be integrated in Module 7.',
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface.withValues(alpha: 0.96),
          border: Border(
            top: BorderSide(
              color: AppColors.white.withValues(alpha: 0.05),
            ),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _BottomNavItem(
                  icon: Icons.dashboard_outlined,
                  activeIcon: Icons.dashboard,
                  label: 'Home',
                  isActive: currentIndex == 0,
                  onTap: () => navController.setTab(0),
                ),
                _BottomNavItem(
                  icon: Icons.folder_outlined,
                  activeIcon: Icons.folder,
                  label: 'Projects',
                  isActive: currentIndex == 1,
                  onTap: () => navController.setTab(1),
                ),
                _BottomNavItem(
                  icon: Icons.task_alt_outlined,
                  activeIcon: Icons.task_alt,
                  label: 'Tasks',
                  isActive: currentIndex == 2,
                  onTap: () => navController.setTab(2),
                ),
                _BottomNavItem(
                  icon: Icons.account_circle_outlined,
                  activeIcon: Icons.account_circle,
                  label: 'Profile',
                  isActive: currentIndex == 3,
                  onTap: () => navController.setTab(3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.primary : AppColors.onSurfaceVariant;
    return InkWell(
      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 64, minHeight: 48),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(isActive ? activeIcon : icon, size: 24, color: color),
            const SizedBox(height: 3),
            Text(
              label,
              style: AppTextStyles.labelSm(color: color).copyWith(
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModulePlaceholderTab extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _ModulePlaceholderTab({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: EmptyStateView(
        icon: icon,
        title: title,
        subtitle: subtitle,
      ),
    );
  }
}
