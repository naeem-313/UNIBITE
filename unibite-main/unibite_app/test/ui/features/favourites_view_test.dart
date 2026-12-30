import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:unibite_app/data/repositories/food_repository.dart';
import 'package:unibite_app/data/services/local_food_service.dart';
import 'package:unibite_app/ui/core/widgets/unibite_horizontal_food_card.dart';
import 'package:unibite_app/ui/features/discover/views/favourites_view.dart';

void main() {
  testWidgets('FavouritesView renders horizontal cards and navigates', (
    tester,
  ) async {
    String? navigatedPath;
    final repo = FoodRepository(foodService: LocalFoodService());

    final router = GoRouter(
      initialLocation: '/favourites',
      routes: [
        GoRoute(
          path: '/favourites',
          builder: (context, _) => const FavouritesView(),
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

    expect(find.text('Favourites'), findsOneWidget);
    expect(find.byType(UnibiteHorizontalFoodCard), findsAtLeastNWidgets(2));

    await tester.tap(find.byType(UnibiteHorizontalFoodCard).first);
    await tester.pumpAndSettle();
    expect(navigatedPath, equals('/food/chicken_chop'));
  });
}
