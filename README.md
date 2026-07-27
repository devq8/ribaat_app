# Ribaat Flutter App

Ribaat is the Flutter mobile companion for **رباط الحنابلة**, an Arabic-first
Learning Management System. The backend lives in
`/Users/khaledalghanim/Development/Django/ribaat` and is a Django 5.2 LTS
migration from the legacy Laravel Academy LMS.

This Flutter repository currently provides the app foundation and Ribaat design
theme. It does not yet contain the complete student, teacher, course, or
certificate screens.

## Backend Alignment

The app is intended to consume the Django backend once the DRF phase is filled
in. The backend documentation currently describes these domains:

| Backend app | Mobile relevance |
| --- | --- |
| `accounts` | Email login, registration profile fields, password reset, and role-aware dashboard routing. |
| `learning` | Course catalogue, course detail, enrolment, lesson player, progress tracking, program enrolment, and student/teacher dashboards. |
| `certificates` | Certificate templates, issued certificates, UUID verification codes, and eligibility checks exposed by the learning service layer. |
| `landing` | Public site chrome and CMS-managed header/footer content used by current server-rendered pages. |
| `config` | API route aggregation under `api/v1/`, JWT/DRF settings, CORS, i18n, and environment settings. |

The Django API URL files are currently stubs:

```text
api/v1/auth/         -> accounts.api.urls
api/v1/learning/     -> learning.api.urls
api/v1/certificates/ -> certificates.api.urls
```

Until those endpoints are implemented, Flutter API clients should stay thin and
avoid duplicating backend business rules such as enrolment prerequisites,
lecture completion, final exam gates, and certificate eligibility.

## Theme Foundation

The app theme is defined in `lib/theme/ribaat_theme.dart`.

- `RibaatTheme.light` and `RibaatTheme.dark` provide Material `ThemeData`.
- `RibaatThemeTokens` exposes Ribaat-specific design tokens through
  `Theme.of(context).extension<RibaatThemeTokens>()`.
- The palette is based on the attached Ribaat brand/dashboard references:
  muted greens, warm brown accents, paper surfaces, ink text, semantic states,
  compact radii, and subtle shadows.
- IBM Plex Sans Arabic is used for UI text and Amiri for display/headline text
  through `google_fonts`.
- The app shell sets Arabic locale and RTL direction by default.

The attached design kit font files are `.woff2`; they are not bundled here
because Flutter custom font assets should use `.ttc`, `.ttf`, or `.otf` files.

## Local Setup

```bash
flutter pub get
flutter run
```

Run quality checks before committing:

```bash
dart format --set-exit-if-changed .
flutter analyze
flutter test
```

## Project Structure

```text
lib/
  main.dart                 App entrypoint and Arabic shell
  theme/ribaat_theme.dart   Ribaat ThemeData and design tokens
test/
  widget_test.dart          Startup/theme smoke test
```

Expected future structure as features are added:

```text
lib/core/       shared constants, API client setup, theme helpers
lib/features/   feature folders for auth, catalogue, learning, certificates
lib/router.dart go_router configuration
```

## Backend Notes

- Django development defaults to `config.settings.dev`.
- Production uses `config.settings.prod`; the backend also documents a
  Synology NAS profile at `config.settings.nas`.
- Backend language defaults to Arabic with English available through Django
  i18n.
- The backend service layer in `learning/services.py` is the source of truth for
  enrolment, completion, progress, and certificate eligibility rules.
