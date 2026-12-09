# WatchLog — a Flutter TV series tracker

WatchLog is a multi-screen Flutter app that loads TV shows from the TVMaze API and keeps your own watch list on a CRUD backend, and keeps working offline from a local cache — built as Lab 2 of the KBTU Mobile Development course.

| ![list](docs/list.png) | ![offline](docs/offline.png) |
|---|---|

## Run it

```
flutter pub get
flutter run --dart-define=USE_FAKES=true      # no network needed
flutter run --dart-define-from-file=env/prod.json
```

Release APK (arm64): see **Releases** → v1.0.1 — install on any Android phone.

## Architecture (five lines)

- `features/{account,shows,watchlist}/` — models, data (repository + fake), state (ChangeNotifier) per feature
- `core/api/` — ApiClient: Uri.https, 10 s timeout, sealed ApiException
- repositories behind interfaces; fakes for tests and demo mode
- storage: secure storage (token), file cache (shows)
- `flutter test`: 109 tests — models, error mapping, one widget test

## Decisions

- **provider over setState** — the same list and settings are read on several screens; one ChangeNotifier per feature keeps the state in one place and testable without widgets.
- **Repository takes an `http.Client`** — so tests and demo mode inject a fake client instead of hitting the network.
- **Fakes first** — `USE_FAKES=true` runs the whole app without a backend; the next project starts from the fake repository.

## Team

| Area | Owner | Reviewer |
|---|---|---|
| [feature] | [name] | [name] |
| [feature] | [name] | [name] |
