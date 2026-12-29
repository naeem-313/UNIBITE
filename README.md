<p align="center">
  <img src="project%20assest/UNIBITE%20LOGO.png" alt="UNIbite Logo" width="140" />
</p>

<h1 align="center">UNIbite</h1>

<p align="center">
  Smart food recommendation mobile app for university students — budget-based (RM bands), location-aware, and dine-in focused.
</p>

<p align="center">
  <strong>FYP1, UniKL BIMD</strong> · Aqil Wasim Bin Ilias
</p>

---

## Overview

UNIbite helps university students find nearby, budget-friendly meals without guesswork. It combines Malaysian Ringgit (`RM`) price-band filtering, food category browsing, location awareness, and external map navigation to support student dine-in discovery and local vendor visibility.

### In Scope
- Nearby food recommendations & location-aware browsing
- Budget filtering by RM price bands (`RM 1–10`, `RM 10–20`, `RM 20–30`)
- Category discovery (Local, Western, Bread & Dessert, Drinks)
- Hot deals, suggestions, and favourites
- Map deep-link navigation via external maps
- User authentication (Email & Google Sign-In) and profile management with avatar upload

### Out of Scope
- Online payments, ordering, or food delivery
- Real-time pricing APIs
- Nationwide coverage

---

## Repository Structure

```text
unibite-app-project-/
├── project assest/                # Raw food imagery & UNIbite logo assets
│   ├── filter rm1-10/             # Budget meal images (RM 1 – 10)
│   ├── filter rm10-20/            # Mid-range meal images (RM 10 – 20)
│   ├── filter rm20-30/            # Higher-range meal images (RM 20 – 30)
│   ├── local/
│   ├── western/
│   ├── bread&dessert/
│   └── drinks/
└── unibite-main/
    ├── app/                       # Legacy Android Kotlin / Jetpack Compose starter (reference only)
    ├── AGENTS.md                  # Architecture & contributor notes
    └── unibite_app/               # Active Flutter application
        ├── android/               # Android platform config
        ├── ios/                   # iOS platform config
        ├── assets/                # Normalized app assets (logo, splash, icons, food)
        ├── build_output/          # Pre-built release APK (unibite_v1.0.0_release.apk)
        ├── docs/                  # Setup guides (SUPABASE_SETUP.md)
        ├── lib/                   # Flutter source code (MVVM + Repository)
        ├── supabase/              # Database schema, config & migrations
        └── test/                  # 19 unit & widget test files
```

---

## App Architecture & Features

The active Flutter app (`unibite-main/unibite_app/`) follows a layered **MVVM + Repository** architecture:

```text
lib/
├── core/                  # App bootstrap & Supabase config
├── data/
│   ├── models/            # API DTOs
│   ├── repositories/      # Repositories (single source of truth)
│   └── services/          # Location, Supabase, and data services
├── domain/
│   └── models/            # Domain models (FoodItem, Vendor, PriceBand, etc.)
└── ui/
    ├── core/              # Theme & reusable widgets
    ├── routing/           # go_router navigation config
    └── features/
        ├── splash/        # Splash screen
        ├── welcome/       # Onboarding welcome flow
        ├── login/ & auth/ # Email & Google authentication
        ├── main_menu/     # Main menu hub
        ├── home/          # Home feed
        ├── filter/        # RM budget filter & budget meals
        ├── discover/      # Categories, hot deals, suggestions & favourites
        ├── food_detail/   # Meal details & map directions
        └── account/       # Profile, avatar upload, info & terms
```

---

## Tech Stack

| Layer | Technologies |
|-------|--------------|
| Framework | Flutter 3.x (Dart SDK `^3.10.0`), Material 3 |
| State & Routing | `provider`, `go_router` |
| Backend & Auth | `supabase_flutter`, `google_sign_in` |
| Location & Maps | `geolocator`, `url_launcher` |
| Media & UI | `image_picker`, `google_fonts`, `flutter_svg`, `cupertino_icons` |
| Networking & i18n | `http`, `intl` (`RM` formatting & localization support) |
| Testing | `flutter_test`, `integration_test`, `flutter_lints` |

---

## Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `^3.10.0`)
- Android Studio / Xcode (for running on an emulator or device)
- A Supabase project if you want to connect your own backend (see [`unibite-main/unibite_app/docs/SUPABASE_SETUP.md`](unibite-main/unibite_app/docs/SUPABASE_SETUP.md))

### Run the App

```bash
cd unibite-main/unibite_app
flutter pub get
flutter run
```

To run against your own Supabase project and Google OAuth client, pass values via `--dart-define`:

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your_anon_public_key \
  --dart-define=GOOGLE_WEB_CLIENT_ID=your_google_web_client_id
```

> Grant location permission when prompted for distance-aware recommendations. Without it, the app still renders the food catalog.

### Pre-built Android APK

A release build is included at:

```text
unibite-main/unibite_app/build_output/unibite_v1.0.0_release.apk
```

---

## Testing & Analysis

```bash
cd unibite-main/unibite_app
flutter analyze
flutter test
```

---

## Documentation

- **Flutter App Guide:** [`unibite-main/unibite_app/README.md`](unibite-main/unibite_app/README.md)
- **Supabase Setup:** [`unibite-main/unibite_app/docs/SUPABASE_SETUP.md`](unibite-main/unibite_app/docs/SUPABASE_SETUP.md)
- **Project Notes:** [`unibite-main/AGENTS.md`](unibite-main/AGENTS.md)
