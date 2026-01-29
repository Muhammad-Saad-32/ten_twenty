import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_assets.dart';

class CustomBottomBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const CustomBottomBar({super.key, required this.navigationShell});

  void _onTap(int index) {
    navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: const BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, AppAssets.dashboardIcon, "Dashboard"),
          _buildNavItem(1, AppAssets.watchIcon, "Watch"),
          _buildNavItem(2, AppAssets.mediaLibraryIcon, "Media Library"),
          _buildNavItem(3, AppAssets.moreIcon, "More"),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, String icon, String label) {
    bool isSelected = navigationShell.currentIndex == index;
    return GestureDetector(
      onTap: () => _onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            icon,
            colorFilter: ColorFilter.mode(
              isSelected ? Colors.white : AppColors.grey,
              BlendMode.srcIn,
            ),
            height: 18,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.grey,
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}