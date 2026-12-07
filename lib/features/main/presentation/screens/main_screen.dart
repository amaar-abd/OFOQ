import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ofoq/features/main/presentation/widgets/app_bottom_navigation_bar.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({
    super.key,
    required this.navigationShell,
    required this.hideBottomNavigationBar,
  });

  final StatefulNavigationShell navigationShell;
  final bool hideBottomNavigationBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: hideBottomNavigationBar
          ? null
          : AppBottomNavigationBar(
              currentIndex: navigationShell.currentIndex,
              onDestinationSelected: (index) {
                navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                );
              },
            ),
    );
  }
}
