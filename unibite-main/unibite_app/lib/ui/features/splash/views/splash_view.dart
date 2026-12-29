import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

const _cream = Color(0xFFFFF4E5);
const _white = Color(0xFFFFFFFF);

const _duration = Duration(milliseconds: 2000);
const _holdAfter = Duration(milliseconds: 600);

const _logoAsset = 'assets/logo/unibite_logo.png';
const _blobTRAsset = 'assets/splash/blob_top_right.png';
const _blobBLAsset = 'assets/splash/blob_bottom_left.png';

class SplashView extends StatefulWidget {
  const SplashView({super.key, this.onFinish});

  final VoidCallback? onFinish;

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: _duration,
  )..forward().whenComplete(_scheduleExit);

  Timer? _exitTimer;

  // Background cream circle expands quickly to cover the white screen
  late final Animation<double> _circle = CurvedAnimation(
    parent: _c,
    curve: const Interval(0.0, 0.45, curve: Curves.easeInOutCubic),
  );

  // Synchronized corner blobs scale sequence:
  // Starts small (0.3), pops to peak size (1.25) at t=0.45,
  // rebounds smaller (0.85) at t=0.75, and settles back to rest size (1.0) at t=1.0.
  late final Animation<double> _blobScale =
      TweenSequence<double>([
        TweenSequenceItem(
          tween: Tween<double>(
            begin: 0.3,
            end: 1.25,
          ).chain(CurveTween(curve: Curves.easeOutCubic)),
          weight: 45.0,
        ),
        TweenSequenceItem(
          tween: Tween<double>(
            begin: 1.25,
            end: 0.85,
          ).chain(CurveTween(curve: Curves.easeInOutCubic)),
          weight: 30.0,
        ),
        TweenSequenceItem(
          tween: Tween<double>(
            begin: 0.85,
            end: 1.0,
          ).chain(CurveTween(curve: Curves.easeOutCubic)),
          weight: 25.0,
        ),
      ]).animate(
        CurvedAnimation(
          parent: _c,
          curve: const Interval(0.0, 0.95, curve: Curves.linear),
        ),
      );

  // Logo scale bounce sequence:
  // Starts small (0.6) inside the cream circle, pops to peak size (1.35) at t=0.45,
  // rebounds smaller (0.85) at t=0.75, and settles back to rest size (1.0) at t=1.0.
  late final Animation<double> _logoScale =
      TweenSequence<double>([
        TweenSequenceItem(
          tween: Tween<double>(
            begin: 0.6,
            end: 1.35,
          ).chain(CurveTween(curve: Curves.easeOutCubic)),
          weight: 45.0,
        ),
        TweenSequenceItem(
          tween: Tween<double>(
            begin: 1.35,
            end: 0.85,
          ).chain(CurveTween(curve: Curves.easeInOutCubic)),
          weight: 30.0,
        ),
        TweenSequenceItem(
          tween: Tween<double>(
            begin: 0.85,
            end: 1.0,
          ).chain(CurveTween(curve: Curves.easeOutCubic)),
          weight: 25.0,
        ),
      ]).animate(
        CurvedAnimation(
          parent: _c,
          curve: const Interval(0.10, 0.95, curve: Curves.linear),
        ),
      );

  void _scheduleExit() {
    _exitTimer = Timer(_holdAfter, () {
      if (!mounted) return;
      final cb = widget.onFinish;
      cb != null ? cb() : context.go('/welcome');
    });
  }

  @override
  void dispose() {
    _exitTimer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final minCircle = size.shortestSide * 0.42;
    final maxCircle = size.longestSide * 2.4;
    final logoMaxWidth = size.width * 0.58;

    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final circleSize = minCircle + (maxCircle - minCircle) * _circle.value;

        return Scaffold(
          backgroundColor: _white,
          body: Stack(
            fit: StackFit.expand,
            clipBehavior: Clip.none,
            children: [
              // Expanding central cream circle
              Center(
                child: Container(
                  width: circleSize,
                  height: circleSize,
                  decoration: const BoxDecoration(
                    color: _cream,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              // Synchronized corner blobs with custom scales
              _CornerBlob(
                asset: _blobTRAsset,
                alignment: Alignment.topRight,
                scale: _blobScale.value,
                widthRatio: 0.50,
              ),
              _CornerBlob(
                asset: _blobBLAsset,
                alignment: Alignment.bottomLeft,
                scale: _blobScale.value,
                widthRatio: 0.52,
              ),
              // Elastic bouncing logo in the center
              Center(
                child: Transform.scale(
                  scale: _logoScale.value,
                  child: Image.asset(_logoAsset, width: logoMaxWidth),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CornerBlob extends StatelessWidget {
  const _CornerBlob({
    required this.asset,
    required this.alignment,
    required this.scale,
    required this.widthRatio,
  });

  final String asset;
  final Alignment alignment;
  final double scale;
  final double widthRatio;

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    return Align(
      alignment: alignment,
      child: Transform.scale(
        scale: scale,
        alignment: alignment,
        child: Image.asset(asset, width: screenW * widthRatio),
      ),
    );
  }
}
