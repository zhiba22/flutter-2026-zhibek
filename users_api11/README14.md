
## Run
- `flutter run` (defaults: local, jsonplaceholder.typicode.com)
- `flutter run --dart-define=USE_FAKES=true` (no network, two fake users)
- `flutter run --dart-define-from-file=env/local.json`
- `flutter build apk --release --dart-define-from-file=env/prod.json`

## Pre-release checklist
- [+] applicationId is mine, not com.example (build.gradle.kts: kz.zhibek.users)
- [+] namespace and MainActivity package match (the app starts)
- [+] minSdk / targetSdk come from flutter.* (build.gradle.kts)
- [+] versionName / versionCode come from pubspec, bumped to 1.0.1+2 (About screen)
- [+] The release is signed with my key, not the debug one (keytool -printcert in NOTES.md)
- [+] The key and key.properties were never committed (git log grep is empty)
- [+] The key has a backup outside this laptop (NOTES.md)
- [+] INTERNET is in the main manifest (the list loads in the release APK)
- [+] The host is baked in at build time with env/prod.json (About: prod + host)
- [+] No developer switch in release (kDebugMode; no Developer tile in the release APK)
- [+] My app name and icon (screenshot of the home screen)
- [+] My splash, Android 12 included (cold start seen)
- [+] Obfuscated build, symbols archived next to the APK (releases/1.0.1+2/symbols)
- [+] Installed from the file on a real phone over mobile data, offline and denied-permission paths checked (screenshot_about_release.png)

## Quality
- `flutter analyze: `
Analyzing users_api11...                                                
No issues found! (ran in 79.5s)

- `dart format .:` 
Formatted lib\core\env.dart
Formatted lib\features\settings\about_screen.dart
Formatted lib\features\settings\dev_host_dialog.dart
Formatted lib\features\settings\settings_model.dart
Formatted lib\features\settings\settings_screen.dart
Formatted lib\features\users\fake_user_repository.dart
Formatted lib\main.dart
Formatted test\fakes\fake_user_repository.dart
Formatted 40 files (8 changed) in 1.27 seconds.

- `flutter test: `
00:19 +8: All tests passed!

- `tool/check_layers.sh:` (no output)