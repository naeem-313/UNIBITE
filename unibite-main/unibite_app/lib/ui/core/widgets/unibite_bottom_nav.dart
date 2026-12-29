import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../layout/unibite_layout.dart';

enum UnibiteTab { none, filter, hot, home, favorite, account }

class UnibiteBottomNav extends StatelessWidget {
  const UnibiteBottomNav({super.key, required this.activeTab});

  final UnibiteTab activeTab;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Center(
      child: Container(
        width: scale(346),
        height: scale(52),
        decoration: BoxDecoration(
          color: Colors.white,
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
              icon: SvgPicture.asset(
                'assets/icons/filter.svg',
                width: scale(29),
                height: scale(27),
                colorFilter: activeTab == UnibiteTab.filter
                    ? const ColorFilter.mode(Colors.black, BlendMode.srcIn)
                    : null,
              ),
            ),
            IconButton(
              onPressed: () => _go(context, UnibiteTab.hot),
              icon: Image.asset(
                'assets/icons/hot.png',
                width: scale(38),
                height: scale(38),
                fit: BoxFit.contain,
                color: _dim(activeTab, UnibiteTab.hot),
                colorBlendMode: _dim(activeTab, UnibiteTab.hot) != null
                    ? BlendMode.srcIn
                    : null,
              ),
            ),
            IconButton(
              onPressed: () => _go(context, UnibiteTab.home),
              icon: Icon(
                activeTab == UnibiteTab.home ? Icons.home : Icons.home_outlined,
                size: scale(33),
                color: activeTab == UnibiteTab.home
                    ? Colors.black
                    : _dim(activeTab, UnibiteTab.home),
              ),
            ),
            IconButton(
              onPressed: () => _go(context, UnibiteTab.favorite),
              icon: Image.asset(
                'assets/icons/favorite.png',
                width: scale(35),
                height: scale(35),
                fit: BoxFit.contain,
                color: _dim(activeTab, UnibiteTab.favorite),
                colorBlendMode: _dim(activeTab, UnibiteTab.favorite) != null
                    ? BlendMode.srcIn
                    : null,
              ),
            ),
            IconButton(
              onPressed: () => _go(context, UnibiteTab.account),
              icon: SvgPicture.asset(
                'assets/icons/account.svg',
                width: scale(33),
                height: scale(32),
                colorFilter: activeTab == UnibiteTab.account
                    ? const ColorFilter.mode(Colors.black, BlendMode.srcIn)
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color? _dim(UnibiteTab current, UnibiteTab tab) {
    if (current == UnibiteTab.none || current == tab) return null;
    return Colors.black.withValues(alpha: 0.4);
  }

  void _go(BuildContext context, UnibiteTab tab) {
    if (activeTab == tab) return;
    final path = switch (tab) {
      UnibiteTab.filter => '/filter',
      UnibiteTab.hot => '/hot_deals',
      UnibiteTab.home => '/home',
      UnibiteTab.favorite => '/favourites',
      UnibiteTab.account => '/account',
      UnibiteTab.none => '/home',
    };
    context.push(path);
  }
}
