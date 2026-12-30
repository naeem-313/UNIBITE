import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/bootstrap/supabase_bootstrap.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/food_repository.dart';
import 'data/repositories/profile_repository.dart';
import 'data/repositories/moments_repository.dart';
import 'data/services/local_food_service.dart';
import 'data/services/location_service.dart';
import 'ui/core/theme/app_theme.dart';
import 'ui/core/settings/app_settings_view_model.dart';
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
        Provider.value(value: MomentsRepository()),
        ChangeNotifierProvider(create: (_) => AppSettingsViewModel()),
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
          return _AppRouterHost(auth: auth);
        },
      ),
    );
  }
}

class _AppRouterHost extends StatefulWidget {
  const _AppRouterHost({required this.auth});
  final AuthViewModel auth;

  @override
  State<_AppRouterHost> createState() => _AppRouterHostState();
}

class _AppRouterHostState extends State<_AppRouterHost> {
  late final _router = buildRouter(widget.auth);

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppSettingsViewModel>();
    return MaterialApp.router(
      title: 'UNIbite',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: _router,
    );
  }
}
