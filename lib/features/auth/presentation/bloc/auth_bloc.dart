import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/auth/domain/repositories/auth_repository.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;

  AuthBloc(this._authRepository) : super(const AuthInitial()) {
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthRegisterRequested>(_onRegisterRequested);
    on<IsEmailExist>(_onEmailExist);
    on<AuthCurrentUserRequested>(_onCurrentUserRequested);
    on<AuthDeleteAccountRequested>(_onAuthDeleteAccountRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authRepository.login(
      event.email,
      event.password,
      rememberMe: event.rememberMe,
    );
    result.fold(
      (failure) => emit(AuthFailure(failure)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> _onRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authRepository.register(
      event.firstName,
      event.lastName,
      event.email,
      event.password,
      event.role,
    );
    result.fold(
      (failure) => emit(AuthFailure(failure)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> _onEmailExist(
    IsEmailExist event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authRepository.isEmailExist(event.email);
    result.fold((failure) => emit(AuthFailure(failure)), (exists) {
      if (exists) {
        emit(
          const AuthFailure(
            ConflictFailure('This email is already registered'),
          ),
        );
      } else {
        emit(const EmailChecked(false));
      }
    });
  }

  Future<void> _onCurrentUserRequested(
    AuthCurrentUserRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authRepository.getCurrentUser();
    result.fold(
      (failure) => emit(AuthFailure(failure)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> _onAuthDeleteAccountRequested(
    AuthDeleteAccountRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authRepository.deleteAccount();
    result.fold(
      (failure) => emit(AuthFailure(failure)),
      (_) => emit(const AuthUnauthenticated()),
    );
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authRepository.logout();
    result.fold(
      (failure) => emit(AuthFailure(failure)),
      (_) => emit(const AuthUnauthenticated()),
    );
  }
}
