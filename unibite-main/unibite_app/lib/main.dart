import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/bootstrap/supabase_bootstrap.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/food_repository.dart';
import 'data/repositories/profile_repository.dart';
import 'data/services/local_food_service.dart';
import 'data/services/location_service.dart';
import 'ui/core/theme/app_theme.dart';
import 'ui/features/account/view_models/profile_view_model.dart';
import 'ui/features/auth/view_models/auth_view_model.dart';
import 'ui/features/home/view_models/home_view_model.dart';
import 'ui/features/main_menu/view_models/main_menu_view_model.dart';
import 'ui/routing/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseBootstrap.initialize();
  runApp(const UnibiteApp());
}

class UnibiteApp extends StatelessWidget {
  const UnibiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    final locationService = LocationService();
    final foodRepo = FoodRepository(foodService: LocalFoodService());
    final authRepo = AuthRepository();
    final profileRepo = ProfileRepository();

    return MultiProvider(
      providers: [
        Provider.value(value: locationService),
        Provider.value(value: foodRepo),
        Provider.value(value: authRepo),
        Provider.value(value: profileRepo),
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(authRepository: authRepo),
        ),
        ChangeNotifierProvider(
          create: (ctx) => ProfileViewModel(
            authRepository: ctx.read<AuthRepository>(),
            profileRepository: ctx.read<ProfileRepository>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => HomeViewModel(
            foodRepository: foodRepo,
            locationService: locationService,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => MainMenuViewModel(foodRepository: foodRepo),
        ),
      ],
      child: Builder(
        builder: (context) {
          final auth = context.watch<AuthViewModel>();
          return MaterialApp.router(
            title: 'UNIbite',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            routerConfig: buildRouter(auth),
          );
        },
      ),
    );
  }
}
