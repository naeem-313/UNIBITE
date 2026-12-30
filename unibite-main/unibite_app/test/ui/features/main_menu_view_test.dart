import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/data/repositories/food_repository.dart';
import 'package:unibite_app/data/services/local_food_service.dart';
import 'package:unibite_app/domain/models/food_item.dart';
import 'package:unibite_app/domain/models/geo_point.dart';
import 'package:unibite_app/domain/models/vendor.dart';
import 'package:unibite_app/ui/features/main_menu/view_models/main_menu_view_model.dart';
import 'package:unibite_app/ui/features/main_menu/views/main_menu_view.dart';

class MockMainMenuViewModel extends MainMenuViewModel {
  MockMainMenuViewModel({
    required super.foodRepository,
    required List<FoodItem> suggestions,
  }) : _mockSuggestions = suggestions;

  final List<FoodItem> _mockSuggestions;

  @override
  bool get loading => false;

  @override
  List<FoodItem> get suggestions => _mockSuggestions;

  @override
  List<FoodItem> get recommended => _mockSuggestions.take(2).toList();

  @override
  List<FoodItem> get hotDeals => _mockSuggestions.take(2).toList();

  @override
  Future<void> load() async {
    // Complete synchronously
  }
}

void main() {
  testWidgets('MainMenuView renders redesigned Figma sections and bottom nav', (
    tester,
  ) async {
    final foodRepository = FoodRepository(foodService: LocalFoodService());
    final mockFood = FoodItem(
      id: 'nasi_lemak_ayam',
      name: 'Nasi Lemak Ayam',
      price: 8.0,
      imageAsset: 'assets/food/rm1_10/nasi_lemak_ayam.png',
      tags: const ['malaysian', 'rice'],
      vendor: const Vendor(
        id: 'kantin_unikl',
        name: 'Kantin UniKL',
        location: GeoPoint(latitude: 3.1685, longitude: 101.6963),
      ),
    );

    final viewModel = MockMainMenuViewModel(
      foodRepository: foodRepository,
      suggestions: [mockFood, mockFood, mockFood, mockFood],
    );

    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, _) => MainMenuView(viewModel: viewModel),
        ),
        GoRoute(
          path: '/browse',
          builder: (_, _) => const Scaffold(body: Text('Browse Page')),
        ),
        GoRoute(
          path: '/account',
          builder: (_, _) => const Scaffold(body: Text('Account Page')),
        ),
      ],
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.byType(CustomScrollView), findsOneWidget);
    expect(find.text('search for restaurant & food'), findsOneWidget);
    expect(find.text('Quick Filter budget'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('RM1 - RM10'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Recommended'), findsNWidgets(2));

    final hotDealsTitle = find.text('Hot Deals');
    await tester.scrollUntilVisible(
      hotDealsTitle,
      100.0,
      scrollable: find.byType(Scrollable).first,
    );
    expect(hotDealsTitle, findsOneWidget);

    await tester.tap(find.byIcon(Icons.account_circle_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Account Page'), findsOneWidget);
  });
}
