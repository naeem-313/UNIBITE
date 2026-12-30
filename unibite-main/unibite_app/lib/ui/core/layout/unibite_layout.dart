import 'package:flutter/material.dart';

const unibiteBg = Color(0xFFFFF5E5);
const unibiteDarkBg = Color(0xFF1F1610);
const unibiteFilterDarkBg = Color(0xFF3A2416);
const unibiteFilterCardBg = Color(0xFF4D3624);
const unibiteFilterPillBg = Color(0xFF26160C);
const unibiteFilterPillSelected = Color(0xFF8D582C);
const unibiteOrange = Color(0xFFFF9D14);
const unibiteBlue = Color(0xFF2860A0);
const unibitePriceRed = Color(0xFFD61F1F);
const unibiteShockingRed = Color(0xFFD81B23);
const unibiteNavGray = Color(0xFFD9D9D9);
const unibiteVendorGreen = Color(0xFF1E8E3E);
const unibiteDesignWidth = 440.0;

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
  const UnibiteCanvas({super.key, required this.child, this.backgroundColor});

  final Widget child;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isWide = size.width > unibiteDesignWidth;
    final canvasWidth = isWide ? unibiteDesignWidth : size.width;
    final scope = UnibiteLayoutScope._(canvasWidth);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = backgroundColor ?? (isDark ? unibiteDarkBg : unibiteBg);

    return Scaffold(
      backgroundColor: bg,
      body: Center(
        child: _UnibiteLayoutInherited(
          scope: scope,
          child: Container(
            width: canvasWidth,
            height: double.infinity,
            decoration: BoxDecoration(
              color: bg,
              boxShadow: isWide
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.14),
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
