# Rahhal (رحّال)

A travel guide to Jordan built with Flutter. It covers ten destinations, trip
planning, a toolkit, a demo booking flow and a passport of stamps and badges.

> **Frontend-only portfolio project.** There is no backend. All data comes from
> mock repositories and is stored on the device, so each repository can later be
> swapped for a real REST API without touching the UI.

## Important notes for reviewers

- **Sign in / Sign up is a demo.** It is **not connected to any server or
  database**. Any valid email and password format is accepted, nothing is sent
  anywhere, and the "account" is only saved on the device with
  `shared_preferences`. It exists to show the auth flow and form validation.
- **Bookings are a demo too.** No payment is taken and nothing is reserved.
- **Weather, currency rates and prices are sample data** for planning screens.
- **Language: English only.** Arabic / multi-language support and RTL layout are
  **not implemented**; all text is plain English strings. Real localisation is a roadmap item.
- Destination photos in `assets/images/destinations/` are placeholders from the
  author's collection. Check the licence of any photo before publishing.

## App flow

```
Splash -> Onboarding (first launch, Skip) -> Sign in / Sign up -> Dashboard
          signed-in users go straight from Splash to the Dashboard
```

`DashboardScreen` holds the four tabs and a `BottomNavigationBar` that stays on screen
in every page after sign-in (details, toolkit, budget...). Those pages open inside a
nested `Navigator` placed above the bar:

| Tab | What it does |
|-----|--------------|
| Home | Greeting, search, featured hero, "Continue your trip", top rated, experiences. Toolkit button and notification bell in the header |
| Explore | Search, categories, filter and sort sheet, List / Map toggle, saved shortcut |
| My Trip | Summary, itinerary (drag to reorder, swipe to remove), edit trip, Schedule, Budget, Packing, Bookings |
| Profile | Account, saved places, passport, dark mode, settings, help, sign out |

Each feature has a single entry point: planning tools live in **My Trip**,
general tools in the **Toolkit** (opened from Home), and account pages in
**Profile**.

## Destinations

Petra, Wadi Rum, Dead Sea, Jerash, Ajloun, Amman, Aqaba, Umm Qais, Ma'in Hot
Springs and As-Salt. Each has a description, rating, price per day, suggested
days, best months, highlights, map position and sample weather.

## Screens

| Group | Screens |
|-------|---------|
| Start | Splash, Onboarding, Sign in, Sign up |
| Main | Home, Explore (list + map), My Trip, Profile |
| Places | Destination details, Saved places, Reviews, Write review |
| Toolkit | Weather, Currency, Phrasebook (Arabic phrases with transliteration), Travel guide, Best seasons, Compare, Travel quiz + result |
| Trip | Schedule, Budget, Packing list |
| Booking | Experiences, Book experience, Confirmation, My bookings |
| Account | Passport, Notifications, Edit profile, Settings, Help center |

## Architecture

```
lib/
  core/
    routes/        app_routes.dart (GetX names + pages), app_nav.dart
    storage/       prefs_store.dart (persistence)
    theme/         colors, light / dark ThemeData, text styles
    utils/         validators, formatters, geo helpers
  models/          Destination, TripStop, Review, Booking ...      -> M
  repositories/    abstract contracts + singleton implementations
  controllers/     ChangeNotifier controllers                      -> C
  views/           pages                                           -> V
  widgets/         reusable custom widgets
```

- **MVC:** views render state and forward actions to controllers; controllers
  hold state and talk only to repository interfaces; models are plain data.
- **Provider:** `ChangeNotifier` controllers are registered once in `main.dart`
  and read with `Consumer` or `context.watch` / `context.read`.
- **No StatefulWidget, no `setState`:** every page and widget is a `StatelessWidget`.
  Form fields, the chosen date or rating and similar page state live in small
  controllers (`controllers/page_forms.dart`) that a `ChangeNotifierProvider`
  creates when the page opens and disposes when it closes.
- **Repository + Singleton:** controllers depend on abstract repositories; each
  implementation is a singleton over a singleton data source.
- **GetX navigation:** splash, onboarding and sign in/up use `Get.offAllNamed`.
  After sign-in, pages open in the dashboard's nested Navigator (GetX nested key)
  with `Get.toNamed(route, id: AppRoutes.navId)`, `Get.back(id: ...)` and the
  `AppNav.openTab` helper, so the bottom bar never disappears. Bottom sheets and dialogs use `Get.bottomSheet`
  and `Get.dialog`. Route names and pages live in `core/routes`.
- **Sizer:** sizes use `.w` (widths, heights, spacing, radii) and `.sp` (text and icons) instead of fixed pixel numbers. Heights are based on width so layouts keep their proportions on tall, short and tablet screens.
- **Persistence:** `shared_preferences` stores the trip, favourites, bookings,
  packing list, passport stamps, reviews, notifications, profile, settings and
  theme.
- **Custom widgets:** buttons, cards, chips, skeletons, empty states, rating
  stars and more live in `lib/widgets`.

## Images

Photos are local files named `assets/images/destinations/<id>.jpg` for
`petra`, `wadi-rum`, `dead-sea`, `jerash`, `ajloun`, `amman`, `aqaba`,
`umm-qais`, `main-springs` and `salt`. Replace a file with the same name to
change a photo. If a file is missing, the app falls back to the painted
`SceneArt`.

## Getting started

```bash
flutter create . --platforms=android,ios   # only once, generates platform folders
flutter pub get
flutter run
```

```bash
flutter analyze
flutter test
```

## Roadmap

- [ ] Replace the mock data sources and the demo sign-in with a real REST API
- [ ] Real localisation (Arabic + English) with RTL support
- [ ] Live weather and exchange-rate services
- [x] Local persistence for trip, favourites, bookings and settings

## License

MIT
