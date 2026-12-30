import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/food_repository.dart';
import '../../domain/models/food_category.dart';
import '../../domain/models/food_item.dart';
import '../../domain/models/price_band.dart';
import '../features/account/views/account_view.dart';
import '../features/account/views/contact_us_view.dart';
import '../features/account/views/how_it_works_view.dart';
import '../features/account/views/profile_view.dart';
import '../features/account/views/terms_view.dart';
import '../features/auth/view_models/auth_view_model.dart';
import '../features/auth/views/sign_up_view.dart';
import '../features/discover/views/category_view.dart';
import '../features/discover/views/favourites_view.dart';
import '../features/discover/views/hot_deals_view.dart';
import '../features/discover/views/moments_view.dart';
import '../features/discover/views/new_moment_view.dart';
import '../features/discover/views/suggestions_view.dart';
import '../features/discover/views/spin_wheel_view.dart';
import '../features/filter/models/budget_meals_data.dart';
import '../features/filter/views/budget_meals_view.dart';
import '../features/filter/views/filter_budget_view.dart';
import '../features/food_detail/views/food_detail_view.dart';
import '../features/home/view_models/home_view_model.dart';
import '../features/home/views/home_view.dart';
import '../features/login/views/login_view.dart';
import '../features/main_menu/view_models/main_menu_view_model.dart';
import '../features/main_menu/views/main_menu_view.dart';
import '../features/splash/views/splash_view.dart';
import '../features/welcome/views/welcome_view.dart';

FoodCategory? categoryFromQuery(String? value) {
  if (value == null || value.isEmpty) return null;
  for (final c in FoodCategory.values) {
    if (c.name == value) return c;
  }
  return null;
}

PriceBand? bandFromQuery(String? value) {
  if (value == null || value.isEmpty) return null;
  for (final b in PriceBand.values) {
    if (b.name == value) return b;
  }
  return null;
}

const _publicRoutes = <String>{'/', '/welcome', '/login', '/signup'};

GoRouter buildRouter(AuthViewModel auth) {
  return GoRouter(
    initialLocation: '/',
    refreshListenable: auth,
    redirect: (context, state) {
      if (!auth.isBackendEnabled) return null;

      final path = state.matchedLocation;
      final signedIn = auth.isSignedIn;

      if (!signedIn && !_publicRoutes.contains(path)) return '/login';
      if (signedIn &&
          (path == '/' ||
              path == '/welcome' ||
              path == '/login' ||
              path == '/signup')) {
        return '/home';
      }
      return null;
    },
    routes: <RouteBase>[
      GoRoute(path: '/', builder: (_, _) => const SplashView()),
      GoRoute(path: '/welcome', builder: (_, _) => const WelcomeView()),
      GoRoute(path: '/login', builder: (_, _) => const LoginView()),
      GoRoute(path: '/signup', builder: (_, _) => const SignUpView()),
      GoRoute(
        path: '/home',
        builder: (context, _) =>
            MainMenuView(viewModel: context.watch<MainMenuViewModel>()),
      ),
      GoRoute(
        path: '/moments',
        builder: (context, _) => const MomentsView(),
      ),
      GoRoute(
        path: '/moments/new',
        builder: (context, _) => const NewMomentView(),
      ),
      GoRoute(
        path: '/filter',
        builder: (context, state) => FilterBudgetView(
          initialBand: bandFromQuery(state.uri.queryParameters['band']),
        ),
      ),
      GoRoute(
        path: '/budget_meals',
        builder: (context, state) {
          final data = BudgetMealsData.forBand(
            bandFromQuery(state.uri.queryParameters['band']),
          );
          if (data == null) return const FilterBudgetView();
          return BudgetMealsView(data: data);
        },
      ),
      GoRoute(
        path: '/hot_deals',
        builder: (context, _) => const HotDealsView(),
      ),
      GoRoute(
        path: '/favourites',
        builder: (context, _) => const FavouritesView(),
      ),
      GoRoute(
        path: '/suggestions',
        builder: (context, _) => const SuggestionsView(),
      ),
      GoRoute(
        path: '/spin-wheel',
        builder: (context, _) => const SpinWheelView(),
      ),
      GoRoute(
        path: '/local',
        builder: (context, _) =>
            const CategoryView(category: FoodCategory.local),
      ),
      GoRoute(
        path: '/western',
        builder: (context, _) =>
            const CategoryView(category: FoodCategory.western),
      ),
      GoRoute(
        path: '/drinks',
        builder: (context, _) =>
            const CategoryView(category: FoodCategory.drinks),
      ),
      GoRoute(
        path: '/bread_dessert',
        builder: (context, _) =>
            const CategoryView(category: FoodCategory.breadDessert),
      ),
      GoRoute(path: '/account', builder: (context, _) => const AccountView()),
      GoRoute(path: '/profile', builder: (context, _) => const ProfileView()),
      GoRoute(
        path: '/how_it_works',
        builder: (context, _) => const HowItWorksView(),
      ),
      GoRoute(
        path: '/contact_us',
        builder: (context, _) => const ContactUsView(),
      ),
      GoRoute(path: '/terms', builder: (context, _) => const TermsView()),
      GoRoute(
        path: '/browse',
        builder: (context, state) {
          final category = categoryFromQuery(
            state.uri.queryParameters['category'],
          );
          final band = bandFromQuery(state.uri.queryParameters['band']);
          return HomeView(
            viewModel: context.watch<HomeViewModel>(),
            category: category,
            band: band,
          );
        },
      ),
      GoRoute(
        path: '/food/:id',
        builder: (context, state) {
          final extra = state.extra;
          if (extra is FoodItem) return FoodDetailView(item: extra);
          return _FoodDetailLoader(id: state.pathParameters['id']!);
        },
      ),
    ],
  );
}

class _FoodDetailLoader extends StatelessWidget {
  const _FoodDetailLoader({required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final repo = context.read<FoodRepository>();
    return FutureBuilder<FoodItem?>(
      future: repo.getAll().then(
        (list) => list.where((f) => f.id == id).firstOrNull,
      ),
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final item = snap.data;
        if (item == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Food not found')),
          );
        }
        return FoodDetailView(item: item);
      },
    );
  }
}
