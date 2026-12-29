import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unibite_app/ui/features/splash/views/splash_view.dart';

void main() {
  testWidgets('SplashView renders expanding circle, blobs, and logo', (
    tester,
  ) async {
    // Build SplashView
    await tester.pumpWidget(MaterialApp(home: SplashView(onFinish: () {})));

    // Verify initial elements exist
    expect(find.byType(Stack), findsWidgets);
    expect(find.byType(Container), findsWidgets); // Central expanding circle
    expect(find.byType(Image), findsWidgets); // Logo and 2 corner blobs

    // 1. Pump 2 seconds to complete the main entry animations
    await tester.pump(const Duration(seconds: 2));

    // 2. Flush microtasks so the animation completion listener runs
    // and registers the 600ms post-animation delay timer
    await tester.pump();

    // 3. Pump 1 second to advance fake time past the 600ms delayed timer
    await tester.pump(const Duration(seconds: 1));

    // 4. Flush microtasks to execute the delay callback
    await tester.pump();
  });
}
