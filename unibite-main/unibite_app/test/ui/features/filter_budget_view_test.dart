import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/ui/features/filter/views/filter_budget_view.dart';

void main() {
  testWidgets('FilterBudgetView renders all elements and navigates correctly', (
    tester,
  ) async {
    String? navigatedPath;

    final router = GoRouter(
      initialLocation: '/filter',
      routes: [
        GoRoute(
          path: '/filter',
          builder: (context, _) => const FilterBudgetView(),
        ),
        GoRoute(
          path: '/home',
          builder: (_, _) {
            navigatedPath = '/home';
            return const Scaffold(body: Text('Home Page'));
          },
        ),
        GoRoute(
          path: '/budget_meals',
          builder: (context, state) {
            final band = state.uri.queryParameters['band'];
            navigatedPath = '/budget_meals?band=$band';
            return Scaffold(body: Text('Budget Meals: $band'));
          },
        ),
      ],
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    // Verify title and subtitle exist
    expect(find.text('FILTER BUDGET'), findsOneWidget);
    expect(find.text('Filter meals based on your budget'), findsOneWidget);

    // Verify initial budget cards in the viewport
    expect(find.text('RM 1'), findsOneWidget);
    expect(find.text('RM10'), findsOneWidget);
    expect(find.text('RM 10'), findsOneWidget);

    // Tap on the first budget card (RM 1 - RM 10) while it's visible
    await tester.tap(find.text('RM 1'));
    await tester.pumpAndSettle();

    expect(navigatedPath, equals('/budget_meals?band=rm1to10'));

    // Go back to filter page
    router.go('/filter');
    await tester.pumpAndSettle();

    // Scroll until the RM 30 text is visible in the viewport
    await tester.scrollUntilVisible(
      find.text('RM 30'),
      100.0,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    // Verify the other cards' content
    expect(
      find.text('RM 20'),
      findsNWidgets(2),
    ); // RM 20 appears twice: in card 2 and card 3
    expect(find.text('RM 30'), findsOneWidget);

    // Tap on the back button at top-left (which is a GestureDetector wrapping the back icon container)
    final backBtnFinder = find.byType(GestureDetector).first;
    await tester.tap(backBtnFinder);
    await tester.pumpAndSettle();

    // Verify correct navigation back to home page
    expect(navigatedPath, equals('/home'));
  });
}
