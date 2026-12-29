import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/ui/features/account/views/terms_view.dart';

void main() {
  testWidgets('TermsView shows title and sections', (tester) async {
    final router = GoRouter(
      initialLocation: '/terms',
      routes: [GoRoute(path: '/terms', builder: (_, _) => const TermsView())],
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('Acceptance of Terms'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Recommendation System'),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Recommendation System'), findsOneWidget);
  });
}
