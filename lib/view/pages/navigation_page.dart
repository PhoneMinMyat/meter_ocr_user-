import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meter_user/constants/colors.dart';
import 'package:meter_user/constants/strings.dart';
import 'package:meter_user/view/pages/home_page.dart';
import 'package:meter_user/blocs/navigation_bloc.dart';

class NavigationPage extends StatelessWidget {
  const NavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<NavigationBloc>(
      create: (_) => NavigationBloc(),
      child: Scaffold(
        backgroundColor: kBackgroundColor,
        body: Selector<NavigationBloc, int>(
          selector: (_, bloc) => bloc.selectedIndex,
          builder: (context, selectedIndex, _) {
            switch (selectedIndex) {
              case 0:
                return const HomePage();
              case 1:
                return const _PlaceholderPage(title: kNavAnalytics);
              case 2:
                return const _PlaceholderPage(title: kNavComplaint);
              case 3:
                return const _PlaceholderPage(title: kNavProfile);
              default:
                return const HomePage();
            }
          },
        ),
        bottomNavigationBar: const BottomNavBarView(),
      ),
    );
  }
}

// Custom Bottom Navigation Bar View
class BottomNavBarView extends StatelessWidget {
  const BottomNavBarView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<NavigationBloc>();
    return Selector<NavigationBloc, int>(
      selector: (_, bloc) => bloc.selectedIndex,
      builder: (context, selectedIndex, _) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, -4),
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
                  icon: Icons.home_rounded,
                  label: kNavHome,
                  isSelected: selectedIndex == 0,
                  onTap: () => bloc.onTapNavItem(0),
                ),
                _buildNavItem(
                  context: context,
                  index: 1,
                  icon: Icons.bar_chart_rounded,
                  label: kNavAnalytics,
                  isSelected: selectedIndex == 1,
                  onTap: () => bloc.onTapNavItem(1),
                ),
                _buildNavItem(
                  context: context,
                  index: 2,
                  icon: Icons.warning_amber_rounded,
                  label: kNavComplaint,
                  isSelected: selectedIndex == 2,
                  onTap: () => bloc.onTapNavItem(2),
                ),
                _buildNavItem(
                  context: context,
                  index: 3,
                  icon: Icons.person_outline_rounded,
                  label: kNavProfile,
                  isSelected: selectedIndex == 3,
                  onTap: () => bloc.onTapNavItem(3),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required int index,
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: isSelected
            ? const EdgeInsets.symmetric(horizontal: 16, vertical: 8)
            : const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryBlue : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: isSelected
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: Colors.white, size: 22),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: kNavUnselectedColor, size: 22),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: kNavUnselectedColor,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

// Simple Placeholder Page for secondary tabs
class _PlaceholderPage extends StatelessWidget {
  final String title;
  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Text(
          '$title Page',
          style: const TextStyle(fontSize: 18, color: kTextSecondaryColor),
        ),
      ),
    );
  }
}
