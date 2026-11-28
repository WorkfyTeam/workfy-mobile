import 'package:dartz/dartz.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/features/auth/data/models/user_model.dart';
import 'package:workbridge/features/auth/domain/entities/user_entity.dart';
import 'package:workbridge/features/auth/domain/repositories/auth_repository.dart';

class MockAuthRepository implements AuthRepository {
  final SecureStorageService _storage;

  MockAuthRepository(this._storage);

  @override
  Future<Either<Failure, UserEntity>> login(
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email == 'error@workbridge.eg') {
      return const Left(
        ServerFailure('Credentials Are Not Correct', statusCode: 401),
      );
    }
    const user = UserModel(
      id: 'usr_101',
      firstName: 'Youssef',
      lastName: 'Ahmed',
      email: 'youssef.ahmed5002@gmail.com',
      role: 'job_seeker',
    );
    await _storage.saveToken('mock_access_token');
    await _storage.saveUserRole(user.role);
    return const Right(user);
  }

  @override
  Future<Either<Failure, UserEntity>> register(
    String firstName,
    String lastName,
    String email,
    String password,
    String role,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    final user = UserModel(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      firstName: firstName,
      lastName: lastName,
      email: email,
      role: role,
    );
    await _storage.saveToken('mock_access_token');
    await _storage.saveUserRole(role);
    return Right(user);
  }

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final role = await _storage.getUserRole() ?? 'job_seeker';
    return Right(
      UserModel(
        id: 'usr_101',
        firstName: 'Youssef',
        lastName: 'Ahmed',
        email: 'youssef.ahmed5002@gmail.com',
        role: role,
      ),
    );
  }

  @override
  Future<Either<Failure, void>> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
    await _storage.clearSession();
    return const Right(null);
  }
}
