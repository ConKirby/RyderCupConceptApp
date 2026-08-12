# Adare 2027 Field Guide

A responsive Flutter scaffold for a Ryder Cup visitor guide focused on orientation, transportation, and accessibility.

## Run

```powershell
flutter pub get
flutter run -d chrome
```

The same source supports Android and iOS builds.

## Structure

- `lib/pages/map_page.dart` — filterable OpenStreetMap venue and regional orientation
- `lib/pages/transport_page.dart` — provisional journey patterns and transport modes
- `lib/pages/accessibility_page.dart` — practical access-information structure
- `lib/pages/settings_page.dart` — persistent display, map, motion, and start-page preferences
- `lib/theme/app_theme.dart` — warm paper, green-black ink, moss, brick, cobalt, and brass design tokens

The map uses `flutter_map` with OpenStreetMap tiles. The public OpenStreetMap tile endpoint is appropriate for this scaffold only; select a production tile provider and comply with its usage policy before launch. Transport times, event stops, assistance processes, and venue facilities are deliberately marked as pending. Replace them with confirmed organiser information before release.

The earlier static HTML proof of concept remains at the repository root for reference; Flutter web uses `web/index.html`.
