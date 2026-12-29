import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:unibite_app/ui/features/account/views/contact_us_view.dart';

void main() {
  testWidgets('ContactUsView shows title and sections', (tester) async {
    final router = GoRouter(
      initialLocation: '/contact_us',
      routes: [
        GoRoute(path: '/contact_us', builder: (_, _) => const ContactUsView()),
      ],
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('CONTACT US'), findsOneWidget);
    expect(find.text('Support Information'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Social Media'),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Social Media'), findsOneWidget);
  });
}
