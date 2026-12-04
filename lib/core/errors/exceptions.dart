import 'package:equatable/equatable.dart';

abstract class AppException extends Equatable implements Exception {
  final String? message;

  const AppException({this.message});

  @override
  List<Object?> get props => [message];

  @override
  bool? get stringify => true;
}

class ServerException extends AppException {
  final int? statusCode;

  const ServerException({super.message, this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}

class ConflictException extends ServerException {
  const ConflictException({super.message}) : super(statusCode: 409);
}

class CacheException extends AppException {
  const CacheException({super.message});
}

class NetworkException extends AppException {
  const NetworkException({super.message});
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({super.message});
}
