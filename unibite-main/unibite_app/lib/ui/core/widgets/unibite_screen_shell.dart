import 'package:flutter/material.dart';

import '../layout/unibite_layout.dart';
import 'unibite_back_button.dart';
import 'unibite_bottom_nav.dart';
import 'unibite_header_background.dart';
import 'unibite_screen_title.dart';

/// Screen scaffold with a pinned header (optional back button + title) that
/// stays put while [child] scrolls beneath it, plus optional shared bottom nav.
class UnibiteScreenShell extends StatelessWidget {
  const UnibiteScreenShell({
    super.key,
    required this.title,
    required this.child,
    required this.activeTab,
    this.onBack,
    this.background,
    this.headerHeight = 260,
    this.showBackButton = true,
    this.showBottomNav = true,
    this.showTitleUnderline = false,
  });

  final String title;
  final Widget child;
  final UnibiteTab activeTab;
  final VoidCallback? onBack;

  /// Optional background behind the header; defaults to the orange ellipse.
  final Widget? background;
  final double headerHeight;
  final bool showBackButton;
  final bool showBottomNav;
  final bool showTitleUnderline;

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
                  if (showBackButton)
                    Padding(
                      padding: EdgeInsets.only(left: scale(24), top: scale(14)),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: UnibiteBackButton(onTap: onBack),
                      ),
                    )
                  else
                    SizedBox(height: scale(58)),
                  SizedBox(height: scale(12)),
                  UnibiteScreenTitle(title, showUnderline: showTitleUnderline),
                ],
              ),
            ),
            Expanded(child: child),
          ],
        ),
        if (showBottomNav)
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
