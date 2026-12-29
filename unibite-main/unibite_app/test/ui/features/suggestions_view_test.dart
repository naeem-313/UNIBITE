import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/ui/features/discover/views/suggestions_view.dart';

void main() {
  testWidgets('SuggestionsView renders all elements and navigates correctly', (
    tester,
  ) async {
    String? navigatedPath;

    final router = GoRouter(
      initialLocation: '/suggestions',
      routes: [
        GoRoute(
          path: '/suggestions',
          builder: (context, _) => const SuggestionsView(),
        ),
        GoRoute(
          path: '/home',
          builder: (_, _) {
            navigatedPath = '/home';
            return const Scaffold(body: Text('Home Page'));
          },
        ),
        GoRoute(
          path: '/food/:id',
          builder: (context, state) {
            final id = state.pathParameters['id'];
            navigatedPath = '/food/$id';
            return Scaffold(body: Text('Food Page: $id'));
          },
        ),
      ],
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    // Verify title and subtitle exist
    expect(find.text('SUGGESTIONS'), findsOneWidget);
    expect(
      find.text('Suggestions Food you might love to see..'),
      findsOneWidget,
    );

    // Verify grid items exist (should be 8 suggestions, 4 built in 800x600 viewport + 1 back button + 5 bottom nav buttons = 10)
    expect(find.byType(GestureDetector), findsNWidgets(10));

    // Tap on the first grid item (Nasi Kandar)
    final gridItems = find.byType(GestureDetector);
    // index 0 is the back button (top left), index 1 is the first card
    await tester.tap(gridItems.at(1));
    await tester.pumpAndSettle();

    // Verify correct navigation to food details page
    expect(navigatedPath, equals('/food/nasi_kandar'));

    // Go back to suggestions page
    router.go('/suggestions');
    await tester.pumpAndSettle();

    // Tap on the back button at top-left
    await tester.tap(find.byType(GestureDetector).first);
    await tester.pumpAndSettle();

    // Verify correct navigation back to home page
    expect(navigatedPath, equals('/home'));
  });
}
