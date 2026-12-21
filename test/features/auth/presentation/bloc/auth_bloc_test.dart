import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/auth/domain/entities/user_entity.dart';
import 'package:workbridge/features/auth/domain/repositories/auth_repository.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';

class _StubAuthRepository implements AuthRepository {
  Either<Failure, UserEntity>? loginResult;
  Either<Failure, UserEntity>? registerResult;
  Either<Failure, UserEntity>? currentUserResult;
  Either<Failure, void> logoutResult = const Right(null);
  Either<Failure, void> deleteAccountResult = const Right(null);
  Either<Failure, bool>? isEmailExistResult;

  @override
  Future<Either<Failure, UserEntity>> login(
    String email,
    String password, {
    bool rememberMe = false,
  }) async => loginResult!;

  @override
  Future<Either<Failure, UserEntity>> register(
    String firstName,
    String lastName,
    String email,
    String password,
    Role role,
  ) async => registerResult!;

  @override
  Future<Either<Failure, bool>> isEmailExist(String email) async =>
      isEmailExistResult!;

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async =>
      currentUserResult!;

  @override
  Future<Either<Failure, void>> logout() async => logoutResult;

  @override
  Future<Either<Failure, void>> deleteAccount() async => deleteAccountResult;
}

void main() {
  final testUser = UserEntity(
    id: '1',
    firstName: 'Youssef',
    lastName: 'Ahmed',
    email: 'y@test.com',
    role: Role.jobSeeker,
    isVerified: false,
    createdAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
  );

  test('AuthEvent and AuthState support Equatable value equality', () {
    expect(
      const AuthLoginRequested(
        email: 'a@b.com',
        password: '123',
        rememberMe: true,
      ),
      equals(
        const AuthLoginRequested(
          email: 'a@b.com',
          password: '123',
          rememberMe: true,
        ),
      ),
    );
    expect(
      AuthAuthenticated(testUser),
      equals(AuthAuthenticated(testUser)),
    );
    expect(
      const AuthFailure(NetworkFailure('Offline')),
      equals(const AuthFailure(NetworkFailure('Offline'))),
    );
  });

  test(
    'AuthBloc emits [AuthLoading, AuthAuthenticated] on login success',
    () async {
      final repo = _StubAuthRepository()..loginResult = Right(testUser);
      final bloc = AuthBloc(repo);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([const AuthLoading(), AuthAuthenticated(testUser)]),
      );

      bloc.add(
        const AuthLoginRequested(email: 'y@test.com', password: 'Password1!'),
      );
      await expectation;
      await bloc.close();
    },
  );

  test('AuthBloc emits [AuthLoading, AuthFailure] on login failure', () async {
    final repo = _StubAuthRepository()
      ..loginResult = const Left(NetworkFailure('Offline'));
    final bloc = AuthBloc(repo);

    final expectation = expectLater(
      bloc.stream,
      emitsInOrder([
        const AuthLoading(),
        const AuthFailure(NetworkFailure('Offline')),
      ]),
    );

    bloc.add(
      const AuthLoginRequested(email: 'y@test.com', password: 'Password1!'),
    );
    await expectation;
    await bloc.close();
  });

  test('AuthBloc emits [AuthLoading, AuthUnauthenticated] on logout', () async {
    final repo = _StubAuthRepository();
    final bloc = AuthBloc(repo);

    final expectation = expectLater(
      bloc.stream,
      emitsInOrder([const AuthLoading(), const AuthUnauthenticated()]),
    );

    bloc.add(const AuthLogoutRequested());
    await expectation;
    await bloc.close();
  });

  test(
    'AuthBloc emits [AuthLoading, AuthUnauthenticated] on deleteAccount',
    () async {
      final repo = _StubAuthRepository();
      final bloc = AuthBloc(repo);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([const AuthLoading(), const AuthUnauthenticated()]),
      );

      bloc.add(const AuthDeleteAccountRequested());
      await expectation;
      await bloc.close();
    },
  );

  test(
    'AuthBloc emits [AuthLoading, EmailChecked] when email does not exist',
    () async {
      final repo = _StubAuthRepository()
        ..isEmailExistResult = const Right(false);
      final bloc = AuthBloc(repo);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([const AuthLoading(), const EmailChecked(false)]),
      );

      bloc.add(const IsEmailExist(email: 'new@test.com'));
      await expectation;
      await bloc.close();
    },
  );

  test(
    'AuthBloc emits [AuthLoading, AuthFailure] with ConflictFailure when email exists',
    () async {
      final repo = _StubAuthRepository()
        ..isEmailExistResult = const Right(true);
      final bloc = AuthBloc(repo);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([
          const AuthLoading(),
          const AuthFailure(
            ConflictFailure('This email is already registered'),
          ),
        ]),
      );

      bloc.add(const IsEmailExist(email: 'existing@test.com'));
      await expectation;
      await bloc.close();
    },
  );
}
