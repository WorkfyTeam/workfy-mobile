import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/errors/exceptions.dart';
import 'package:workbridge/core/errors/failures.dart';

void main() {
  group('Failure Equatable', () {
    test('ServerFailure compares message and statusCode', () {
      const a = ServerFailure('Bad request', statusCode: 400);
      const b = ServerFailure('Bad request', statusCode: 400);
      const c = ServerFailure('Bad request', statusCode: 500);

      expect(a, equals(b));
      expect(a, isNot(equals(c)));
    });

    test('other Failure subclasses support value equality', () {
      expect(
        const NetworkFailure('No internet'),
        equals(const NetworkFailure('No internet')),
      );
      expect(
        const UnauthorizedFailure('Invalid'),
        equals(const UnauthorizedFailure('Invalid')),
      );
      expect(const CacheFailure('Miss'), equals(const CacheFailure('Miss')));
      expect(
        const UnknownFailure('Oops'),
        equals(const UnknownFailure('Oops')),
      );
      expect(
        const NetworkFailure('A'),
        isNot(equals(const ServerFailure('A'))),
      );
    });
  });

  group('AppException Equatable', () {
    test('ServerException compares message and statusCode', () {
      const a = ServerException(message: 'Err', statusCode: 404);
      const b = ServerException(message: 'Err', statusCode: 404);
      const c = ServerException(message: 'Err', statusCode: 500);

      expect(a, equals(b));
      expect(a, isNot(equals(c)));
      expect(a.toString(), contains('404'));
    });

    test('other AppException subclasses support value equality', () {
      expect(
        const NetworkException(message: 'Timeout'),
        equals(const NetworkException(message: 'Timeout')),
      );
      expect(
        const UnauthorizedException(message: 'Expired'),
        equals(const UnauthorizedException(message: 'Expired')),
      );
      expect(
        const CacheException(message: 'Empty'),
        equals(const CacheException(message: 'Empty')),
      );
    });
  });
}
