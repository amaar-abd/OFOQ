import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ofoq/core/theme/app_colors.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';

class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBarTheme(
      data: NavigationBarThemeData(
        indicatorColor: AppColors.primary.withAlpha(25),

        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(AppDimensions.radiusCardCompact),
          ),
        ),

        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
          final isSelected = states.contains(WidgetState.selected);

          return IconThemeData(
            color: isSelected ? AppColors.primary : const Color(0xFF8993A2),
            size: AppDimensions.toolbarIconSize,
          );
        }),

        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
          final isSelected = states.contains(WidgetState.selected);

          return TextStyle(
            color: isSelected ? AppColors.primary : const Color(0xFF8993A2),
            fontSize: AppDimensions.textSmall,
            fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
          );
        }),

        elevation: 0,

        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),

      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onDestinationSelected,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: 'home'.tr(),
          ),
          NavigationDestination(
            icon: Icon(Icons.work_outline_rounded),
            selectedIcon: Icon(Icons.work_rounded),
            label: 'jobs'.tr(),
          ),
          NavigationDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description_rounded),
            label: 'applications'.tr(),
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'account'.tr(),
          ),
        ],
      ),
    );
  }
}
