# CLAUDE.md

Instructions for Claude Code on working with this repository. Only the
invariants that always apply live here.

## Project

Home Assistance is a Flutter client for the home meteo station (ESP32-C3 with
MH-Z19B, BME280/BMP280 and DS3231). It shows live readings, history charts and
an Android home screen widget. The station API is described in
[docs/openapi.yaml](docs/openapi.yaml).

Stack: Flutter, Dart SDK `^3.12`, **Riverpod 3** (DI and shared services),
**Elementary** (screens), go_router, dio, fl_chart, home_widget,
shared_preferences. Platforms: Android (iOS builds, but has no widget).

## Layout

```text
lib/
  core/        config, failures, API client, AsyncState, router
  di/          all Riverpod providers
  theme/       tokens (colors, spacing, type) and ThemeData
  widgets/     design system components
  features/
    connection/   station address: storage and normalization
    station/      readings, history, settings, commands; all screens
    home_widget/  pushes readings to the Android widget
android/app/src/main/kotlin/.../Meteo*.kt   native widget and its background refresh
installer/   release build and delivery to Telegram
```

## Invariants

1. **Clean architecture, feature-first.** Dependencies point inward:
   `presentation → domain ← data`. The domain knows nothing about Flutter, the
   network or the storage.
2. **Riverpod for DI and shared services, Elementary for screens.** A screen
   is Page + WidgetModel + Model. Shared state lives in domain services
   (`LiveStationService`, `DeviceAddressService`). All providers live in
   `lib/di/`.
3. **One widget — one file.** No private widget classes next to the main one.
4. **Widgets do not get the WidgetModel.** Only the page's `build(wm)` reads
   the WM and passes values and callbacks down.
5. **Widgets are not built by methods.** A widget class instead of
   `Widget _buildX()`.
6. **Logic is not in the widget.** Rules in `domain`, screen logic in the WM.
7. **UI is assembled from the design system.** `context.colors`,
   `AppSpacing`, `AppRadii`, `AppSizes`, `AppText`, components from
   `lib/widgets/`. No raw padding numbers or color literals in widgets.
8. **Everything is in English** — comments, identifiers and UI strings.
   A comment is one line (two at most) and names what the code does.
9. **Widget keys are a contract.** `android_home_screen_widget_sink.dart`
   and `MeteoWidgetData.kt` share storage keys and value formats: change both.
10. **Done = verified.** `flutter analyze`, the two DCM commands and
    `flutter test`.
11. **No new dependencies in `pubspec.yaml` without asking.**

## Commands

```bash
flutter pub get
flutter analyze
dcm analyze --fatal-style --fatal-warnings lib test
dcm check-unused-files --fatal-unused lib
flutter test
flutter run --dart-define=METEO_ADDRESS=192.168.0.127   # default address, editable in Settings
dart run installer/build_release_android.dart            # release APK → Telegram bot
```

`.githooks/pre-push` runs the analysis and tests before a push; enable it once
with `git config core.hooksPath .githooks`.
