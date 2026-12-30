# UNIbite — Flutter App

Smart food recommendation mobile app for university students. Budget-based (RM bands), location-aware, dine-in focused.

Part of **FYP1, UniKL BIMD** by Aqil Wasim Bin Ilias. See product context in [`../.agents/skills/unibite-project/SKILL.md`](../.agents/skills/unibite-project/SKILL.md).

## Stack

- Flutter 3.x (Material 3)
- `provider` for state/DI · `go_router` for routing
- `http` for REST · `geolocator` for location · `url_launcher` for map deep links
- `intl` for currency (`RM`) and i18n

## Architecture (per `flutter-apply-architecture-best-practices`)

```text
lib/
├── data/
│   ├── models/         # API DTOs (FoodItemApi)
│   ├── repositories/   # FoodRepository — single source of truth
│   └── services/       # LocalFoodService fallback, Supabase-backed catalog, LocationService
├── domain/
│   └── models/         # FoodItem, Vendor, GeoPoint, PriceBand
└── ui/
    ├── core/
    │   ├── theme/      # AppTheme (Material 3, food-friendly seed)
    │   └── widgets/    # FoodCard, PriceBandChipRow
    ├── features/
    │   ├── home/       # Home feed (MVVM)
    │   ├── discover/   # (stub)
    │   ├── food_detail/
    │   └── map/        # (stub)
    └── routing/        # go_router config
```

MVVM rules:

- **Views** are dumb widgets — only layout, animations, routing
- **ViewModels** extend `ChangeNotifier`, expose immutable state + commands
- **Repositories** hide data sources, return **domain models** only
- **Services** are stateless wrappers around APIs / plugins

## Assets

Food images grouped by price band:

```
assets/
├── logo/                  # unibite_logo.png, unibite_logo_alt.png
└── food/
    ├── rm1_10/            # RM 1 – 10 (cheap eats)
    ├── rm10_20/           # RM 10 – 20 (mid-range)
    └── rm20_30/           # RM 20 – 30 (premium)
```

Sourced from `FYP1.zip → project assest/` and normalized (lowercase, underscores).

## Run

```bash
cd unibite_app
flutter pub get
flutter run
```

Grant location permission when prompted. Without it, the home feed still renders the catalog without distance sorting.

## Next steps

| Phase | Skill |
|-------|-------|
| Backend API for catalog | `flutter-use-http-package` |
| Persistent budget pref | Add `shared_preferences` + service |
| EN / MS strings | `flutter-setup-localization` |
| Embedded map | `google_maps_flutter` |
| Tests | `flutter-add-widget-test`, `flutter-add-integration-test` |
