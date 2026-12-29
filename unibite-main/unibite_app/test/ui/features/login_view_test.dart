import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:unibite_app/data/repositories/auth_repository.dart';
import 'package:unibite_app/ui/features/auth/view_models/auth_view_model.dart';
import 'package:unibite_app/ui/features/login/views/login_view.dart';

void main() {
  testWidgets('LoginView renders and navigates to home in demo mode', (
    tester,
  ) async {
    final authRepo = AuthRepository();
    final authVm = AuthViewModel(authRepository: authRepo);

    final router = GoRouter(
      initialLocation: '/login',
      routes: [
        GoRoute(path: '/login', builder: (_, _) => const LoginView()),
        GoRoute(
          path: '/home',
          builder: (_, _) => const Scaffold(body: Text('Home Page Mock')),
        ),
      ],
    );

    await tester.pumpWidget(
      ChangeNotifierProvider<AuthViewModel>.value(
        value: authVm,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsNWidgets(2));
    expect(find.text('To Eat'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));

    await tester.tap(find.text('Login').last);
    await tester.pumpAndSettle();

    expect(find.text('Home Page Mock'), findsOneWidget);
  });
}
