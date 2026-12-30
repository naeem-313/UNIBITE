import 'package:flutter/material.dart';

const unibiteBg = Color(0xFFFFF5E5);
const unibiteOrange = Color(0xFFFF9D14);
const unibiteBlue = Color(0xFF17579D);
const unibiteBlue90 = Color(0xE617579C);
const unibiteRed = Color(0xFFDA2606);
const unibiteDealRed = Color(0xFFD70000);
const unibiteShockingRed = Color(0xFFE53935);
const unibitePriceRed = unibiteDealRed;
const unibiteSoftPink = Color(0xFFFAE2E2);
const unibiteNavGray = Color(0xFFD9D9D9);
const unibiteDarkBg = Color(0xFF211711);
const unibiteDarkSurface = Color(0xFF33261C);
const unibiteDarkSurfaceRaised = Color(0xFF3D2B1D);
const unibiteFilterDarkBg = Color(0xFF211711);
const unibiteFilterPillSelected = Color(0xFF6B493C);
const unibiteFilterPillBg = Color(0xFF211711);
const unibiteFilterCardBg = Color(0xFF2D201B);
const unibiteDesignWidth = 440.0;

bool unibiteIsDark(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark;

Color unibiteCanvasColor(BuildContext context) =>
    unibiteIsDark(context) ? unibiteDarkBg : unibiteBg;

Color unibiteSurfaceColor(BuildContext context) =>
    unibiteIsDark(context) ? unibiteDarkSurface : Colors.white;

Color unibiteRaisedSurfaceColor(BuildContext context) =>
    unibiteIsDark(context) ? unibiteDarkSurfaceRaised : Colors.white;

Color unibitePrimaryTextColor(BuildContext context) =>
    unibiteIsDark(context) ? Colors.white : Colors.black;

class UnibiteLayoutScope {
  UnibiteLayoutScope._(this.canvasWidth);

  final double canvasWidth;

  double scale(double value) => value * canvasWidth / unibiteDesignWidth;

  static UnibiteLayoutScope of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<_UnibiteLayoutInherited>();
    assert(scope != null, 'Wrap screen in UnibiteCanvas');
    return scope!.scope;
  }
}

class _UnibiteLayoutInherited extends InheritedWidget {
  const _UnibiteLayoutInherited({required this.scope, required super.child});

  final UnibiteLayoutScope scope;

  @override
  bool updateShouldNotify(_UnibiteLayoutInherited old) =>
      old.scope.canvasWidth != scope.canvasWidth;
}

class UnibiteCanvas extends StatelessWidget {
  const UnibiteCanvas({
    super.key,
    required this.child,
    this.backgroundColor,
  });

  final Widget child;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isWide = size.width > unibiteDesignWidth;
    final canvasWidth = isWide ? unibiteDesignWidth : size.width;
    final scope = UnibiteLayoutScope._(canvasWidth);
    final canvasColor = backgroundColor ?? unibiteCanvasColor(context);

    return Scaffold(
      backgroundColor: canvasColor,
      body: Center(
        child: _UnibiteLayoutInherited(
          scope: scope,
          child: Container(
            width: canvasWidth,
            height: double.infinity,
            decoration: BoxDecoration(
              color: canvasColor,
              boxShadow: isWide
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.10),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ]
                  : null,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
