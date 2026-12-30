import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'core/bootstrap/supabase_bootstrap.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/food_repository.dart';
import 'data/repositories/profile_repository.dart';
import 'data/services/local_food_service.dart';
import 'data/services/location_service.dart';
import 'ui/core/settings/app_settings_view_model.dart';
import 'ui/core/theme/app_theme.dart';
import 'ui/features/account/view_models/profile_view_model.dart';
import 'ui/features/auth/view_models/auth_view_model.dart';
import 'ui/features/home/view_models/home_view_model.dart';
import 'ui/features/main_menu/view_models/main_menu_view_model.dart';
import 'ui/features/moments/view_models/moments_view_model.dart';
import 'ui/routing/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseBootstrap.initialize();
  runApp(const UnibiteApp());
}

class UnibiteApp extends StatefulWidget {
  const UnibiteApp({super.key});

  @override
  State<UnibiteApp> createState() => _UnibiteAppState();
}

class _UnibiteAppState extends State<UnibiteApp> {
  late final LocationService _locationService = LocationService();
  late final FoodRepository _foodRepo = FoodRepository(
    foodService: LocalFoodService(),
  );
  late final AuthRepository _authRepo = AuthRepository();
  late final ProfileRepository _profileRepo = ProfileRepository();

  late final AuthViewModel _authViewModel = AuthViewModel(
    authRepository: _authRepo,
  );
  late final AppSettingsViewModel _settingsViewModel = AppSettingsViewModel();
  late final MomentsViewModel _momentsViewModel = MomentsViewModel();
  late final ProfileViewModel _profileViewModel = ProfileViewModel(
    authRepository: _authRepo,
    profileRepository: _profileRepo,
  );
  late final HomeViewModel _homeViewModel = HomeViewModel(
    foodRepository: _foodRepo,
    locationService: _locationService,
  );
  late final MainMenuViewModel _mainMenuViewModel = MainMenuViewModel(
    foodRepository: _foodRepo,
  );

  // Create GoRouter once so theme/settings/favourite changes never reset routes.
  late final GoRouter _router = buildRouter(_authViewModel);

  @override
  void dispose() {
    _router.dispose();
    _authViewModel.dispose();
    _settingsViewModel.dispose();
    _momentsViewModel.dispose();
    _profileViewModel.dispose();
    _homeViewModel.dispose();
    _mainMenuViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider.value(value: _locationService),
        Provider.value(value: _foodRepo),
        Provider.value(value: _authRepo),
        Provider.value(value: _profileRepo),
        ChangeNotifierProvider.value(value: _settingsViewModel),
        ChangeNotifierProvider.value(value: _momentsViewModel),
        ChangeNotifierProvider.value(value: _authViewModel),
        ChangeNotifierProvider.value(value: _profileViewModel),
        ChangeNotifierProvider.value(value: _homeViewModel),
        ChangeNotifierProvider.value(value: _mainMenuViewModel),
      ],
      child: ListenableBuilder(
        listenable: _settingsViewModel,
        builder: (context, _) {
          return MaterialApp.router(
            title: 'UNIbite',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: _settingsViewModel.themeMode,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}
