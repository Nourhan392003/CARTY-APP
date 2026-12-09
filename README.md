# Cartzy — Flutter Shopping App UI (Onboarding, Auth, API-Backed Home)

A Flutter shopping-app front end: an animated onboarding flow, login and register screens, and a signed-in shell with four tabs (home, cart, favourites, profile). The home tab loads its category list from a live REST API.

**Repo:** https://github.com/Nourhan392003/CARTY-APP

## What it is and the problem it solves

This is a UI build, not a working store. It was written to practise the parts of a shopping app that are easy to get wrong before any checkout exists: an onboarding flow that ends in the right place, form validation on the auth screens, a tabbed shell that keeps each tab's state, and a network call whose loading and error states are handled instead of leaving a blank screen.

What is built: onboarding, auth screens, the tab shell, and the home tab wired to a public demo API. What is not: the cart is a static layout, and the favourites and profile tabs are placeholders. There is no checkout and no payment step.

## Tech stack

| Layer | What is used | Version |
|---|---|---|
| Framework | Flutter (Material), Dart SDK constraint `^3.6.2` | — |
| HTTP | `http` | ^1.4.0 |
| Local storage | `shared_preferences` (declared, with a helper in `core/storage_helper/` that no screen uses yet) | ^2.5.3 |
| Toasts | `toastification` | ^3.0.3 |
| Onboarding animation | `animate_do` | ^4.2.0 |
| Page indicator | `smooth_page_indicator` | ^1.2.1 |
| SVG icons | `flutter_svg` | ^2.2.0 |
| Splash generation | `flutter_native_splash` | ^2.4.4 |
| Icons | `cupertino_icons` | ^1.0.8 |
| Lints | `flutter_lints` (dev) | ^5.0.0 |

`pubspec.yaml` also lists `skeletonizer`; nothing in `lib/` uses it yet.

## Requirements

- A Flutter SDK whose Dart is **3.6.2 or newer** (see `environment` in `pubspec.yaml`). Check with `flutter --version`.
- An Android emulator, an iOS simulator, or a physical device.
- An internet connection: the category list is fetched over HTTP when the home tab opens.

## Run it locally

1. Clone the repository:

   ```bash
   git clone https://github.com/Nourhan392003/CARTY-APP.git
   cd CARTY-APP
   ```

2. Install packages:

   ```bash
   flutter pub get
   ```

3. Start a device or emulator, then:

   ```bash
   flutter run
   ```

To regenerate the native splash artwork after editing `flutter_native_splash.yaml`:

```bash
dart run flutter_native_splash:create
```

## Configuration

There are no environment variables and no API key. One external endpoint:

| What | Where |
|---|---|
| Base API | `https://api.escuelajs.co` — `GET /api/v1/categories/` |
| Called from | `lib/core/data/remote_data/home_api.dart` |

`lib/core/constants/app_apis.dart` holds shared API constants but is currently empty; the URL is built inside `HomeApi`. Assets are declared in `pubspec.yaml` under `assets/icons/` and `assets/image/`.

## How to use it

1. **Onboarding** — swipe through the intro pages; the dots track the position and the content fades in with `animate_do`. Continue to the auth screens.
2. **Login / Register** — form fields with email and password validators from `core/utils/validator_functions.dart`; a valid form navigates on to the shell.
3. **Shell** — a fixed bottom navigation bar with Home, Cart, Favorite and Profile. Each tab is kept in a list of widgets, so switching tabs does not rebuild the others from scratch.
4. **Home** — a `FutureBuilder` calls the categories endpoint: a progress indicator while waiting, an error message if the call fails, and the category tabs once the data arrives.
5. **Cart** — a hardcoded sample row (a product name and `EGP 1000`) with quantity and remove buttons that have no handlers yet. Nothing can be added to it.
6. **Favorite / Profile** — placeholders.

## Project structure

```
lib/
  main.dart                      Entry point and route table
  core/
    common/widget/               Reusable form text field
    constants/                   API constants, storage keys
    data/remote_data/            HomeApi: the HTTP call and JSON parsing
    dialogs/                     Dialog and toast helpers
    model/response/              CategoryResponse model
    storage_helper/              shared_preferences wrapper
    utils/                       Colours, text styles, validators
  feature/
    onboarding/                  Onboarding screen
    auth/view/                   Login and register screens
    app_section/                 Signed-in shell with the bottom navigation
    home/                        Home screen, tab widgets, category tabs
    cart/                        Cart layout
    favorite/                    Placeholder
    profile/                     Placeholder
```

## Tests

There are no tests in this repository: no `test/` directory, no test dependencies beyond the default `flutter_test`, and no CI. Verification is manual:

1. `flutter run` and complete onboarding.
2. Submit the login and register forms empty to confirm validation fires.
3. On the home tab, confirm the progress indicator is replaced by categories from the API; switch the device network off and reopen the tab to confirm the error state shows instead of a crash.
4. Switch between the four tabs and confirm each keeps its state.
