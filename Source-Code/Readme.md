# SignalSync

SignalSync is a frontend-only Flutter starter for an Android app. It uses Material 3
(light and dark themes), Android window-size responsiveness, and local mock data.
There is no backend, database, or network integration.

## Open in VS Code

1. Install the Flutter and Dart extensions and the Flutter SDK.
2. Open `Source-Code/` in VS Code.
3. From `Source-Code/`, run `flutter create --platforms android --project-name signal_sync .`
   to generate the Android runner and Gradle wrapper for your installed Flutter version.
4. Run `flutter pub get`, then press `F5` or run `flutter run`.

The Android SDK must also be installed and configured. The Android runner is generated
locally because Flutter SDK and platform-version details vary by machine.

## Project structure

```text
.vscode/
  extensions.json
  launch.json
  settings.json
lib/
  app.dart
  main.dart
  models/
    mock_data.dart
  screens/
    activity_screen.dart
    dashboard_screen.dart
    devices_screen.dart
    settings_screen.dart
    signal_sync_shell.dart
  theme/
    app_theme.dart
  utils/
    responsive.dart
  widgets/
    page_frame.dart
test/
  widget_test.dart
```

## Responsiveness

`Responsive` (`lib/utils/responsive.dart`) implements Material 3 Android window size
classes:
- **Compact** (`< 600 dp`): bottom `NavigationBar`, single-column layout.
- **Medium** (`600 - 839 dp`): `NavigationRail`, two-column device grid.
- **Expanded** (`>= 840 dp`): extended `NavigationRail`, two-column device grid, and
  wide dashboard cards.
