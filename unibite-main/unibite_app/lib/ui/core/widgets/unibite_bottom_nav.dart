import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../layout/unibite_layout.dart';

enum UnibiteTab { none, spinwheel, moments, home, favorite, account }

class UnibiteBottomNav extends StatelessWidget {
  const UnibiteBottomNav({super.key, required this.activeTab});

  final UnibiteTab activeTab;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final barBg = isDark ? const Color(0xFF2E241E) : unibiteNavGray;
    final iconColor = isDark ? Colors.white : Colors.black;

    return Center(
      child: Container(
        width: scale(346),
        height: scale(52),
        decoration: BoxDecoration(
          color: barBg,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _NavIcon(
              key: const Key('nav_spinwheel'),
              icon: activeTab == UnibiteTab.spinwheel
                  ? Icons.explore
                  : Icons.explore_outlined,
              size: scale(28),
              color: iconColor,
              active: activeTab == UnibiteTab.spinwheel,
              onTap: () => _go(context, UnibiteTab.spinwheel),
            ),
            _NavIcon(
              key: const Key('nav_moments'),
              icon: activeTab == UnibiteTab.moments
                  ? Icons.play_circle_filled
                  : Icons.play_circle_outline,
              size: scale(28),
              color: iconColor,
              active: activeTab == UnibiteTab.moments,
              onTap: () => _go(context, UnibiteTab.moments),
            ),
            _NavIcon(
              key: const Key('nav_home'),
              icon: activeTab == UnibiteTab.home
                  ? Icons.home
                  : Icons.home_outlined,
              size: scale(30),
              color: iconColor,
              active: activeTab == UnibiteTab.home,
              onTap: () => _go(context, UnibiteTab.home),
            ),
            _NavIcon(
              key: const Key('nav_favorite'),
              icon: activeTab == UnibiteTab.favorite
                  ? Icons.favorite
                  : Icons.favorite_border,
              size: scale(28),
              color: iconColor,
              active: activeTab == UnibiteTab.favorite,
              onTap: () => _go(context, UnibiteTab.favorite),
            ),
            _NavIcon(
              key: const Key('nav_account'),
              icon: activeTab == UnibiteTab.account
                  ? Icons.account_circle
                  : Icons.account_circle_outlined,
              size: scale(28),
              color: iconColor,
              active: activeTab == UnibiteTab.account,
              onTap: () => _go(context, UnibiteTab.account),
            ),
          ],
        ),
      ),
    );
  }

  void _go(BuildContext context, UnibiteTab tab) {
    if (activeTab == tab) return;
    final path = switch (tab) {
      UnibiteTab.spinwheel => '/spinwheel',
      UnibiteTab.moments => '/moments',
      UnibiteTab.home => '/home',
      UnibiteTab.favorite => '/favourites',
      UnibiteTab.account => '/account',
      UnibiteTab.none => '/home',
    };
    context.go(path);
  }
}

class _NavIcon extends StatelessWidget {
  const _NavIcon({
    super.key,
    required this.icon,
    required this.size,
    required this.color,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final double size;
  final Color color;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      splashRadius: 22,
      icon: Icon(
        icon,
        size: size,
        color: active ? color : color.withValues(alpha: 0.85),
      ),
    );
  }
}
