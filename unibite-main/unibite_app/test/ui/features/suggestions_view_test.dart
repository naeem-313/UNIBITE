import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:unibite_app/data/repositories/food_repository.dart';
import 'package:unibite_app/data/services/local_food_service.dart';
import 'package:unibite_app/ui/core/widgets/unibite_horizontal_food_card.dart';
import 'package:unibite_app/ui/features/discover/views/suggestions_view.dart';

void main() {
  testWidgets('SuggestionsView renders Recommended cards and navigates', (
    tester,
  ) async {
    String? navigatedPath;
    final repo = FoodRepository(foodService: LocalFoodService());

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

    await tester.pumpWidget(
      Provider<FoodRepository>.value(
        value: repo,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Recommended'), findsOneWidget);
    expect(find.text('Suggestions You Might Love!'), findsOneWidget);
    expect(find.byType(UnibiteHorizontalFoodCard), findsAtLeastNWidgets(2));

    await tester.tap(find.byType(UnibiteHorizontalFoodCard).first);
    await tester.pumpAndSettle();
    expect(navigatedPath, equals('/food/nasi_lemak'));

    router.go('/suggestions');
    await tester.pumpAndSettle();

    await tester.tap(find.byType(GestureDetector).first);
    await tester.pumpAndSettle();
    expect(navigatedPath, equals('/home'));
  });
}
