import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'core/auth/auth_controller.dart';
import 'features/auth/auth_placeholder_page.dart';
import 'features/courses/course_catalog_page.dart';
import 'features/dashboard/role_dashboard_placeholder_page.dart';
import 'features/dashboard/student_dashboard_page.dart';
import 'features/lessons/lesson_player_page.dart';
import 'features/not_found/not_found_page.dart';

class RibaatRouteNames {
  const RibaatRouteNames._();

  static const home = 'home';
  static const login = 'login';
  static const register = 'register';
  static const dashboard = 'dashboard';
  static const studentDashboard = 'studentDashboard';
  static const teacherDashboard = 'teacherDashboard';
  static const adminDashboard = 'adminDashboard';
  static const courses = 'courses';
  static const lesson = 'lesson';
}

GoRouter createRibaatRouter({
  required AuthController authController,
  String? initialLocation,
}) {
  return GoRouter(
    initialLocation: initialLocation ?? '/',
    refreshListenable: authController,
    redirect: (BuildContext context, GoRouterState state) {
      return _redirectFor(authController, state.uri);
    },
    errorBuilder: (context, state) => const NotFoundPage(),
    routes: [
      GoRoute(
        path: '/',
        name: RibaatRouteNames.home,
        redirect: (context, state) => authController.isAuthenticated
            ? authController.dashboardLocation
            : '/courses',
      ),
      GoRoute(
        path: '/login',
        name: RibaatRouteNames.login,
        builder: (context, state) => AuthPlaceholderPage(
          mode: AuthPlaceholderMode.login,
          from: state.uri.queryParameters['from'],
        ),
      ),
      GoRoute(
        path: '/register',
        name: RibaatRouteNames.register,
        builder: (context, state) => AuthPlaceholderPage(
          mode: AuthPlaceholderMode.register,
          from: state.uri.queryParameters['from'],
        ),
      ),
      GoRoute(
        path: '/dashboard',
        name: RibaatRouteNames.dashboard,
        redirect: (context, state) => authController.isAuthenticated
            ? authController.dashboardLocation
            : _loginRedirect(state.uri),
      ),
      GoRoute(
        path: '/dashboard/student',
        name: RibaatRouteNames.studentDashboard,
        builder: (context, state) => const StudentDashboardPage(),
      ),
      GoRoute(
        path: '/dashboard/teacher',
        name: RibaatRouteNames.teacherDashboard,
        builder: (context, state) => const RoleDashboardPlaceholderPage(
          role: UserRole.teacher,
        ),
      ),
      GoRoute(
        path: '/dashboard/admin',
        name: RibaatRouteNames.adminDashboard,
        builder: (context, state) => const RoleDashboardPlaceholderPage(
          role: UserRole.admin,
        ),
      ),
      GoRoute(
        path: '/courses',
        name: RibaatRouteNames.courses,
        builder: (context, state) => const CourseCatalogPage(),
      ),
      GoRoute(
        path: '/courses/:courseId/lessons/:lessonId',
        name: RibaatRouteNames.lesson,
        builder: (context, state) => LessonPlayerPage(
          courseId: state.pathParameters['courseId'] ?? '',
          lessonId: state.pathParameters['lessonId'] ?? '',
        ),
      ),
    ],
  );
}

String? _redirectFor(AuthController authController, Uri uri) {
  final path = uri.path;
  final isAuthRoute = path == '/login' || path == '/register';
  final isProtected = path.startsWith('/dashboard') || _isLessonRoute(path);

  if (!authController.isAuthenticated) {
    if (isProtected) {
      return _loginRedirect(uri);
    }
    return null;
  }

  if (isAuthRoute) {
    return authController.dashboardLocation;
  }

  if (path.startsWith('/dashboard/') &&
      path != authController.dashboardLocation) {
    return authController.dashboardLocation;
  }

  return null;
}

bool _isLessonRoute(String path) {
  return path.startsWith('/courses/') && path.contains('/lessons/');
}

String _loginRedirect(Uri uri) {
  return Uri(
    path: '/login',
    queryParameters: {'from': uri.toString()},
  ).toString();
}
