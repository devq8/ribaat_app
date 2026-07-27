# Ribaat Flutter App

Ribaat is the Flutter mobile companion for **رباط الحنابلة**, an Arabic-first
Learning Management System. The backend lives in
`/Users/khaledalghanim/Development/Django/ribaat` and is a Django 5.2 LTS
migration from the legacy Laravel Academy LMS.

This Flutter repository currently provides the app foundation, Ribaat design
theme, and auth-aware route structure. The student dashboard, public course
catalogue, and protected lesson player exist as first-pass Flutter screens while
teacher/admin dashboards and backend API integration remain future work.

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

## Router Foundation

Routing is centralized in `lib/router.dart` with `go_router`. Authentication
state is represented by `AuthController`, `AuthStatus`, and `UserRole` in
`lib/core/auth/`.

| Route | Access | Current behavior |
| --- | --- | --- |
| `/` | Public | Guests redirect to `/courses`; authenticated users redirect to their role dashboard. |
| `/login` | Public | Temporary login placeholder; keeps a `from` query value for future post-login redirects. |
| `/register` | Public | Temporary register placeholder. |
| `/courses` | Public | Course catalogue/search foundation with sample data. |
| `/courses/:courseId/lessons/:lessonId` | Protected | Lesson player foundation; guests redirect to login. |
| `/dashboard` | Protected | Redirects to the authenticated user's role dashboard. |
| `/dashboard/student` | Student only | Student dashboard adapted from the exported Flutter design. |
| `/dashboard/teacher` | Teacher only | Placeholder route for the future teacher dashboard. |
| `/dashboard/admin` | Admin only | Placeholder route for the future admin dashboard. |

The design export at
`/Users/khaledalghanim/Development/Flutter/ribaat_designs/export/flutter`
currently contains a student dashboard export only. Catalogue and lesson-player
screens are therefore themed scaffolds that should be replaced or expanded when
their final designs and API contracts are available.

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
  core/auth/               temporary auth state and role model
  features/auth/           login/register placeholders
  features/courses/        public catalogue/search foundation
  features/dashboard/      role dashboard pages
  features/lessons/        protected lesson player foundation
  features/not_found/      router error page
  main.dart                App entrypoint and Arabic router shell
  router.dart              go_router configuration and guards
  theme/ribaat_theme.dart  Ribaat ThemeData and design tokens
test/
  widget_test.dart         Auth-aware router smoke tests
```

## Backend Notes

- Django development defaults to `config.settings.dev`.
- Production uses `config.settings.prod`; the backend also documents a
  Synology NAS profile at `config.settings.nas`.
- Backend language defaults to Arabic with English available through Django
  i18n.
- The backend service layer in `learning/services.py` is the source of truth for
  enrolment, completion, progress, and certificate eligibility rules.
