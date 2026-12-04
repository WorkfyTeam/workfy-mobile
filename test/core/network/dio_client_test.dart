import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/errors/exceptions.dart';
import 'package:workbridge/core/network/dio_client.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';

class _InMemorySecureStorage extends Fake implements FlutterSecureStorage {
  final Map<String, String> _store = {};

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    if (value == null) {
      _store.remove(key);
    } else {
      _store[key] = value;
    }
  }

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    return _store[key];
  }
}

class _StubHttpClientAdapter implements HttpClientAdapter {
  final Future<ResponseBody> Function(RequestOptions options) handler;
  RequestOptions? lastOptions;

  _StubHttpClientAdapter(this.handler);

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    lastOptions = options;
    return handler(options);
  }
}

void main() {
  late SecureStorageService storageService;

  setUp(() {
    storageService = SecureStorageService(storage: _InMemorySecureStorage());
  });

  test('attaches Bearer token from SecureStorageService', () async {
    await storageService.saveToken('jwt_123');
    final dio = Dio();
    final adapter = _StubHttpClientAdapter((_) async {
      return ResponseBody.fromString(
        jsonEncode({'ok': true}),
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    });
    dio.httpClientAdapter = adapter;

    final client = DioClient(dio, storageService);
    final res = await client.get('/auth/me');

    expect(res.statusCode, 200);
    expect(adapter.lastOptions?.headers['Authorization'], 'Bearer jwt_123');
  });

  test(
    'preserves server message on 401 and throws UnauthorizedException',
    () async {
      final dio = Dio();
      dio.httpClientAdapter = _StubHttpClientAdapter((_) async {
        return ResponseBody.fromString(
          jsonEncode({'message': 'Invalid credentials'}),
          401,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      final client = DioClient(dio, storageService);

      await expectLater(
        client.post('/auth/login', data: {}),
        throwsA(
          equals(const UnauthorizedException(message: 'Invalid credentials')),
        ),
      );
    },
  );

  test(
    'handles non-Map string error bodies safely as ServerException',
    () async {
      final dio = Dio();
      dio.httpClientAdapter = _StubHttpClientAdapter((_) async {
        return ResponseBody.fromString('Bad Gateway', 502);
      });

      final client = DioClient(dio, storageService);

      await expectLater(
        client.get('/jobs'),
        throwsA(
          equals(
            const ServerException(message: 'Bad Gateway', statusCode: 502),
          ),
        ),
      );
    },
  );

  test('handles List validation messages safely as ServerException', () async {
    final dio = Dio();
    dio.httpClientAdapter = _StubHttpClientAdapter((_) async {
      return ResponseBody.fromString(
        jsonEncode({
          'message': ['email must be valid', 'password too short'],
        }),
        422,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    });

    final client = DioClient(dio, storageService);

    await expectLater(
      client.post('/auth/register', data: {}),
      throwsA(
        equals(
          const ServerException(
            message: 'email must be valid, password too short',
            statusCode: 422,
          ),
        ),
      ),
    );
  });

  test('maps connectionTimeout DioException to NetworkException', () async {
    final dio = Dio();
    dio.httpClientAdapter = _StubHttpClientAdapter((options) async {
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.connectionTimeout,
        message: 'Timed out',
      );
    });

    final client = DioClient(dio, storageService);

    await expectLater(
      client.get('/jobs'),
      throwsA(equals(const NetworkException(message: 'Timed out'))),
    );
  });
}
