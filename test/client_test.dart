import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ribaat/core/api/ribaat_api.dart';
import 'package:ribaat/util/client.dart';

void main() {
  final config = RibaatApiConfig(
    environment: RibaatEnvironment.dev,
    baseUrl: 'http://127.0.0.1:8000/api/v1',
  );

  group('RibaatApiClient request options', () {
    test('uses CORS-safelisted shared headers', () {
      final client = RibaatApiClient(config: config);

      expect(
          client.dio.options.headers[Headers.acceptHeader], 'application/json');
      expect(client.dio.options.headers['Accept-Language'], 'ar');
      expect(client.dio.options.headers,
          isNot(contains(Headers.contentTypeHeader)));
      expect(
        client.dio.options.sendTimeout,
        kIsWeb ? isNull : const Duration(seconds: 15),
      );
    });

    test('sets JSON content type only for JSON-body requests', () async {
      final client = RibaatApiClient(config: config);
      final api = RibaatApi(client);
      final requests = <RequestOptions>[];
      client.dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            requests.add(options);
            handler.reject(
              DioException(
                requestOptions: options,
                type: DioExceptionType.cancel,
              ),
            );
          },
        ),
      );

      await expectLater(api.courses(), throwsA(isA<DioException>()));
      await expectLater(
        api.login(email: 'student@example.com', password: 'secret'),
        throwsA(isA<DioException>()),
      );
      await expectLater(
        api.markLessonComplete(courseSlug: 'course', lessonId: 'lesson'),
        throwsA(isA<DioException>()),
      );

      expect(requests, hasLength(3));
      expect(requests[0].method, 'GET');
      expect(requests[0].contentType, isNull);
      expect(requests[1].method, 'POST');
      expect(requests[1].contentType, Headers.jsonContentType);
      expect(requests[2].method, 'POST');
      expect(requests[2].contentType, isNull);
    });
  });
}
