# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

**ribaat** (رباط الحنابلة) is a Flutter application targeting iOS, Android, web, macOS, and Windows.

## Commands

```bash
# Install dependencies
flutter pub get

# Run the app (choose a target device)
flutter run

# Run tests
flutter test

# Run a single test file
flutter test test/widget_test.dart

# Analyze for lint/type errors
flutter analyze

# Build for release
flutter build apk          # Android
flutter build ios          # iOS
flutter build web          # Web
```

## Architecture

The project is in early development but now has app-wide routing, theming, and a
Dio-backed API layer:

| Package | Role |
|---|---|
| `provider` | State management |
| `go_router` | Declarative navigation / routing |
| `dio` | HTTP client for API calls |
| `shared_preferences` | Persistent local key-value storage |

As the app grows, structure `lib/` around these layers:
- `lib/features/` — feature folders (screens, widgets, providers per feature)
- `lib/core/` — shared auth state plus API repositories/models
- `lib/util/client.dart` — Dio client and dev/prod API environment config
- `lib/router.dart` — centralized `go_router` configuration

The default API base URL is `http://127.0.0.1:8000/api/v1` in dev. Production
intentionally has no default base URL until go-live; use
`--dart-define=RIBAAT_API_BASE_URL=...` to override either environment. During
backend integration testing, dashboard and lesson routes are intentionally
openable without login so pages can be validated directly.

## Linting

Lints are enforced via `flutter_lints` (see [analysis_options.yaml](analysis_options.yaml)). Run `flutter analyze` before committing. Suppress individual lint violations with `// ignore: rule_name` only when necessary.
