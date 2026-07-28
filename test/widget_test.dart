import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:ribaat/core/api/ribaat_api.dart';
import 'package:ribaat/core/auth/auth_controller.dart';
import 'package:ribaat/main.dart';
import 'package:ribaat/theme/ribaat_theme.dart';
import 'package:ribaat/util/client.dart';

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

  testWidgets('guest dashboard opens while testing guards are relaxed', (
    tester,
  ) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.guest(),
      initialLocation: '/dashboard/student',
    );

    expect(find.text('لوحة الطالب'), findsOneWidget);
    expect(find.text('مرحباً زائر'), findsOneWidget);
  });

  testWidgets('guest lesson route opens while testing guards are relaxed', (
    tester,
  ) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.guest(),
      initialLocation: '/courses/sample-course/lessons/sample-lesson',
    );

    expect(find.text('الدرس الأول'), findsWidgets);
    expect(find.text('متن الورقات في أصول الفقه'), findsOneWidget);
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
    expect(find.text('مرحباً زائر'), findsOneWidget);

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

  testWidgets(
      'authenticated user can open another role dashboard while testing', (
    tester,
  ) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.authenticated(UserRole.student),
      initialLocation: '/dashboard/admin',
    );

    expect(find.text('لوحة الإدارة'), findsWidgets);
  });

  testWidgets('authenticated users can open auth pages while testing', (
    tester,
  ) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.authenticated(UserRole.student),
      initialLocation: '/login',
    );

    expect(find.text('تسجيل الدخول'), findsWidgets);
  });

  testWidgets('login placeholder links to register', (tester) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.guest(),
      initialLocation: '/login?from=/dashboard/student',
    );

    expect(find.text('تسجيل الدخول'), findsWidgets);

    final registerLink = find.text('سجل الآن');
    await tester.ensureVisible(registerLink);
    await tester.tap(registerLink);
    await tester.pumpAndSettle();

    expect(find.text('تسجيل حساب جديد'), findsOneWidget);
  });

  testWidgets('lesson page renders for authenticated student', (tester) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.authenticated(UserRole.student),
      initialLocation: '/courses/sample-course/lessons/sample-lesson',
    );

    expect(find.text('الدرس الأول'), findsWidgets);
    expect(find.text('youtube'), findsOneWidget);
  });

  testWidgets('login form stores returned auth session', (tester) async {
    final authController = AuthController.guest();
    await _pumpRibaatApp(
      tester,
      authController: authController,
      initialLocation: '/login',
    );

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'student@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'تسجيل الدخول'));
    await tester.pumpAndSettle();

    expect(authController.isAuthenticated, isTrue);
    expect(authController.accessToken, 'access-token');
    expect(find.text('لوحة الطالب'), findsOneWidget);
  });

  testWidgets('registration displays backend profile selectors',
      (tester) async {
    await _pumpRibaatApp(
      tester,
      authController: AuthController.guest(),
      initialLocation: '/register',
    );

    expect(find.text('الجنس (اختياري)'), findsOneWidget);
    expect(find.text('تاريخ الميلاد (اختياري)'), findsOneWidget);
    expect(find.text('الجنسية (اختياري)'), findsOneWidget);
    expect(find.text('رمز الدولة (اختياري)'), findsOneWidget);
    expect(find.text('الدولة (اختياري)'), findsOneWidget);

    final genderSelector = find.text('اختر الجنس');
    await tester.ensureVisible(genderSelector);
    await tester.tap(genderSelector);
    await tester.pumpAndSettle();
    await tester.tap(find.text('ذكر'));
    await tester.pumpAndSettle();

    expect(find.text('ذكر'), findsOneWidget);
  });

  testWidgets('registration submits selected optional profile data',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final api = _FakeRibaatApi();
    await _pumpRibaatApp(
      tester,
      authController: AuthController.guest(),
      initialLocation: '/register',
      api: api,
    );

    await tester.enterText(find.byType(TextFormField).at(0), 'طالب جديد');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'new@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(2), 'password123');
    await tester.enterText(find.byType(TextFormField).at(3), 'password123');
    await tester.enterText(find.byType(TextFormField).at(4), '90000000');
    await tester.enterText(find.byType(TextFormField).at(5), 'مسقط');

    await _selectRegistrationOption(tester, 'اختر الجنس', 'ذكر');
    await _selectRegistrationOption(tester, 'اختر الجنسية', 'عُمان / Oman');
    await _selectRegistrationOption(
      tester,
      'اختر رمز الدولة',
      '+968 (عُمان / Oman)',
    );
    await _selectRegistrationOption(tester, 'اختر الدولة', 'عُمان / Oman');

    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    final submitButton = find.widgetWithText(ElevatedButton, 'تسجيل');
    expect(tester.widget<ElevatedButton>(submitButton).onPressed, isNotNull);
    await tester.tap(submitButton);
    await tester.pumpAndSettle();

    expect(api.lastRegistration, isNotNull);
    expect(api.lastRegistration!.name, 'طالب جديد');
    expect(api.lastRegistration!.gender, 'male');
    expect(api.lastRegistration!.nationality, 'Oman');
    expect(api.lastRegistration!.phoneCountryCode, '+968');
    expect(api.lastRegistration!.phone, '90000000');
    expect(api.lastRegistration!.country, 'Oman');
    expect(api.lastRegistration!.city, 'مسقط');
  });

  test('api config validates production base url', () {
    const config = RibaatApiConfig(
      environment: RibaatEnvironment.prod,
      baseUrl: '',
    );

    expect(config.validate, throwsA(isA<RibaatApiConfigurationException>()));
  });

  test('api client configures dio base options', () {
    const config = RibaatApiConfig(
      environment: RibaatEnvironment.dev,
      baseUrl: 'http://example.test/api/v1',
    );
    final client = RibaatApiClient(
      config: config,
      tokenProvider: () => 'token',
    );

    expect(client.dio.options.baseUrl, 'http://example.test/api/v1');
    expect(client.dio.options.headers['Accept-Language'], 'ar');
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
  RibaatApiDataSource? api,
}) async {
  await tester.pumpWidget(
    RibaatApp(
      key: UniqueKey(),
      authController: authController,
      api: api ?? _FakeRibaatApi(),
      initialLocation: initialLocation,
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _selectRegistrationOption(
  WidgetTester tester,
  String selectorLabel,
  String optionLabel,
) async {
  final selector = find.text(selectorLabel);
  await tester.ensureVisible(selector);
  await tester.tap(selector);
  await tester.pumpAndSettle();
  await tester.tap(
    find.descendant(
      of: find.byType(AlertDialog),
      matching: find.text(optionLabel),
    ),
  );
  await tester.pumpAndSettle();
}

class _FakeRibaatApi implements RibaatApiDataSource {
  RegistrationRequest? lastRegistration;

  @override
  Future<List<CertificateSummary>> certificates() async {
    return const [];
  }

  @override
  Future<CourseDetail> courseDetail(String slug) async {
    return CourseDetail(
      course: _course,
      description: 'وصف الدورة',
      lessons: const [_lesson],
    );
  }

  @override
  Future<List<CourseSummary>> courses() async {
    return const [_course];
  }

  @override
  Future<AuthSession> login({
    required String email,
    required String password,
  }) async {
    return const AuthSession(
      accessToken: 'access-token',
      refreshToken: 'refresh-token',
      user: RibaatUser(
        email: 'student@example.com',
        name: 'طالب',
        role: 'student',
      ),
    );
  }

  @override
  Future<bool> markLessonComplete({
    required String courseSlug,
    required String lessonId,
  }) async {
    return true;
  }

  @override
  Future<RibaatUser?> me() async {
    return const RibaatUser(
      email: 'student@example.com',
      name: 'طالب',
      role: 'student',
    );
  }

  @override
  Future<AuthSession> register({
    required String name,
    required String email,
    required String password,
    String? gender,
    DateTime? dateOfBirth,
    String? nationality,
    String? phoneCountryCode,
    String? phone,
    String? country,
    String? city,
  }) {
    lastRegistration = RegistrationRequest(
      name: name,
      email: email,
      gender: gender,
      dateOfBirth: dateOfBirth,
      nationality: nationality,
      phoneCountryCode: phoneCountryCode,
      phone: phone,
      country: country,
      city: city,
    );
    return login(email: email, password: password);
  }

  @override
  Future<RegistrationOptions> registrationOptions() async {
    return const RegistrationOptions(
      genders: [RegistrationChoice(value: 'male', label: 'ذكر')],
      countries: [
        RegistrationChoice(value: 'Oman', label: 'عُمان / Oman'),
      ],
      phoneCountryCodes: [
        RegistrationChoice(value: '+968', label: '+968 (عُمان / Oman)'),
      ],
    );
  }

  @override
  Future<LessonDetail> lesson({
    required String courseSlug,
    required String lessonId,
  }) async {
    return const LessonDetail(
      course: _course,
      lesson: _lesson,
      lessons: [_lesson],
      completedCount: 0,
      media: LessonMedia(
        type: 'iframe',
        source: 'youtube',
        url: 'https://www.youtube.com/watch?v=test',
        embedUrl: 'https://www.youtube.com/embed/test',
      ),
      resources: [],
    );
  }

  @override
  Future<StudentDashboardData> studentDashboard() async {
    return const StudentDashboardData(
      studentName: 'زائر',
      inProgressCount: 0,
      completedCount: 0,
      certificatesCount: 0,
      enrolledCourses: [],
      trackSteps: [],
      recommendedCourses: [_course],
    );
  }

  static const _course = CourseSummary(
    slug: 'sample-course',
    title: 'متن الورقات في أصول الفقه',
    instructor: 'عبد العزيز العيدان',
    category: 'أصول الفقه',
    level: 'مبتدئ',
    lessons: 1,
    duration: '00:10:00',
  );

  static const _lesson = LessonSummary(
    id: '1',
    title: 'الدرس الأول',
    isCompleted: false,
  );
}

class RegistrationRequest {
  const RegistrationRequest({
    required this.name,
    required this.email,
    this.gender,
    this.dateOfBirth,
    this.nationality,
    this.phoneCountryCode,
    this.phone,
    this.country,
    this.city,
  });

  final String name;
  final String email;
  final String? gender;
  final DateTime? dateOfBirth;
  final String? nationality;
  final String? phoneCountryCode;
  final String? phone;
  final String? country;
  final String? city;
}
