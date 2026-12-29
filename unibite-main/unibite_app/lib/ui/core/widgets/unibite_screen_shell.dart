import 'package:flutter/material.dart';

import '../layout/unibite_layout.dart';
import 'unibite_back_button.dart';
import 'unibite_bottom_nav.dart';
import 'unibite_header_background.dart';
import 'unibite_screen_title.dart';

/// Screen scaffold with a pinned header (back button + title) that stays put
/// while [child] scrolls beneath it, plus the shared bottom nav.
class UnibiteScreenShell extends StatelessWidget {
  const UnibiteScreenShell({
    super.key,
    required this.title,
    required this.child,
    required this.activeTab,
    this.onBack,
    this.background,
    this.headerHeight = 280,
  });

  final String title;
  final Widget child;
  final UnibiteTab activeTab;
  final VoidCallback? onBack;

  /// Optional background behind the header; defaults to the orange ellipse.
  final Widget? background;
  final double headerHeight;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Stack(
      children: [
        background ?? UnibiteHeaderBackground(height: headerHeight),
        Column(
          children: [
            SafeArea(
              bottom: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: scale(25), top: scale(15)),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: UnibiteBackButton(onTap: onBack),
                    ),
                  ),
                  SizedBox(height: scale(20)),
                  UnibiteScreenTitle(title),
                ],
              ),
            ),
            Expanded(child: child),
          ],
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 15,
          child: UnibiteBottomNav(activeTab: activeTab),
        ),
      ],
    );
  }
}
