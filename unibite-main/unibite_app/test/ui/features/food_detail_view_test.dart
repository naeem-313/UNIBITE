import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/domain/models/food_item.dart';
import 'package:unibite_app/domain/models/geo_point.dart';
import 'package:unibite_app/domain/models/vendor.dart';
import 'package:unibite_app/ui/features/food_detail/views/food_detail_view.dart';

void main() {
  const dummyItem = FoodItem(
    id: 'nasi_kukus_ayam_berempah',
    name: 'Nasi Kukus Ayam Berempah',
    price: 9.0,
    imageAsset: 'assets/food/rm1_10/nasi_lemak.jpeg', // dummy asset
    description:
        'Nasi kukus ayam berempah is a popular Malaysian dish made with steamed rice and fried chicken.',
    rating: 4.5,
    distanceMeters: 1000,
    vendor: Vendor(
      id: 'nasi_kukus',
      name: 'Nasi Kukus',
      location: GeoPoint(latitude: 3.1685, longitude: 101.6963),
    ),
  );

  testWidgets(
    'FoodDetailView renders correct layout and responds to back/favorite taps',
    (tester) async {
      String? navigatedPath;

      final router = GoRouter(
        initialLocation: '/food/nasi_kukus_ayam_berempah',
        routes: [
          GoRoute(
            path: '/food/:id',
            builder: (context, _) => const FoodDetailView(item: dummyItem),
          ),
          GoRoute(
            path: '/home',
            builder: (_, _) {
              navigatedPath = '/home';
              return const Scaffold(body: Text('Home Page'));
            },
          ),
        ],
      );

      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();

      // Verify Title and Price are displayed
      expect(find.text('Nasi Kukus Ayam Berempah'), findsOneWidget);
      expect(find.text('RM 9.00'), findsOneWidget);

      // Verify Description is displayed
      expect(
        find.text(
          'Nasi kukus ayam berempah is a popular Malaysian dish made with steamed rice and fried chicken.',
        ),
        findsOneWidget,
      );

      // Verify Vendor Details (Name, Distance, Rating) are displayed
      expect(find.text('Nasi Kukus'), findsOneWidget);
      expect(find.text('1KM'), findsOneWidget);
      expect(find.text('Rating'), findsOneWidget);
      expect(find.text('4.5'), findsOneWidget);
      expect(find.text('See Location'), findsOneWidget);

      // Verify Favorite toggle heart icon changes state (detail button + bottom nav)
      expect(find.byIcon(Icons.favorite), findsOneWidget);
      await tester.tap(find.byIcon(Icons.favorite));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.favorite), findsNothing);
      expect(find.byIcon(Icons.favorite_border), findsNWidgets(2));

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
