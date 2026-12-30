# SignalSync

SignalSync is a frontend-only Flutter starter for an Android app. It uses Material 3
(light and dark themes), Android window-size responsiveness, and local mock data.
There is no backend, database, or network integration.

## Public-safety visual system

The shared `themes/` tokens style the whole app with a deep navy foundation
(`#163A59`), teal active/connectivity accents (`#087F8C`), amber attention
surfaces (`#9A5700`), and distinct green/red success/error states. Light and dark
themes keep text and control contrast aligned.
Typography uses a clear Material type scale; buttons, text fields, cards, icons,
navigation, and status tiles share consistent shapes and states. `AppSpacing`
provides a 4 dp-based spacing scale used by responsive page padding and screen
components.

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
  dummy_data/
    signal_sync_data.dart
  models/
    activity_item.dart
    authority_report.dart
    device_info.dart
    maintenance_task.dart
    report_tracking_milestone.dart
    signal_location.dart
    signal_sync_role.dart
    traffic_signal_report.dart
  routes/
    app_routes.dart
  screens/
    activity_screen.dart
    authority_report_management_screen.dart
    authority_report_verification_screen.dart
    camera_capture_screen.dart
    citizen_dashboard_screen.dart
    citizen_registration_screen.dart
    dashboard_screen.dart
    devices_screen.dart
    location_selection_screen.dart
    maintenance_team_dashboard_screen.dart
    maintenance_task_details_screen.dart
    onboarding_screen.dart
    report_tracking_screen.dart
    repair_progress_update_screen.dart
    role_login_screen.dart
    role_selection_screen.dart
    settings_screen.dart
    signal_sync_shell.dart
    splash_screen.dart
    traffic_authority_dashboard_screen.dart
    traffic_signal_report_screen.dart
    welcome_screen.dart
  themes/
    app_colors.dart
    app_theme.dart
    app_spacing.dart
  utils/
    responsive.dart
  widgets/
    activity_list_tile.dart
    authority_report_image_preview.dart
    device_list_tile.dart
    info_tip_card.dart
    metric_card.dart
    page_frame.dart
    signal_sync_logo.dart
    signal_photo_preview.dart
    sync_status_card.dart
    traffic_report_illustration.dart
test/
  widget_test.dart
```

### Folder responsibilities

- `screens/` contains complete pages and the adaptive app shell.
- `widgets/` contains reusable UI pieces shared across screens, such as the app
  logo, traffic-report illustrations, tiles, status cards, section headers, and
  page layout.
- `models/` defines typed frontend data shapes and enums without storing sample
  collections.
- `dummy_data/` contains local in-memory sample records for the UI. Replace these
  sources with a repository/API later if the app gains a backend.
- `routes/` centralizes route names and route-to-screen construction.
- `themes/` defines the Material 3 light/dark palette, status colors, and spacing tokens.
- `utils/` holds shared layout helpers, including Android window-size behavior.
- `test/` contains widget tests for navigation, report and maintenance-task
  screens, filtering, and responsive layouts.

The app starts at `/` (`AppRoutes.splash`), which automatically opens
`/welcome`. The welcome screen links to the illustrated `/onboarding` flow and `/login` role
selection. Citizens, traffic authorities, and maintenance teams each get a
role-specific login screen (`/login/citizen`, `/login/traffic-authority`, or
`/login/maintenance-team`). Citizen login links to `/register/citizen`, which
validates a frontend-only registration form and shows a demo success dialog.
Completing or skipping onboarding opens
`AppRoutes.home` (`/home`), where the citizen dashboard offers reporting and
report tracking alongside My Reports, Notifications, and Profile tabs. The
Traffic Authority login provides a frontend-only preview link to the
`/traffic-authority-dashboard` sample operations dashboard. It includes local
report counts, status and weekly charts, and recent sample reports. Its
`Manage reports` action opens a searchable, filterable report list with expandable
details and sample image previews at `/traffic-authority/reports`. Expanded
reports link to a verification screen with citizen details, optional remarks,
Verify/Reject confirmations, and sample-only interactions at
`/traffic-authority/reports/verify`. The citizen dashboard opens
`/report-traffic-signal` for a validated report form with local
photo selection, image previews, replace/remove controls, and a simulated
camera capture/preview flow. Its map location chooser uses sample junction and
coordinate data without requesting device GPS. Submitting only
shows a confirmation preview; no report or photo is uploaded or saved to an
account. My Reports searches the local sample reports and filters by fault type.
The dashboard tracking action and report cards open a responsive sample
timeline with report details, milestone dates, remarks, and pending steps.
The Maintenance Team login provides a frontend-only preview of a dashboard with
assigned tasks, repair status summaries, task lists, and bottom navigation,
using local sample data only. Opening a task displays its report details,
sample-photo preview, location, and authority remarks. The navigation button
shows a demo dialog and does not launch a map application. Task details also
open a repair progress form with Assigned, In Progress, and Resolved choices,
editable notes, a sample after-repair photo preview, and a confirmation dialog.
Confirmations do not save task updates or upload images.
Direct named routes are also
available for `/overview`, `/devices`, `/activity`, and `/settings`.

The onboarding and login screens are UI previews only; they do not submit reports
or authenticate users. Login email/password validation is local to the form, and
the login and password-reset actions display demo feedback without sending data.

## Responsiveness

`Responsive` (`lib/utils/responsive.dart`) implements Material 3 Android window size
classes:
- **Compact** (`< 600 dp`): bottom `NavigationBar`, single-column layout.
- **Medium** (`600 - 839 dp`): `NavigationRail`, two-column device grid.
- **Expanded** (`>= 840 dp`): extended `NavigationRail`, two-column device grid, and
  wide dashboard cards.
