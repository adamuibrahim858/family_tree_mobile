import 'package:flutter/material.dart';

class HomeBottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onDestinationSelected;

  const HomeBottomNavigation({
    super.key,
    required this.selectedIndex,
    this.onDestinationSelected,
  });

  static void handleNavigation(
    BuildContext context, {
    required int index,
    required int currentIndex,
  }) {
    if (index == currentIndex) return;

    final navigator = Navigator.of(context);
    if (index == 0) {
      navigator.popUntil(
        (route) => route.settings.name == '/home' || route.isFirst,
      );
      return;
    }

    final targetRoute = index == 1 ? '/tree' : '/profile';
    navigator.pushNamedAndRemoveUntil(
      targetRoute,
      (route) => route.settings.name == '/home' || route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFEEF2EF),
            width: 1.2,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 10,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              context: context,
              index: 0,
              selectedIcon: Icons.home_rounded,
              unselectedIcon: Icons.home_outlined,
              label: 'Home',
            ),
            _buildNavItem(
              context: context,
              index: 1,
              selectedIcon: Icons.schema_rounded,
              unselectedIcon: Icons.schema_outlined,
              label: 'Tree',
            ),
            _buildNavItem(
              context: context,
              index: 2,
              selectedIcon: Icons.person_rounded,
              unselectedIcon: Icons.person_outline_rounded,
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required int index,
    required IconData selectedIcon,
    required IconData unselectedIcon,
    required String label,
  }) {
    final isSelected = selectedIndex == index;

    return InkWell(
      onTap: () {
        if (onDestinationSelected != null) {
          onDestinationSelected!(index);
        } else {
          handleNavigation(
            context,
            index: index,
            currentIndex: selectedIndex,
          );
        }
      },
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: isSelected
            ? const EdgeInsets.symmetric(horizontal: 26, vertical: 8)
            : const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFEDF7F2) : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? selectedIcon : unselectedIcon,
              color: isSelected ? const Color(0xFF285842) : const Color(0xFF4A5550),
              size: 22,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? const Color(0xFF285842) : const Color(0xFF4A5550),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
