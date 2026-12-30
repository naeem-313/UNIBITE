import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/ui/features/account/views/how_it_works_view.dart';

void main() {
  testWidgets('HowItWorksView shows title and sections', (tester) async {
    final router = GoRouter(
      initialLocation: '/how_it_works',
      routes: [
        GoRoute(
          path: '/how_it_works',
          builder: (_, _) => const HowItWorksView(),
        ),
      ],
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('How it works'), findsOneWidget);
    expect(find.text('How UNIbite Works'), findsOneWidget);
    expect(find.text('Introduction'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Food recommendation system'),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Food recommendation system'), findsOneWidget);
  });
}
