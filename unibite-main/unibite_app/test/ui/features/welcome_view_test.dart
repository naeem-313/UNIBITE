import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/ui/features/welcome/views/welcome_view.dart';

void main() {
  testWidgets('WelcomeView renders layout and navigates on tap', (
    tester,
  ) async {
    // Setup a mini test GoRouter to simulate app navigation
    final router = GoRouter(
      initialLocation: '/welcome',
      routes: [
        GoRoute(path: '/welcome', builder: (_, _) => const WelcomeView()),
        GoRoute(
          path: '/login',
          builder: (_, _) => const Scaffold(body: Text('Login Page')),
        ),
      ],
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));

    // Verify Nasi Lemak background image
    expect(find.byType(Image), findsOneWidget);

    // Verify that the description text block is rendered
    expect(
      find.textContaining(
        'UNIbite is a mobile application designed for university students',
      ),
      findsOneWidget,
    );

    // Verify GET STARTED button and arrow
    expect(find.text('GET STARTED'), findsOneWidget);
    expect(find.byType(SvgPicture), findsOneWidget);

    // Tap GET STARTED button
    await tester.tap(find.text('GET STARTED'));
    await tester.pumpAndSettle();

    // Verify navigation succeeds
    expect(find.text('Login Page'), findsOneWidget);
  });
}
