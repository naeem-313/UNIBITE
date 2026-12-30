import 'package:flutter/material.dart';

const unibiteBg = Color(0xFFFFF5E5);
const unibiteOrange = Color(0xFFFF9D14);
const unibiteBlue = Color(0xFF17579D);
const unibiteBlue90 = Color(0xE617579C);
const unibiteRed = Color(0xFFDA2606);
const unibiteDealRed = Color(0xFFD70000);
const unibiteSoftPink = Color(0xFFFAE2E2);
const unibiteNavGray = Color(0xFFD9D9D9);
const unibiteDarkBg = Color(0xFF211711);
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
  const UnibiteCanvas({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isWide = size.width > unibiteDesignWidth;
    final canvasWidth = isWide ? unibiteDesignWidth : size.width;
    final scope = UnibiteLayoutScope._(canvasWidth);

    return Scaffold(
      backgroundColor: unibiteBg,
      body: Center(
        child: _UnibiteLayoutInherited(
          scope: scope,
          child: Container(
            width: canvasWidth,
            height: double.infinity,
            decoration: BoxDecoration(
              color: unibiteBg,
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
