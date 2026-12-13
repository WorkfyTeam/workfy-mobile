import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/exceptions.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/network/dio_client.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:workbridge/features/auth/data/models/user_model.dart';
import 'package:workbridge/features/auth/data/repositories/auth_repository_impl.dart';

class _FakeStorage extends Fake implements FlutterSecureStorage {
  final Map<String, String> store = {};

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
    if (value != null) store[key] = value;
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
    return store[key];
  }

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    store.remove(key);
  }
}

class _FakeDioClient extends Fake implements DioClient {
  Future<Response> Function(String path, dynamic data)? onPost;
  Future<Response> Function(String path)? onGet;

  @override
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return onPost!(path, data);
  }

  @override
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return onGet!(path);
  }
}

class _ThrowingAuthDataSource implements AuthRemoteDataSource {
  final Exception error;

  _ThrowingAuthDataSource(this.error);

  @override
  Future<UserModel> getCurrentUser() => Future.error(error);

  @override
  Future<UserModel> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) => Future.error(error);

  @override
  Future<UserModel> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required Role role,
  }) => Future.error(error);

  @override
  Future<bool> isEmailExist({required String email}) => Future.error(error);

  @override
  Future<void> deleteAccount() => Future.error(error);
}

void main() {
  test('UserModel.fromJson parses OpenAPI AuthResponse payload', () {
    final apiContractUser = UserModel.fromJson({
      'accessToken': 'tok',
      'expiresIn': 86400,
      'user': {
        'id': 'u1',
        'email': 'john@example.com',
        'firstName': 'John',
        'lastName': 'Doe',
        'role': 'job_seeker',
        'isVerified': false,
        'createdAt': '2026-01-01T00:00:00.000Z',
      },
    });

    expect(apiContractUser.firstName, 'John');
    expect(apiContractUser.lastName, 'Doe');
    expect(apiContractUser.role, Role.jobSeeker);
    expect(apiContractUser.isVerified, false);
  });

  test(
    'AuthRemoteDataSourceImpl.login saves accessToken and userRole in storage',
    () async {
      final storage = SecureStorageService(storage: _FakeStorage());
      final dio = _FakeDioClient()
        ..onPost = (path, data) async => Response(
          requestOptions: RequestOptions(path: path),
          statusCode: 200,
          data: {
            'accessToken': 'real_jwt_token',
            'expiresIn': 3600,
            'user': {
              'id': 'u1',
              'email': 'john@example.com',
              'firstName': 'John',
              'lastName': 'Doe',
              'role': 'business_owner',
              'isVerified': true,
              'createdAt': '2026-01-01T00:00:00.000Z',
            },
          },
        );

      final ds = AuthRemoteDataSourceImpl(dio, storage);
      final user = await ds.login(
        email: 'john@example.com',
        password: 'Password1!',
        rememberMe: true,
      );

      expect(user.role, Role.businessOwner);
      expect(await storage.getToken(), 'real_jwt_token');
      expect(await storage.getUserRole(), 'business_owner');
      expect(await storage.getTokenExpiration(), isNotNull);
    },
  );

  test(
    'AuthRepositoryImpl maps exceptions into typed Equatable Failures',
    () async {
      final storage = SecureStorageService(storage: _FakeStorage());

      final unauthorizedRepo = AuthRepositoryImpl(
        _ThrowingAuthDataSource(
          const UnauthorizedException(message: 'Bad creds'),
        ),
        storage,
      );
      expect(
        await unauthorizedRepo.login('a@b.com', 'pass'),
        equals(
          const Left<Failure, UserModel>(UnauthorizedFailure('Bad creds')),
        ),
      );

      final networkRepo = AuthRepositoryImpl(
        _ThrowingAuthDataSource(const NetworkException(message: 'Offline')),
        storage,
      );
      expect(
        await networkRepo.login('a@b.com', 'pass'),
        equals(const Left<Failure, UserModel>(NetworkFailure('Offline'))),
      );

      final serverRepo = AuthRepositoryImpl(
        _ThrowingAuthDataSource(
          const ServerException(message: 'Conflict', statusCode: 409),
        ),
        storage,
      );
      expect(
        await serverRepo.register(
          'A',
          'B',
          'a@b.com',
          'pass1234',
          Role.jobSeeker,
        ),
        equals(
          const Left<Failure, UserModel>(
            ServerFailure('Conflict', statusCode: 409),
          ),
        ),
      );
    },
  );
}
