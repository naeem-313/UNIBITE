# UNIbite — Agent Guide

Smart food recommendation mobile app for **university students** (budget + location + map navigation). FYP1, UniKL BIMD — AQIL WASIM BIN ILIAS.

## Project skills

| Skill | When to use |
|-------|-------------|
| **unibite-project** | Product scope, features, limitations, FYP context — **read first** |
| flutter-apply-architecture-best-practices | Layered Flutter structure (UI / logic / data) |
| flutter-build-responsive-layout | Phone vs tablet layouts |
| flutter-fix-layout-issues | Overflow, unbounded constraints |
| flutter-setup-declarative-routing | go_router / deep links |
| flutter-setup-localization | EN / MS strings |
| flutter-implement-json-serialization | Food, vendor, user models |
| flutter-use-http-package | REST catalog / recommendations API |
| flutter-add-widget-preview | Widget previews |
| flutter-add-widget-test | Component tests |
| flutter-add-integration-test | End-to-end flows |

Skills live in `.agents/skills/`. Install or update Flutter team skills:

```bash
npx skills add flutter/skills --skill '*' --agent universal --yes
npx skills update
```

Full product description: `.agents/skills/unibite-project/SKILL.md`.

## MCP tools

- **Figma Flutter MCP** — Figma → Flutter widgets, assets, theme extraction
- **figma** — Official Figma MCP (design context, screenshots)

## Repository status

- **Product target:** Flutter
- **Active app:** `unibite_app/` — Flutter 3.x, Material 3, MVVM + Repository, `provider` + `go_router`
- **Legacy:** `app/` — Android Kotlin + Jetpack Compose starter, kept for reference only
- **FYP assets:** copied from `FYP1.zip` into `unibite_app/assets/{food/rm1_10,rm10_20,rm20_30, logo}/`

## Running

```bash
cd unibite_app
flutter pub get
flutter run
flutter analyze     # currently: No issues found
flutter test
```

## Quick product summary

**In:** Nearby recommendations, budget filters (RM bands), map navigation, student-focused dine-in discovery, local vendor visibility.

**Out:** Payments, ordering, delivery, real-time price APIs, nationwide coverage.

**Users:** Uni students on a budget; secondary benefit to campus food vendors.
