import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

enum RibaatEnvironment {
  dev,
  prod;

  static RibaatEnvironment fromName(String value) {
    return switch (value.trim().toLowerCase()) {
      'prod' || 'production' => RibaatEnvironment.prod,
      _ => RibaatEnvironment.dev,
    };
  }
}

class RibaatApiConfigurationException implements Exception {
  const RibaatApiConfigurationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class RibaatApiConfig {
  const RibaatApiConfig({
    required this.environment,
    required this.baseUrl,
  });

  factory RibaatApiConfig.fromEnvironment() {
    const envName = String.fromEnvironment('RIBAAT_ENV', defaultValue: 'dev');
    const overrideBaseUrl = String.fromEnvironment('RIBAAT_API_BASE_URL');
    final environment = RibaatEnvironment.fromName(envName);
    final defaultBaseUrl = switch (environment) {
      RibaatEnvironment.dev => 'http://127.0.0.1:8000/api/v1',
      RibaatEnvironment.prod => '',
    };

    return RibaatApiConfig(
      environment: environment,
      baseUrl: overrideBaseUrl.trim().isNotEmpty
          ? overrideBaseUrl.trim()
          : defaultBaseUrl,
    );
  }

  final RibaatEnvironment environment;
  final String baseUrl;

  bool get isProd => environment == RibaatEnvironment.prod;

  void validate() {
    if (isProd && baseUrl.trim().isEmpty) {
      throw const RibaatApiConfigurationException(
        'RIBAAT_API_BASE_URL is required for production builds.',
      );
    }
  }
}

typedef RibaatTokenProvider = FutureOr<String?> Function();

class RibaatApiClient {
  RibaatApiClient({
    RibaatApiConfig? config,
    Dio? dio,
    this.tokenProvider,
  })  : config = config ?? RibaatApiConfig.fromEnvironment(),
        dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: (config ?? RibaatApiConfig.fromEnvironment()).baseUrl,
                connectTimeout: const Duration(seconds: 15),
                receiveTimeout: const Duration(seconds: 20),
                // Browsers cannot apply a send timeout to requests without a
                // body. Keeping this unset on web avoids a warning for GET
                // requests while preserving the native timeout safeguard.
                sendTimeout: kIsWeb ? null : const Duration(seconds: 15),
                headers: const {
                  Headers.acceptHeader: Headers.jsonContentType,
                  'Accept-Language': 'ar',
                },
              ),
            ) {
    this.config.validate();
    this.dio.options.baseUrl = this.config.baseUrl;
    this.dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await tokenProvider?.call();
          if (token != null && token.trim().isNotEmpty) {
            options.headers['Authorization'] = 'Bearer ${token.trim()}';
          }
          handler.next(options);
        },
      ),
    );

    if (kDebugMode && !this.config.isProd) {
      this.dio.interceptors.add(
            LogInterceptor(
              requestBody: true,
              responseBody: true,
              logPrint: (object) => debugPrint(object.toString()),
            ),
          );
    }
  }

  final RibaatApiConfig config;
  final Dio dio;
  final RibaatTokenProvider? tokenProvider;
}
