import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/ui/features/discover/views/hot_deals_view.dart';

void main() {
  testWidgets('HotDealsView renders redesigned deals and navigates', (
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

    expect(find.text('Hot Deals'), findsOneWidget);
    expect(find.text('Hot deals today 🔥'), findsOneWidget);
    expect(find.text('Student deals'), findsOneWidget);

    await tester.tap(find.text('Ayam Goreng crispy'));
    await tester.pumpAndSettle();
    expect(navigatedPath, equals('/food/muiz_hot_chicken'));

    router.go('/hot_deals');
    await tester.pumpAndSettle();

    await tester.tap(find.byType(GestureDetector).first);
    await tester.pumpAndSettle();
    expect(navigatedPath, equals('/home'));
  });
}
