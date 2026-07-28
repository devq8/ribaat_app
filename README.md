# Ribaat Flutter App

Ribaat is the Flutter mobile companion for **رباط الحنابلة**, an Arabic-first
Learning Management System. The backend lives in
`/Users/khaledalghanim/Development/Django/ribaat` and is a Django 5.2 LTS
migration from the legacy Laravel Academy LMS.

This Flutter repository currently provides the app foundation, Ribaat design
theme, auth-aware route structure, and a Dio-backed API layer. The public course
catalogue, student dashboard, lesson player, and auth forms now load from the
Django API when a backend is running.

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

Flutter API clients stay thin and avoid duplicating backend business rules such
as enrolment prerequisites, lecture completion, final exam gates, and
certificate eligibility.

## API Client And Environments

The shared Dio client lives in `lib/util/client.dart`.

```bash
# Default development backend
flutter run --dart-define=RIBAAT_ENV=dev

# Override the backend URL
flutter run --dart-define=RIBAAT_API_BASE_URL=http://127.0.0.1:8000/api/v1

# Android emulator override
flutter run --dart-define=RIBAAT_API_BASE_URL=http://10.0.2.2:8000/api/v1
```

Environment behavior:

| Environment | Default API base URL |
| --- | --- |
| `dev` | `http://127.0.0.1:8000/api/v1` |
| `prod` | Empty until go-live; set `RIBAAT_API_BASE_URL` for production builds. |

During API testing, Flutter route guards are relaxed so dashboard and lesson
routes can be opened directly. Authentication still stores the returned JWT
tokens and attaches the access token to later Dio requests.

For Flutter web, the shared client sends only `Accept` and `Accept-Language`
on bodyless requests. JSON `Content-Type` is applied only to requests that
send a JSON body, avoiding unnecessary CORS preflight requests for public
catalogue reads. Web requests also leave Dio's `sendTimeout` unset because
browsers do not support it for bodyless requests. Authenticated requests still
preflight because their `Authorization` header must be allowed by the backend
CORS policy.

## Router Foundation

Routing is centralized in `lib/router.dart` with `go_router`. Authentication
state is represented by `AuthController`, `AuthStatus`, and `UserRole` in
`lib/core/auth/`.

| Route | Access | Current behavior |
| --- | --- | --- |
| `/` | Public | Guests redirect to `/courses`; authenticated users redirect to their role dashboard. |
| `/login` | Public | Responsive email/password login screen; keeps a `from` query value for post-login redirects. |
| `/register` | Public | Responsive registration screen with optional Django profile fields and backend-provided choice lists. |
| `/courses` | Public | Course catalogue/search foundation with sample data. |
| `/courses/:courseId/lessons/:lessonId` | Open for testing | Lesson player loads API lesson/media/progress data. |
| `/dashboard` | Open for testing | Redirects to the active role dashboard, or student dashboard for guests. |
| `/dashboard/student` | Open for testing | Student dashboard loads API enrolment/track/recommendation data. |
| `/dashboard/teacher` | Teacher only | Placeholder route for the future teacher dashboard. |
| `/dashboard/admin` | Admin only | Placeholder route for the future admin dashboard. |

The login and registration handoff is implemented from
`design_handoff_login_signup 2`, including the supplied Ribaat branding assets,
responsive split layout, RTL Arabic forms, and light/dark palettes. Social
sign-in, password reset, and legal links remain visible but disabled until their
matching backend integrations are available.

Registration calls `POST /auth/register/` with required name, email, and
password plus optional gender, date of birth, nationality, phone country code,
phone, country, and city. `GET /auth/registration-options/` provides the
canonical Arabic gender, country, and dial-code selections so the mobile app
does not duplicate Django choice data.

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
  core/api/                API repositories and response models
  features/auth/           login/register API forms
  features/courses/        public catalogue/search foundation
  features/dashboard/      role dashboard pages
  features/lessons/        API-backed lesson player foundation
  features/not_found/      router error page
  main.dart                App entrypoint and Arabic router shell
  router.dart              go_router configuration and guards
  theme/ribaat_theme.dart  Ribaat ThemeData and design tokens
  util/client.dart         Dio client and environment configuration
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
