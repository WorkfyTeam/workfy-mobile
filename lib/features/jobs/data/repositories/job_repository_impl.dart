import 'package:dartz/dartz.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/exceptions.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/jobs/data/datasources/job_remote_data_source.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/domain/repositories/job_repository.dart';

class JobRepositoryImpl implements JobRepository {
  final JobRemoteDataSource _remoteDataSource;

  JobRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<JobEntity>>> getMyJobs({
    JobStatus? status,
    int page = 1,
    int limit = 20,
  }) {
    return _guard(
      () =>
          _remoteDataSource.getMyJobs(status: status, page: page, limit: limit),
    );
  }

  @override
  Future<Either<Failure, JobEntity>> createJob({
    required String title,
    required String description,
    required String location,
    required JobType jobType,
    required double payMin,
    required double payMax,
    required PayPeriod payPeriod,
    required int positionsCount,
    required DateTime startDate,
    DateTime? endDate,
    required List<String> skillIds,
  }) {
    return _guard(
      () => _remoteDataSource.createJob(
        title: title,
        description: description,
        location: location,
        jobType: jobType,
        payMin: payMin,
        payMax: payMax,
        payPeriod: payPeriod,
        positionsCount: positionsCount,
        startDate: startDate,
        endDate: endDate,
        skillIds: skillIds,
      ),
    );
  }

  @override
  Future<Either<Failure, JobEntity>> updateJob({
    required String id,
    String? title,
    String? description,
    String? location,
    JobType? jobType,
    double? payMin,
    double? payMax,
    PayPeriod? payPeriod,
    int? positionsCount,
    DateTime? startDate,
    DateTime? endDate,
    List<String>? skillIds,
    JobStatus? status,
  }) {
    return _guard(
      () => _remoteDataSource.updateJob(
        id: id,
        title: title,
        description: description,
        location: location,
        jobType: jobType,
        payMin: payMin,
        payMax: payMax,
        payPeriod: payPeriod,
        positionsCount: positionsCount,
        startDate: startDate,
        endDate: endDate,
        skillIds: skillIds,
        status: status,
      ),
    );
  }

  @override
  Future<Either<Failure, void>> deleteJob(String id) async {
    try {
      await _remoteDataSource.deleteJob(id);
      return const Right(null);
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

  @override
  Future<Either<Failure, List<SkillEntity>>> getSkills({String? category}) {
    return _guard(() => _remoteDataSource.getSkills(category: category));
  }

  @override
  Future<Either<Failure, SkillEntity>> createSkill({
    required String name,
    String? category,
  }) {
    return _guard(
      () => _remoteDataSource.createSkill(name: name, category: category),
    );
  }

  @override
  Future<Either<Failure, List<JobEntity>>> getJobs({
    String? search,
    int page = 1,
    int limit = 20,
  }) {
    return _guard(
      () => _remoteDataSource.getJobs(search: search, page: page, limit: limit),
    );
  }

  @override
  Future<Either<Failure, JobEntity>> getJobById(String id) async {
    // TODO: Replace with GET /jobs/{id} public endpoint when available on backend
    return const Left(ServerFailure('Job details unavailable in public feed'));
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
