import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;
  final bool rememberMe;

  const AuthLoginRequested({
    required this.email,
    required this.password,
    this.rememberMe = false,
  });

  @override
  List<Object?> get props => [email, password, rememberMe];
}

class AuthRegisterRequested extends AuthEvent {
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final Role role;

  const AuthRegisterRequested({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.role,
  });

  @override
  List<Object?> get props => [firstName, lastName, email, password, role];
}

class IsEmailExist extends AuthEvent {
  final String email;

  const IsEmailExist({required this.email});

  @override
  List<Object?> get props => [email];
}

class AuthCurrentUserRequested extends AuthEvent {
  const AuthCurrentUserRequested();
}

class AuthDeleteAccountRequested extends AuthEvent {
  const AuthDeleteAccountRequested();
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}
