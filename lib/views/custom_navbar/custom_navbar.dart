import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import 'dashboard/home_dashboard/home_dashboard_screen.dart';
import 'profile/user_profile/user_profile_screen.dart';
import 'projects/projects_main/projects_main_screen.dart';
import 'tasks/all_tasks/all_tasks_screen.dart';
import 'widgets/bottom_nav_item.dart';

class CustomNavBar extends StatefulWidget {
  final int initialIndex;

  const CustomNavBar({super.key, this.initialIndex = 0});

  static final ValueNotifier<int> selectedTabIndex = ValueNotifier<int>(0);

  static void setTab(int index) {
    if (index < 0 || index > 3) return;
    selectedTabIndex.value = index;
  }

  @override
  State<CustomNavBar> createState() => _CustomNavBarState();
}

class _CustomNavBarState extends State<CustomNavBar> {
  @override
  void initState() {
    super.initState();
    CustomNavBar.selectedTabIndex.value = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: CustomNavBar.selectedTabIndex,
      builder: (context, currentIndex, _) {
        return Scaffold(
          backgroundColor: AppColors.surface,
          body: IndexedStack(
            index: currentIndex,
            children: [
              HomeDashboardScreen(
                onViewAllTasksTap: () => CustomNavBar.setTab(2),
                onViewAllProjectsTap: () => CustomNavBar.setTab(1),
              ),
              const ProjectMainScreen(),
              const AllTasksScreen(),
              const UserProfileScreen(),
            ],
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.96),
              border: Border(
                top: BorderSide(
                  color: AppColors.primaryWhite.withValues(alpha: 0.05),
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
                    BottomNavItem(
                      icon: Icons.dashboard_outlined,
                      activeIcon: Icons.dashboard,
                      label: 'Home',
                      isActive: currentIndex == 0,
                      onTap: () => CustomNavBar.setTab(0),
                    ),
                    BottomNavItem(
                      icon: Icons.folder_outlined,
                      activeIcon: Icons.folder,
                      label: 'Projects',
                      isActive: currentIndex == 1,
                      onTap: () => CustomNavBar.setTab(1),
                    ),
                    BottomNavItem(
                      icon: Icons.task_alt_outlined,
                      activeIcon: Icons.task_alt,
                      label: 'Tasks',
                      isActive: currentIndex == 2,
                      onTap: () => CustomNavBar.setTab(2),
                    ),
                    BottomNavItem(
                      icon: Icons.account_circle_outlined,
                      activeIcon: Icons.account_circle,
                      label: 'Profile',
                      isActive: currentIndex == 3,
                      onTap: () => CustomNavBar.setTab(3),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
