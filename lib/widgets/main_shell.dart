import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/strings.dart';
import '../theme.dart';
import 'app_drawer.dart';
import 'app_header.dart';

class MainShell extends StatefulWidget {
  final Widget child;
  final String location;

  const MainShell({
    super.key,
    required this.child,
    required this.location,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  String _titleForLocation(String location) {
    if (location.startsWith('/payment')) return AppStrings.navPayment;
    if (location.startsWith('/services')) return AppStrings.navServices;
    if (location.startsWith('/offers')) return AppStrings.navOffers;
    if (location.startsWith('/more')) return AppStrings.navMore;
    return AppStrings.appName;
  }

  int _indexForLocation(String location) {
    if (location.startsWith('/payment')) return 1;
    if (location.startsWith('/services')) return 2;
    if (location.startsWith('/offers')) return 3;
    if (location.startsWith('/more')) return 4;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final int currentIndex = _indexForLocation(widget.location);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor:
          currentIndex == 0 ? AppColors.primary : AppColors.background,
      appBar: AppHeader(
        title: _titleForLocation(widget.location),
        onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
        onBackTap: widget.location.startsWith('/payment')
            ? () => context.go('/')
            : null,
      ),
      drawer: const AppDrawer(),
      body: widget.child,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: SizedBox(
        width: 68,
        height: 68,
        child: FloatingActionButton(
          elevation: 8,
          shape: const CircleBorder(),
          backgroundColor:
              currentIndex == 2 ? AppColors.primaryDark : AppColors.primary,
          foregroundColor: Colors.white,
          onPressed: () => context.go('/services'),
          child: const Icon(Icons.description_outlined, size: 30),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: AppColors.card,
        surfaceTintColor: Colors.white,
        elevation: 10,
        height: 78,
        padding: EdgeInsets.zero,
        shape: const CircularNotchedRectangle(),
        notchMargin: 7,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              icon: Icons.home_rounded,
              label: AppStrings.navHome,
              isActive: currentIndex == 0,
              onTap: () => context.go('/'),
            ),
            _NavItem(
              icon: Icons.account_balance_wallet_outlined,
              label: AppStrings.navPayment,
              isActive: currentIndex == 1,
              onTap: () => context.go('/payment'),
            ),
            const SizedBox(width: 64),
            _NavItem(
              icon: Icons.local_offer_outlined,
              label: AppStrings.navOffers,
              isActive: currentIndex == 3,
              onTap: () => context.go('/offers'),
            ),
            _NavItem(
              icon: Icons.grid_view_rounded,
              label: AppStrings.navMore,
              isActive: currentIndex == 4,
              onTap: () => context.go('/more'),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color color = isActive ? AppColors.primary : AppColors.textSecondary;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: 3,
              width: isActive ? 30 : 0,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Spacer(),
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
