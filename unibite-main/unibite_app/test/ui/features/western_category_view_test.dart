import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:unibite_app/data/repositories/food_repository.dart';
import 'package:unibite_app/data/services/local_food_service.dart';
import 'package:unibite_app/domain/models/food_category.dart';
import 'package:unibite_app/ui/core/widgets/unibite_horizontal_food_card.dart';
import 'package:unibite_app/ui/features/discover/views/category_view.dart';

void main() {
  testWidgets(
    'Western CategoryView renders all elements and navigates correctly',
    (tester) async {
      String? navigatedPath;
      final foodRepository = FoodRepository(foodService: LocalFoodService());

      final router = GoRouter(
        initialLocation: '/western',
        routes: [
          GoRoute(
            path: '/western',
            builder: (context, _) =>
                const CategoryView(category: FoodCategory.western),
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
          value: foodRepository,
          child: MaterialApp.router(routerConfig: router),
        ),
      );
      await tester.pumpAndSettle();

      // Verify title exists
      expect(find.text('Western'), findsOneWidget);

      // Verify category food cards exist
      expect(find.byType(UnibiteHorizontalFoodCard), findsAtLeastNWidgets(2));

      // Tap on the first item (Aglio Olio)
      await tester.tap(find.byType(UnibiteHorizontalFoodCard).first);
      await tester.pumpAndSettle();

      // Verify correct navigation to food details page
      expect(navigatedPath, equals('/food/aglio_olio'));

      // Go back to western category page
      router.go('/western');
      await tester.pumpAndSettle();

      // Tap on the back button at top-left
      final backBtn = find
          .byWidgetPredicate(
            (widget) => widget is GestureDetector && widget.child is Container,
          )
          .first;
      await tester.tap(backBtn);
      await tester.pumpAndSettle();

      // Verify correct navigation back to home page
      expect(navigatedPath, equals('/home'));
    },
  );
}
