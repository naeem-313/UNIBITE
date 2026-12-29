import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/ui/features/discover/views/favourites_view.dart';

void main() {
  testWidgets('FavouritesView renders all elements and navigates correctly', (
    tester,
  ) async {
    String? navigatedPath;

    final router = GoRouter(
      initialLocation: '/favourites',
      routes: [
        GoRoute(
          path: '/favourites',
          builder: (context, _) => const FavouritesView(),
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

    // Verify title exists
    expect(find.text('FAVOURITES'), findsOneWidget);

    // Verify grid items exist (should be 4 favorites + 1 back button + 5 bottom nav buttons = 10)
    expect(find.byType(GestureDetector), findsNWidgets(10));

    // Tap on the first grid item (Mixue Vanilla Boba)
    final gridItems = find.byType(GestureDetector);
    // index 0 is the back button (top left), index 1 is the first card
    await tester.tap(gridItems.at(1));
    await tester.pumpAndSettle();

    // Verify correct navigation to food details page
    expect(navigatedPath, equals('/food/mixue_vanilla_boba'));

    // Go back to favourites page
    router.go('/favourites');
    await tester.pumpAndSettle();

    // Tap on the back button at top-left
    await tester.tap(find.byType(GestureDetector).first);
    await tester.pumpAndSettle();

    // Verify correct navigation back to home page
    expect(navigatedPath, equals('/home'));
  });
}
