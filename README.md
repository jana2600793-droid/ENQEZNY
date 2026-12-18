# ENQEZNY (إنقذني) – Group GP9
First-aid and emergency guide app (Flutter, Arabic/English, light/dark).

## Setup
1. Install Flutter (stable, Dart >= 3.3). Run `flutter doctor`.
2. In this folder run `./setup.sh` (generates android/ios and adds location/phone permissions).
3. `flutter run` · `flutter test` · `flutter build apk --release`
4. iOS (macOS + Xcode only): `cd ios && pod install`, open `ios/Runner.xcworkspace`, set your Team for signing, then `flutter build ios`.

## Logo
Put the official logo at `assets/logo.png`, add it under `flutter: assets:` in pubspec.yaml, and use it in `Logo` (lib/shared/widgets/widgets.dart). A placeholder icon is used until then.

## Content to complete
- Videos: add verified links (WHO / Red Cross / NHS) in `lib/features/videos/videos_page.dart`. The list is empty on purpose; the app never shows fake videos.
- Medical text in `lib/data/content.dart` must be reviewed by a qualified healthcare professional before release.
- Only Egypt's ambulance number (123) is included. Verify any other number before adding it.

## External services (no API key needed)
OpenStreetMap tiles, Overpass API (nearby places) and Nominatim (manual search). Respect their usage policies; for production traffic use your own tile/geocoding provider.

## Status
Code has not been compiled or tested in the authoring environment (no Flutter SDK there). Run `flutter analyze` and `flutter test` first and fix any issues.
