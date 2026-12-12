import 'package:dartz/dartz.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/exceptions.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/repairs/data/datasources/repairs_remote_data_source.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_application_entity.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_review_entity.dart';
import 'package:workbridge/features/repairs/domain/repositories/repairs_repository.dart';

class RepairsRepositoryImpl implements RepairsRepository {
  final RepairsRemoteDataSource _remoteDataSource;

  RepairsRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, RepairRequestEntity>> createRepair({
    required String title,
    required String description,
    required String location,
    String? skillId,
    required double budgetMin,
    required double budgetMax,
    String? contactPhone,
  }) {
    return _guard(
      () => _remoteDataSource.createRepair(
        title: title,
        description: description,
        location: location,
        skillId: skillId,
        budgetMin: budgetMin,
        budgetMax: budgetMax,
        contactPhone: contactPhone,
      ),
    );
  }

  @override
  Future<Either<Failure, List<RepairRequestEntity>>> getOpenRepairs({
    String? search,
    String? location,
    String? skillId,
    double? minBudget,
    int page = 1,
    int limit = 20,
  }) {
    return _guard(
      () => _remoteDataSource.getOpenRepairs(
        search: search,
        location: location,
        skillId: skillId,
        minBudget: minBudget,
        page: page,
        limit: limit,
      ),
    );
  }

  @override
  Future<Either<Failure, List<RepairRequestEntity>>> getMyRepairs({
    RepairStatus? status,
    int page = 1,
    int limit = 20,
  }) {
    return _guard(
      () => _remoteDataSource.getMyRepairs(
        status: status,
        page: page,
        limit: limit,
      ),
    );
  }

  @override
  Future<Either<Failure, RepairRequestEntity>> getRepairById(String id) {
    return _guard(() => _remoteDataSource.getRepairById(id));
  }

  @override
  Future<Either<Failure, RepairRequestEntity>> updateOrCancelRepair(
    String id,
    Map<String, dynamic> payload,
  ) {
    return _guard(() => _remoteDataSource.updateOrCancelRepair(id, payload));
  }

  @override
  Future<Either<Failure, List<RepairApplicationEntity>>> getRepairApplicants({
    required String repairId,
    RepairApplicationStatus? status,
    int page = 1,
    int limit = 20,
  }) {
    return _guard(
      () => _remoteDataSource.getRepairApplicants(
        repairId: repairId,
        status: status,
        page: page,
        limit: limit,
      ),
    );
  }

  @override
  Future<Either<Failure, RepairRequestEntity>> completeRepair(String repairId) {
    return _guard(() => _remoteDataSource.completeRepair(repairId));
  }

  @override
  Future<Either<Failure, RepairApplicationEntity>> applyToRepair(
    String repairId,
  ) {
    return _guard(() => _remoteDataSource.applyToRepair(repairId));
  }

  @override
  Future<Either<Failure, List<RepairApplicationEntity>>>
  getMyRepairApplications({
    RepairApplicationStatus? status,
    int page = 1,
    int limit = 20,
  }) {
    return _guard(
      () => _remoteDataSource.getMyRepairApplications(
        status: status,
        page: page,
        limit: limit,
      ),
    );
  }

  @override
  Future<Either<Failure, RepairApplicationEntity>> acceptRepairApplication(
    String applicationId,
  ) {
    return _guard(
      () => _remoteDataSource.acceptRepairApplication(applicationId),
    );
  }

  @override
  Future<Either<Failure, RepairApplicationEntity>> rejectRepairApplication(
    String applicationId,
  ) {
    return _guard(
      () => _remoteDataSource.rejectRepairApplication(applicationId),
    );
  }

  @override
  Future<Either<Failure, RepairApplicationEntity>> withdrawRepairApplication(
    String applicationId,
  ) {
    return _guard(
      () => _remoteDataSource.withdrawRepairApplication(applicationId),
    );
  }

  @override
  Future<Either<Failure, RepairReviewEntity>> submitRepairReview({
    required String repairId,
    required int score,
    String? comment,
  }) {
    return _guard(
      () => _remoteDataSource.submitRepairReview(
        repairId: repairId,
        score: score,
        comment: comment,
      ),
    );
  }

  @override
  Future<Either<Failure, UserReviewsSummary>> getUserReviews({
    required String userId,
    int page = 1,
    int limit = 20,
  }) {
    return _guard(
      () => _remoteDataSource.getUserReviews(
        userId: userId,
        page: page,
        limit: limit,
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
