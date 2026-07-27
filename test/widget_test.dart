import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:ribaat/core/auth/auth_controller.dart';
import 'package:ribaat/main.dart';
import 'package:ribaat/theme/ribaat_theme.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('guest root opens the public course catalog', (tester) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.guest(),
      initialLocation: '/',
    );

    expect(find.text('استعراض الدورات'), findsOneWidget);
    expect(find.text('لوحة الطالب'), findsNothing);
  });

  testWidgets('guest dashboard redirects to login with from location', (
    tester,
  ) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.guest(),
      initialLocation: '/dashboard/student',
    );

    expect(find.text('تسجيل الدخول'), findsOneWidget);
    expect(find.textContaining('/dashboard/student'), findsOneWidget);
  });

  testWidgets('guest lesson route redirects to login', (tester) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.guest(),
      initialLocation: '/courses/sample-course/lessons/sample-lesson',
    );

    expect(find.text('تسجيل الدخول'), findsOneWidget);
    expect(find.textContaining('/courses/sample-course/lessons/sample-lesson'),
        findsOneWidget);
    expect(find.text('مشغل الدرس'), findsNothing);
  });

  testWidgets('student root and dashboard routes open student dashboard', (
    tester,
  ) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.authenticated(UserRole.student),
      initialLocation: '/',
    );

    expect(find.text('لوحة الطالب'), findsOneWidget);
    expect(find.text('مرحباً ماجد'), findsOneWidget);

    await _pumpRibaatApp(
      tester,
      authController: AuthController.authenticated(UserRole.student),
      initialLocation: '/dashboard',
    );

    expect(find.text('لوحة الطالب'), findsOneWidget);
  });

  testWidgets('teacher and admin dashboards render for matching roles', (
    tester,
  ) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.authenticated(UserRole.teacher),
      initialLocation: '/dashboard/teacher',
    );

    expect(find.text('لوحة المعلم'), findsWidgets);

    await _pumpRibaatApp(
      tester,
      authController: AuthController.authenticated(UserRole.admin),
      initialLocation: '/dashboard/admin',
    );

    expect(find.text('لوحة الإدارة'), findsWidgets);
  });

  testWidgets('authenticated user cannot open another role dashboard', (
    tester,
  ) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.authenticated(UserRole.student),
      initialLocation: '/dashboard/admin',
    );

    expect(find.text('لوحة الطالب'), findsOneWidget);
    expect(find.text('لوحة الإدارة'), findsNothing);
  });

  testWidgets('authenticated users are redirected away from auth pages', (
    tester,
  ) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.authenticated(UserRole.student),
      initialLocation: '/login',
    );

    expect(find.text('لوحة الطالب'), findsOneWidget);
    expect(find.text('تسجيل الدخول'), findsNothing);
  });

  testWidgets('login placeholder links to register', (tester) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.guest(),
      initialLocation: '/login?from=/dashboard/student',
    );

    expect(find.text('تسجيل الدخول'), findsOneWidget);

    await tester.tap(find.text('إنشاء حساب جديد'));
    await tester.pumpAndSettle();

    expect(find.text('إنشاء حساب'), findsOneWidget);
    expect(find.textContaining('/dashboard/student'), findsOneWidget);
  });

  testWidgets('lesson page renders for authenticated student', (tester) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.authenticated(UserRole.student),
      initialLocation: '/courses/sample-course/lessons/sample-lesson',
    );

    expect(find.text('مشغل الدرس'), findsOneWidget);
    expect(find.text('مشغل الفيديو'), findsOneWidget);
  });

  testWidgets('app keeps the themed Arabic RTL shell', (tester) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.guest(),
      initialLocation: '/courses',
    );

    final context = tester.element(find.text('استعراض الدورات'));
    expect(Directionality.of(context), TextDirection.rtl);

    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    expect(theme.colorScheme.primary, RibaatTheme.green600);
    expect(tokens.surfacePage, RibaatTheme.paper50);
    expect(tokens.radiusLarge, 14);
  });
}

Future<void> _pumpRibaatApp(
  WidgetTester tester, {
  required AuthController authController,
  required String initialLocation,
}) async {
  await tester.pumpWidget(
    RibaatApp(
      key: UniqueKey(),
      authController: authController,
      initialLocation: initialLocation,
    ),
  );
  await tester.pumpAndSettle();
}
