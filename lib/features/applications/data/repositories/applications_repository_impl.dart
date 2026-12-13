import 'package:dartz/dartz.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/exceptions.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/applications/data/datasources/applications_remote_data_source.dart';
import 'package:workbridge/features/applications/domain/entities/application_entity.dart';
import 'package:workbridge/features/applications/domain/repositories/applications_repository.dart';

class ApplicationsRepositoryImpl implements ApplicationsRepository {
  final ApplicationsRemoteDataSource _remoteDataSource;

  ApplicationsRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, ApplicationEntity>> applyToJob(String jobId) {
    return _guard(() => _remoteDataSource.applyToJob(jobId));
  }

  @override
  Future<Either<Failure, List<ApplicationEntity>>> getMyApplications({
    ApplicationStatus? status,
    int page = 1,
    int limit = 20,
  }) {
    return _guard(
      () => _remoteDataSource.getMyApplications(
        status: status,
        page: page,
        limit: limit,
      ),
    );
  }

  @override
  Future<Either<Failure, void>> withdrawApplication(String applicationId) {
    return _guard(() => _remoteDataSource.withdrawApplication(applicationId));
  }

  @override
  Future<Either<Failure, List<ApplicationEntity>>> getJobApplicants({
    required String jobId,
    ApplicationStatus? status,
    int page = 1,
    int limit = 20,
  }) {
    return _guard(
      () => _remoteDataSource.getJobApplicants(
        jobId: jobId,
        status: status,
        page: page,
        limit: limit,
      ),
    );
  }

  @override
  Future<Either<Failure, ApplicationEntity>> updateApplicationStatus({
    required String applicationId,
    required ApplicationStatus status,
  }) {
    return _guard(
      () => _remoteDataSource.updateApplicationStatus(
        applicationId: applicationId,
        status: status,
      ),
    );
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
