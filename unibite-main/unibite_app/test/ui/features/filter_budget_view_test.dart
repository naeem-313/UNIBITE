import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:unibite_app/data/repositories/food_repository.dart';
import 'package:unibite_app/data/services/local_food_service.dart';
import 'package:unibite_app/ui/features/filter/views/filter_budget_view.dart';

void main() {
  testWidgets('FilterBudgetView renders dark budget filter and chips', (
    tester,
  ) async {
    String? navigatedPath;
    final repo = FoodRepository(foodService: LocalFoodService());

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
          path: '/food/:id',
          builder: (context, state) {
            final id = state.pathParameters['id'];
            navigatedPath = '/food/$id';
            return Scaffold(body: Text('Food: $id'));
          },
        ),
      ],
    );

    await tester.pumpWidget(
      Provider<FoodRepository>.value(
        value: repo,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Affordable bites near campus'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('RM1 - RM10'), findsOneWidget);
    expect(find.text('RM11 - RM20'), findsOneWidget);
    expect(find.text('RM21 - RM30'), findsOneWidget);

    await tester.tap(find.text('RM1 - RM10'));
    await tester.pumpAndSettle();
    expect(find.text('Nasi Lemak'), findsOneWidget);

    await tester.tap(find.byType(GestureDetector).first);
    await tester.pumpAndSettle();
    expect(navigatedPath, equals('/home'));
  });
}
