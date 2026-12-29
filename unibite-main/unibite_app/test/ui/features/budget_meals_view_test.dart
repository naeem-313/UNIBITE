import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/domain/models/price_band.dart';
import 'package:unibite_app/ui/features/filter/models/budget_meals_data.dart';
import 'package:unibite_app/ui/features/filter/views/budget_meals_view.dart';

void main() {
  testWidgets('BudgetMealsView shows title and preview items', (tester) async {
    final data = BudgetMealsData.forBand(PriceBand.rm1to10)!;

    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => BudgetMealsView(data: data),
        ),
      ],
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('BUDGET MEALS'), findsOneWidget);
    expect(find.textContaining('popular Under RM10'), findsOneWidget);
    expect(find.text('NASI LEMAK AYAM'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('view more'),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('view more'), findsOneWidget);
  });
}
