
## Run
- `flutter run` (defaults: local, jsonplaceholder.typicode.com)
- `flutter run --dart-define=USE_FAKES=true` (no network, two fake users)
- `flutter run --dart-define-from-file=env/local.json`
- `flutter build apk --release --dart-define-from-file=env/prod.json`