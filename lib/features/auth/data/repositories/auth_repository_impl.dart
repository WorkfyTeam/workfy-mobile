import 'package:dartz/dartz.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/exceptions.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:workbridge/features/auth/domain/entities/user_entity.dart';
import 'package:workbridge/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorageService _secureStorageService;

  AuthRepositoryImpl(this._remoteDataSource, this._secureStorageService);

  @override
  Future<Either<Failure, UserEntity>> login(
    String email,
    String password, {
    bool rememberMe = false,
  }) {
    return _guard(
      () => _remoteDataSource.login(
        email: email,
        password: password,
        rememberMe: rememberMe,
      ),
    );
  }

  @override
  Future<Either<Failure, UserEntity>> register(
    String firstName,
    String lastName,
    String email,
    String password,
    Role role,
  ) {
    return _guard(
      () => _remoteDataSource.register(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
        role: role,
      ),
    );
  }

  @override
  Future<Either<Failure, bool>> isEmailExist(String email) {
    return _guard(() => _remoteDataSource.isEmailExist(email: email));
  }

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() {
    return _guard(_remoteDataSource.getCurrentUser);
  }

  @override
  Future<Either<Failure, void>> deleteAccount() {
    return _guard(_remoteDataSource.deleteAccount);
  }

  @override
  Future<Either<Failure, void>> logout() {
    return _guard(_secureStorageService.clearSession);
  }

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() action) async {
    try {
      final result = await action();
      return Right(result);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message ?? 'Unauthorized'));
    } on ConflictException catch (e) {
      return Left(ConflictFailure(e.message ?? 'Conflict error'));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message ?? 'Network connection error'));
    } on ServerException catch (e) {
      return Left(
        ServerFailure(e.message ?? 'Server error', statusCode: e.statusCode),
      );
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message ?? 'Cache error'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
