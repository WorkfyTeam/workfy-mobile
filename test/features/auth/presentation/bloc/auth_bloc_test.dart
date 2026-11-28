import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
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
    String role,
  ) async => registerResult!;

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async =>
      currentUserResult!;

  @override
  Future<Either<Failure, void>> logout() async => logoutResult;
}

void main() {
  const testUser = UserEntity(
    id: '1',
    firstName: 'Youssef',
    lastName: 'Ahmed',
    email: 'y@test.com',
    role: 'job_seeker',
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
      const AuthAuthenticated(testUser),
      equals(const AuthAuthenticated(testUser)),
    );
    expect(
      const AuthFailure(NetworkFailure('Offline')),
      equals(const AuthFailure(NetworkFailure('Offline'))),
    );
  });

  test(
    'AuthBloc emits [AuthLoading, AuthAuthenticated] on login success',
    () async {
      final repo = _StubAuthRepository()..loginResult = const Right(testUser);
      final bloc = AuthBloc(repo);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([const AuthLoading(), const AuthAuthenticated(testUser)]),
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
}
