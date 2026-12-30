import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../layout/unibite_layout.dart';

enum UnibiteTab { none, filter, spinWheel, home, favorite, moments, account }

class UnibiteBottomNav extends StatelessWidget {
  const UnibiteBottomNav({super.key, required this.activeTab});

  final UnibiteTab activeTab;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Center(
      child: Container(
        width: scale(400),
        height: scale(52),
        decoration: BoxDecoration(
          color: unibiteNavGray,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: () => _go(context, UnibiteTab.filter),
              icon: Icon(
                activeTab == UnibiteTab.filter
                    ? Icons.explore
                    : Icons.explore_outlined,
                size: scale(32),
                color: _color(activeTab, UnibiteTab.filter),
              ),
            ),
            IconButton(
              onPressed: () => _go(context, UnibiteTab.spinWheel),
              icon: Icon(
                activeTab == UnibiteTab.spinWheel
                    ? Icons.play_circle
                    : Icons.play_circle_outline,
                size: scale(32),
                color: _color(activeTab, UnibiteTab.spinWheel),
              ),
            ),
            IconButton(
              onPressed: () => _go(context, UnibiteTab.home),
              icon: Icon(
                activeTab == UnibiteTab.home ? Icons.home : Icons.home_outlined,
                size: scale(32),
                color: _color(activeTab, UnibiteTab.home),
              ),
            ),
            IconButton(
              onPressed: () => _go(context, UnibiteTab.favorite),
              icon: Icon(
                activeTab == UnibiteTab.favorite
                    ? Icons.favorite
                    : Icons.favorite_border,
                size: scale(32),
                color: _color(activeTab, UnibiteTab.favorite),
              ),
            ),
            IconButton(
              tooltip: 'Moments',
              onPressed: () => _go(context, UnibiteTab.moments),
              icon: Icon(
                activeTab == UnibiteTab.moments
                    ? Icons.star
                    : Icons.star_border,
                size: scale(32),
                color: _color(activeTab, UnibiteTab.moments),
              ),
            ),
            IconButton(
              onPressed: () => _go(context, UnibiteTab.account),
              icon: Icon(
                activeTab == UnibiteTab.account
                    ? Icons.account_circle
                    : Icons.account_circle_outlined,
                size: scale(32),
                color: _color(activeTab, UnibiteTab.account),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _color(UnibiteTab current, UnibiteTab tab) {
    if (current == UnibiteTab.none || current == tab) {
      return const Color(0xFF1D1B20);
    }
    return const Color(0xFF1D1B20).withValues(alpha: 0.72);
  }

  void _go(BuildContext context, UnibiteTab tab) {
    if (activeTab == tab) return;
    final path = switch (tab) {
      UnibiteTab.filter => '/filter',
      UnibiteTab.spinWheel => '/spin-wheel',
      UnibiteTab.home => '/home',
      UnibiteTab.favorite => '/favourites',
      UnibiteTab.moments => '/moments',
      UnibiteTab.account => '/account',
      UnibiteTab.none => '/home',
    };
    context.push(path);
  }
}
