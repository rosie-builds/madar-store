import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../state/store_state.dart';
import 'account_screen.dart';
import 'cart_screen.dart';
import 'categories_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'widgets.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.plum,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 108,
              height: 108,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.35), width: 1.5),
              ),
              child: Center(
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(color: AppColors.coral, shape: BoxShape.circle),
                ),
              ),
            ),
            const SizedBox(height: 26),
            const Text(
              'مَدار',
              style: TextStyle(
                fontFamily: 'ElMessiri',
                fontSize: 40,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 1,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'EVERYDAY THINGS, WELL MADE',
              style: TextStyle(
                fontFamily: 'Almarai',
                fontSize: 10.5,
                letterSpacing: 3,
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RootShell extends StatefulWidget {
  const RootShell({super.key});
  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    final pages = [
      HomeScreen(onOpenTab: _go),
      const CategoriesScreen(),
      const FavoritesScreen(),
      const CartScreen(showBack: false),
      const AccountScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              textDirection: state.isAr ? TextDirection.rtl : TextDirection.ltr,
              children: [
                _tab(0, Icons.home_outlined, Icons.home_rounded, t.t('home')),
                _tab(1, Icons.grid_view_outlined, Icons.grid_view_rounded, t.t('categories')),
                _tab(2, Icons.favorite_border_rounded, Icons.favorite_rounded, t.t('favorites')),
                _tab(3, Icons.shopping_bag_outlined, Icons.shopping_bag_rounded, t.t('cart'),
                    badge: state.cartCount),
                _tab(4, Icons.person_outline_rounded, Icons.person_rounded, t.t('account')),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tab(int i, IconData icon, IconData activeIcon, String label, {int badge = 0}) {
    final active = _index == i;
    return Expanded(
      child: InkWell(
        key: ValueKey('tab-$i'),
        onTap: () => _go(i),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(active ? activeIcon : icon,
                    size: 23, color: active ? AppColors.plum : AppColors.muted),
                if (badge > 0)
                  Positioned(
                    right: -7,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                      decoration: BoxDecoration(
                        color: AppColors.coral,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text('$badge',
                          style: const TextStyle(
                              fontFamily: 'Almarai',
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              color: Colors.white)),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Almarai',
                fontSize: 10.5,
                fontWeight: active ? FontWeight.w800 : FontWeight.w400,
                color: active ? AppColors.plum : AppColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
