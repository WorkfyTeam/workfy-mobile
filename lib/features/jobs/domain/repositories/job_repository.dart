import 'package:dartz/dartz.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';

abstract class JobRepository {
  /// Fetches the authenticated business owner's posted jobs via `GET /business/jobs`.
  Future<Either<Failure, List<JobEntity>>> getMyJobs({
    JobStatus? status,
    int page = 1,
    int limit = 20,
  });

  /// Creates a new job via `POST /business/create-job`.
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
  });

  /// Updates an existing job via `PATCH /business/jobs/{id}`.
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
  });

  /// Deletes a posted job via `DELETE /business/jobs/{id}`.
  Future<Either<Failure, void>> deleteJob(String id);

  /// Fetches available skills via `GET /skills`.
  Future<Either<Failure, List<SkillEntity>>> getSkills({String? category});

  /// Saves/creates a skill via `POST /skills`.
  Future<Either<Failure, SkillEntity>> createSkill({
    required String name,
    String? category,
  });

  /// Fetches public/all jobs via `GET /jobs`.
  Future<Either<Failure, List<JobEntity>>> getJobs({
    String? search,
    int page = 1,
    int limit = 20,
  });

  /// Interface stub for job detail by ID.
  /// TODO: Replace when backend exposes `GET /jobs/{id}` public endpoint.
  Future<Either<Failure, JobEntity>> getJobById(String id);
}
