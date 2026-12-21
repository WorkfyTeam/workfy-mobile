import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:workbridge/core/constants/api_constants.dart';
import 'package:workbridge/core/errors/exceptions.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';

class DioClient {
  final Dio _dio;
  final SecureStorageService _secureStorageService;

  DioClient(this._dio, this._secureStorageService) {
    _dio
      ..options.baseUrl = ApiConstants.baseUrl
      ..options.connectTimeout = ApiConstants.connectionTimeout
      ..options.receiveTimeout = ApiConstants.receiveTimeout
      ..options.headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _secureStorageService.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (DioException error, handler) async {
          if (error.response?.statusCode == 401) {
            final message =
                _extractErrorMessage(error.response?.data) ?? error.message;
            return handler.reject(
              DioException(
                requestOptions: error.requestOptions,
                response: error.response,
                type: error.type,
                error: UnauthorizedException(message: message),
              ),
            );
          }

          // Handle automatic retry for connection errors, timeouts, or gateway errors (Cold Start / Server Waking Up)
          final shouldRetry = _isRetryableError(error);
          final retryCount =
              (error.requestOptions.extra['retry_count'] as int?) ?? 0;

          if (shouldRetry && retryCount < 3) {
            error.requestOptions.extra['retry_count'] = retryCount + 1;
            // Exponential backoff delay: 2s, 4s, 6s
            final delay = Duration(seconds: (retryCount + 1) * 2);
            await Future.delayed(delay);

            try {
              final response = await _dio.fetch(error.requestOptions);
              return handler.resolve(response);
            } catch (e) {
              if (e is DioException) {
                return handler.next(e);
              }
              return handler.next(error);
            }
          }

          return handler.next(error);
        },
      ),
    );

    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(requestBody: true, responseBody: true),
      );
    }
  }

  bool _isRetryableError(DioException error) {
    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return true;
    }
    if (error.response?.statusCode == 502 ||
        error.response?.statusCode == 503 ||
        error.response?.statusCode == 504) {
      return true;
    }
    return false;
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Response> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.patch(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  AppException _handleDioError(DioException error) {
    if (error.error is UnauthorizedException) {
      return error.error as UnauthorizedException;
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.connectionError:
        return NetworkException(
          message: error.message ?? 'Network connection error',
        );
      case DioExceptionType.badResponse:
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        final statusCode = error.response?.statusCode;
        final message =
            _extractErrorMessage(error.response?.data) ??
            error.message ??
            'Something went wrong';

        if (statusCode == 401) {
          return UnauthorizedException(message: message);
        }
        if (statusCode == 409) {
          return ConflictException(message: message);
        }
        return ServerException(message: message, statusCode: statusCode);
    }
  }

  static String? _extractErrorMessage(dynamic data) {
    if (data == null) return null;
    if (data is Map) {
      final rawMessage = data['message'] ?? data['error'];
      if (rawMessage is String && rawMessage.trim().isNotEmpty) {
        return rawMessage.trim();
      }
      if (rawMessage is List && rawMessage.isNotEmpty) {
        return rawMessage.map((item) => item.toString()).join(', ');
      }
      return null;
    }
    if (data is String && data.trim().isNotEmpty) {
      return data.trim();
    }
    return null;
  }
}
