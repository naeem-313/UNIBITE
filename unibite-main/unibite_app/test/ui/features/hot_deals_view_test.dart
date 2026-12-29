import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/ui/features/discover/views/hot_deals_view.dart';

void main() {
  testWidgets('HotDealsView renders all elements and navigates correctly', (
    tester,
  ) async {
    String? navigatedPath;

    final router = GoRouter(
      initialLocation: '/hot_deals',
      routes: [
        GoRoute(
          path: '/hot_deals',
          builder: (context, _) => const HotDealsView(),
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
    expect(find.text('HOT DEALS'), findsOneWidget);
    expect(find.text('Hot deals today 🔥'), findsOneWidget);

    // Verify grid items exist
    expect(
      find.byType(GestureDetector),
      findsNWidgets(10),
    ); // grid items + back button + home nav button

    // Tap on the first grid item (Muiz Hot Chicken)
    // To make sure we tap a grid item, we tap the first item in the grid builder
    final gridItems = find.byType(GestureDetector);
    // index 0 is the back button (top left), index 1 is the first card
    await tester.tap(gridItems.at(1));
    await tester.pumpAndSettle();

    // Verify correct navigation to food details page
    expect(navigatedPath, equals('/food/muiz_hot_chicken'));

    // Go back to hot deals page
    router.go('/hot_deals');
    await tester.pumpAndSettle();

    // Tap on the back button at top-left
    await tester.tap(find.byType(GestureDetector).first);
    await tester.pumpAndSettle();

    // Verify correct navigation back to home page
    expect(navigatedPath, equals('/home'));
  });
}
