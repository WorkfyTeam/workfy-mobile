import 'package:dartz/dartz.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_application_entity.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_review_entity.dart';

abstract class RepairsRepository {
  Future<Either<Failure, RepairRequestEntity>> createRepair({
    required String title,
    required String description,
    required String location,
    String? skillId,
    required double budgetMin,
    required double budgetMax,
    String? contactPhone,
  });

  Future<Either<Failure, List<RepairRequestEntity>>> getOpenRepairs({
    String? search,
    String? location,
    String? skillId,
    double? minBudget,
    int page = 1,
    int limit = 20,
  });

  Future<Either<Failure, List<RepairRequestEntity>>> getMyRepairs({
    RepairStatus? status,
    int page = 1,
    int limit = 20,
  });

  Future<Either<Failure, RepairRequestEntity>> getRepairById(String id);

  Future<Either<Failure, RepairRequestEntity>> updateOrCancelRepair(
    String id,
    Map<String, dynamic> payload,
  );

  Future<Either<Failure, List<RepairApplicationEntity>>> getRepairApplicants({
    required String repairId,
    RepairApplicationStatus? status,
    int page = 1,
    int limit = 20,
  });

  Future<Either<Failure, RepairRequestEntity>> completeRepair(String repairId);

  Future<Either<Failure, RepairApplicationEntity>> applyToRepair(
    String repairId,
  );

  Future<Either<Failure, List<RepairApplicationEntity>>>
  getMyRepairApplications({
    RepairApplicationStatus? status,
    int page = 1,
    int limit = 20,
  });

  Future<Either<Failure, RepairApplicationEntity>> acceptRepairApplication(
    String applicationId,
  );

  Future<Either<Failure, RepairApplicationEntity>> rejectRepairApplication(
    String applicationId,
  );

  Future<Either<Failure, RepairApplicationEntity>> withdrawRepairApplication(
    String applicationId,
  );

  Future<Either<Failure, RepairReviewEntity>> submitRepairReview({
    required String repairId,
    required int score,
    String? comment,
  });

  Future<Either<Failure, UserReviewsSummary>> getUserReviews({
    required String userId,
    int page = 1,
    int limit = 20,
  });
}
