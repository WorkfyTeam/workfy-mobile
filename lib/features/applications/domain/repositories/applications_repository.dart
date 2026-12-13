import 'package:dartz/dartz.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/applications/domain/entities/application_entity.dart';

abstract class ApplicationsRepository {
  Future<Either<Failure, ApplicationEntity>> applyToJob(String jobId);

  Future<Either<Failure, List<ApplicationEntity>>> getMyApplications({
    ApplicationStatus? status,
    int page = 1,
    int limit = 20,
  });

  Future<Either<Failure, void>> withdrawApplication(String applicationId);

  Future<Either<Failure, List<ApplicationEntity>>> getJobApplicants({
    required String jobId,
    ApplicationStatus? status,
    int page = 1,
    int limit = 20,
  });

  Future<Either<Failure, ApplicationEntity>> updateApplicationStatus({
    required String applicationId,
    required ApplicationStatus status,
  });
}
