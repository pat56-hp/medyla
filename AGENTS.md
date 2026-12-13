# MEDYLA — Agent guide

Stack: Flutter (Dart), local-first offline-first mobile app.

## Commands

```bash
flutter pub get                                  # install deps
dart run build_runner build --delete-conflicting-outputs  # codegen (Drift/Freezed/Riverpod)
flutter analyze                                   # lint/analyze
flutter test                                      # tests
flutter run                                       # dev
```

Run `flutter analyze` and `flutter test` before declaring any task done.

## Architecture

- `lib/core/` — thème, DI (Riverpod providers)
- `lib/data/` — Drift DB, repositories impl
- `lib/domain/` — entités, repositories (abstract), use cases
- `lib/presentation/` — routes (go_router), screens, widgets

## Conventions

- State management: Riverpod (riverpod_annotation + codegen)
- Database: Drift + SQLite
- Navigation: go_router
- Immutability: freezed for entities
- Strict analysis: very_good_analysis

## Rules

- Do not hand-edit generated files (`*.g.dart`, `*.freezed.dart`); regenerate via build_runner.
- Keep route/screen code under `presentation/`; keep business logic in `domain/`.
- Do not create or edit `android/`/`ios/` by hand; configure via pubspec/config.