import 'package:dio/dio.dart';

import '../../util/client.dart';

class RibaatApiException implements Exception {
  const RibaatApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

abstract class RibaatApiDataSource {
  Future<AuthSession> login({
    required String email,
    required String password,
  });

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
  });

  Future<RegistrationOptions> registrationOptions();

  Future<RibaatUser?> me();

  Future<List<CourseSummary>> courses();

  Future<CourseDetail> courseDetail(String slug);

  Future<StudentDashboardData> studentDashboard();

  Future<LessonDetail> lesson({
    required String courseSlug,
    required String lessonId,
  });

  Future<bool> markLessonComplete({
    required String courseSlug,
    required String lessonId,
  });

  Future<List<CertificateSummary>> certificates();
}

class RibaatApi implements RibaatApiDataSource {
  RibaatApi(RibaatApiClient client) : _dio = client.dio;

  final Dio _dio;

  @override
  Future<AuthSession> login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/auth/login/',
      data: {'email': email, 'password': password},
      options: Options(contentType: Headers.jsonContentType),
    );
    return AuthSession.fromJson(_json(response.data));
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
  }) async {
    final data = <String, dynamic>{
      'name': name,
      'email': email,
      'password': password,
    };
    _putIfNotBlank(data, 'gender', gender);
    if (dateOfBirth != null) {
      data['date_of_birth'] = _dateOnly(dateOfBirth);
    }
    _putIfNotBlank(data, 'nationality', nationality);
    _putIfNotBlank(data, 'phone_country_code', phoneCountryCode);
    _putIfNotBlank(data, 'phone', phone);
    _putIfNotBlank(data, 'country', country);
    _putIfNotBlank(data, 'city', city);
    final response = await _dio.post<Map<String, dynamic>>(
      '/auth/register/',
      data: data,
      options: Options(contentType: Headers.jsonContentType),
    );
    return AuthSession.fromJson(_json(response.data));
  }

  @override
  Future<RegistrationOptions> registrationOptions() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/auth/registration-options/',
    );
    return RegistrationOptions.fromJson(_json(response.data));
  }

  @override
  Future<RibaatUser?> me() async {
    final response = await _dio.get<Map<String, dynamic>>('/auth/me/');
    final data = _json(response.data);
    if (data['user'] == null) {
      return null;
    }
    return RibaatUser.fromJson(_json(data['user']));
  }

  @override
  Future<List<CourseSummary>> courses() async {
    final response = await _dio.get<dynamic>('/learning/courses/');
    return _list(response.data)
        .map((item) => CourseSummary.fromJson(_json(item)))
        .toList();
  }

  @override
  Future<CourseDetail> courseDetail(String slug) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/learning/courses/$slug/',
    );
    return CourseDetail.fromJson(_json(response.data));
  }

  @override
  Future<StudentDashboardData> studentDashboard() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/learning/dashboard/student/',
    );
    return StudentDashboardData.fromJson(_json(response.data));
  }

  @override
  Future<LessonDetail> lesson({
    required String courseSlug,
    required String lessonId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/learning/courses/$courseSlug/lessons/$lessonId/',
    );
    return LessonDetail.fromJson(_json(response.data));
  }

  @override
  Future<bool> markLessonComplete({
    required String courseSlug,
    required String lessonId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/learning/courses/$courseSlug/lessons/$lessonId/progress/',
    );
    final data = _json(response.data);
    return data['ok'] == true || data['completed'] == true;
  }

  @override
  Future<List<CertificateSummary>> certificates() async {
    final response = await _dio.get<dynamic>('/certificates/');
    return _list(response.data)
        .map((item) => CertificateSummary.fromJson(_json(item)))
        .toList();
  }
}

class AuthSession {
  const AuthSession({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory AuthSession.fromJson(Map<String, dynamic> json) {
    return AuthSession(
      accessToken: _string(json['access']),
      refreshToken: _string(json['refresh']),
      user: RibaatUser.fromJson(_json(json['user'])),
    );
  }

  final String accessToken;
  final String refreshToken;
  final RibaatUser user;
}

class RibaatUser {
  const RibaatUser({
    required this.email,
    required this.name,
    required this.role,
  });

  factory RibaatUser.fromJson(Map<String, dynamic> json) {
    return RibaatUser(
      email: _string(json['email']),
      name: _string(json['name']),
      role: _string(json['role'], fallback: 'student'),
    );
  }

  final String email;
  final String name;
  final String role;
}

class RegistrationChoice {
  const RegistrationChoice({required this.value, required this.label});

  factory RegistrationChoice.fromJson(Map<String, dynamic> json) {
    return RegistrationChoice(
      value: _string(json['value']),
      label: _string(json['label']),
    );
  }

  final String value;
  final String label;
}

class RegistrationOptions {
  const RegistrationOptions({
    required this.genders,
    required this.countries,
    required this.phoneCountryCodes,
  });

  factory RegistrationOptions.fromJson(Map<String, dynamic> json) {
    List<RegistrationChoice> choices(String key) => _list(json[key])
        .map((item) => RegistrationChoice.fromJson(_json(item)))
        .toList();

    return RegistrationOptions(
      genders: choices('genders'),
      countries: choices('countries'),
      phoneCountryCodes: choices('phone_country_codes'),
    );
  }

  final List<RegistrationChoice> genders;
  final List<RegistrationChoice> countries;
  final List<RegistrationChoice> phoneCountryCodes;
}

class CourseSummary {
  const CourseSummary({
    required this.slug,
    required this.title,
    required this.instructor,
    required this.category,
    required this.level,
    required this.lessons,
    required this.duration,
    this.thumbnailUrl,
  });

  factory CourseSummary.fromJson(Map<String, dynamic> json) {
    return CourseSummary(
      slug: _string(json['slug'], fallback: _string(json['id'])),
      title: _string(json['title']),
      instructor: _string(json['instructor']),
      category: _string(json['category']),
      level: _string(json['level_label'], fallback: _string(json['level'])),
      lessons: _int(json['lessons'], fallback: _int(json['lecture_count'])),
      duration: _string(json['duration'], fallback: '00:00:00'),
      thumbnailUrl: _nullableString(json['thumbnail']),
    );
  }

  final String slug;
  final String title;
  final String instructor;
  final String category;
  final String level;
  final int lessons;
  final String duration;
  final String? thumbnailUrl;
}

class CourseDetail {
  const CourseDetail({
    required this.course,
    required this.description,
    required this.lessons,
  });

  factory CourseDetail.fromJson(Map<String, dynamic> json) {
    return CourseDetail(
      course: CourseSummary.fromJson(_json(json['course'], fallback: json)),
      description: _string(json['description']),
      lessons: _list(json['lessons'])
          .map((item) => LessonSummary.fromJson(_json(item)))
          .toList(),
    );
  }

  final CourseSummary course;
  final String description;
  final List<LessonSummary> lessons;
}

class LessonSummary {
  const LessonSummary({
    required this.id,
    required this.title,
    required this.isCompleted,
  });

  factory LessonSummary.fromJson(Map<String, dynamic> json) {
    return LessonSummary(
      id: _string(json['id']),
      title: _string(json['title']),
      isCompleted: json['is_completed'] == true,
    );
  }

  final String id;
  final String title;
  final bool isCompleted;
}

class LessonDetail {
  const LessonDetail({
    required this.course,
    required this.lesson,
    required this.lessons,
    required this.completedCount,
    required this.media,
    required this.resources,
    this.previousLessonId,
    this.nextLessonId,
  });

  factory LessonDetail.fromJson(Map<String, dynamic> json) {
    return LessonDetail(
      course: CourseSummary.fromJson(_json(json['course'])),
      lesson: LessonSummary.fromJson(_json(json['lesson'])),
      lessons: _list(json['lessons'])
          .map((item) => LessonSummary.fromJson(_json(item)))
          .toList(),
      completedCount: _int(json['completed_count']),
      media: LessonMedia.fromJson(_json(json['media'])),
      resources: _list(json['resources'])
          .map((item) => ResourceLink.fromJson(_json(item)))
          .toList(),
      previousLessonId: _nullableString(json['previous_lesson_id']),
      nextLessonId: _nullableString(json['next_lesson_id']),
    );
  }

  final CourseSummary course;
  final LessonSummary lesson;
  final List<LessonSummary> lessons;
  final int completedCount;
  final LessonMedia media;
  final List<ResourceLink> resources;
  final String? previousLessonId;
  final String? nextLessonId;
}

class LessonMedia {
  const LessonMedia({
    required this.type,
    required this.source,
    required this.url,
    required this.embedUrl,
  });

  factory LessonMedia.fromJson(Map<String, dynamic> json) {
    return LessonMedia(
      type: _string(json['type']),
      source: _string(json['source']),
      url: _string(json['url']),
      embedUrl: _string(json['embed_url']),
    );
  }

  final String type;
  final String source;
  final String url;
  final String embedUrl;
}

class ResourceLink {
  const ResourceLink({
    required this.title,
    required this.kind,
    required this.url,
  });

  factory ResourceLink.fromJson(Map<String, dynamic> json) {
    return ResourceLink(
      title: _string(json['title']),
      kind: _string(json['kind']),
      url: _string(json['url']),
    );
  }

  final String title;
  final String kind;
  final String url;
}

class StudentDashboardData {
  const StudentDashboardData({
    required this.studentName,
    required this.inProgressCount,
    required this.completedCount,
    required this.certificatesCount,
    required this.enrolledCourses,
    required this.trackSteps,
    required this.recommendedCourses,
  });

  factory StudentDashboardData.fromJson(Map<String, dynamic> json) {
    return StudentDashboardData(
      studentName: _string(json['student_name'], fallback: 'طالب'),
      inProgressCount: _int(json['in_progress_count']),
      completedCount: _int(json['completed_count']),
      certificatesCount: _int(json['certificates_count']),
      enrolledCourses: _list(json['enrolled_courses'])
          .map((item) => DashboardCourse.fromJson(_json(item)))
          .toList(),
      trackSteps: _list(json['track_steps'])
          .map((item) => TrackStepData.fromJson(_json(item)))
          .toList(),
      recommendedCourses: _list(json['recommended_courses'])
          .map((item) => CourseSummary.fromJson(_json(item)))
          .toList(),
    );
  }

  final String studentName;
  final int inProgressCount;
  final int completedCount;
  final int certificatesCount;
  final List<DashboardCourse> enrolledCourses;
  final List<TrackStepData> trackSteps;
  final List<CourseSummary> recommendedCourses;
}

class DashboardCourse {
  const DashboardCourse({
    required this.slug,
    required this.title,
    required this.instructor,
    required this.progress,
    required this.meta,
    this.firstLessonId,
  });

  factory DashboardCourse.fromJson(Map<String, dynamic> json) {
    return DashboardCourse(
      slug: _string(json['slug']),
      title: _string(json['title']),
      instructor: _string(json['instructor']),
      progress: _int(json['progress']),
      meta: _string(json['meta']),
      firstLessonId: _nullableString(json['first_lesson_id']),
    );
  }

  final String slug;
  final String title;
  final String instructor;
  final int progress;
  final String meta;
  final String? firstLessonId;
}

class TrackStepData {
  const TrackStepData({
    required this.title,
    required this.subtitle,
    required this.state,
  });

  factory TrackStepData.fromJson(Map<String, dynamic> json) {
    return TrackStepData(
      title: _string(json['title']),
      subtitle: _string(json['subtitle']),
      state: _string(json['state']),
    );
  }

  final String title;
  final String subtitle;
  final String state;
}

class CertificateSummary {
  const CertificateSummary({
    required this.title,
    required this.code,
    required this.issuedAt,
  });

  factory CertificateSummary.fromJson(Map<String, dynamic> json) {
    return CertificateSummary(
      title: _string(json['title']),
      code: _string(json['code']),
      issuedAt: _string(json['issued_at']),
    );
  }

  final String title;
  final String code;
  final String issuedAt;
}

List<dynamic> _list(dynamic value) {
  if (value is List) {
    return value;
  }
  if (value is Map<String, dynamic> && value['results'] is List) {
    return value['results'] as List<dynamic>;
  }
  return const [];
}

Map<String, dynamic> _json(dynamic value, {Map<String, dynamic>? fallback}) {
  if (value is Map<String, dynamic>) {
    return value;
  }
  if (value is Map) {
    return value.map((key, value) => MapEntry(key.toString(), value));
  }
  if (fallback != null) {
    return fallback;
  }
  throw const RibaatApiException('Invalid API response.');
}

void _putIfNotBlank(Map<String, dynamic> data, String key, String? value) {
  final trimmed = value?.trim();
  if (trimmed != null && trimmed.isNotEmpty) {
    data[key] = trimmed;
  }
}

String _dateOnly(DateTime value) {
  String twoDigits(int number) => number.toString().padLeft(2, '0');
  return '${value.year}-${twoDigits(value.month)}-${twoDigits(value.day)}';
}

String _string(dynamic value, {String fallback = ''}) {
  if (value == null) {
    return fallback;
  }
  return value.toString();
}

String? _nullableString(dynamic value) {
  final text = _string(value).trim();
  return text.isEmpty ? null : text;
}

int _int(dynamic value, {int fallback = 0}) {
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.round();
  }
  return int.tryParse(_string(value)) ?? fallback;
}
