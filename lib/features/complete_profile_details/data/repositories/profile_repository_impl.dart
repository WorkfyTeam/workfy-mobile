import 'package:dartz/dartz.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/exceptions.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/auth/domain/entities/business_profile_entity.dart';
import 'package:workbridge/features/auth/domain/entities/seeker_profile_entity.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/auth/domain/entities/user_document_entity.dart';
import 'package:workbridge/features/complete_profile_details/data/datasources/profile_remote_data_source.dart';
import 'package:workbridge/features/complete_profile_details/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _remoteDataSource;

  ProfileRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, SeekerProfileEntity>> getSeekerProfile() {
    return _guard(_remoteDataSource.getSeekerProfile);
  }

  @override
  Future<Either<Failure, SeekerProfileEntity>> updateSeekerProfile({
    String? location,
    List<JobType>? jobPreferences,
    List<String>? skillIds,
    String? bio,
  }) {
    return _guard(
      () => _remoteDataSource.updateSeekerProfile(
        location: location,
        jobPreferences: jobPreferences,
        skillIds: skillIds,
        bio: bio,
      ),
    );
  }

  @override
  Future<Either<Failure, BusinessProfileEntity>> getBusinessProfile() {
    return _guard(_remoteDataSource.getBusinessProfile);
  }

  @override
  Future<Either<Failure, BusinessProfileEntity>> updateBusinessProfile({
    required String businessName,
    String? industry,
    String? location,
  }) {
    return _guard(
      () => _remoteDataSource.updateBusinessProfile(
        businessName: businessName,
        industry: industry,
        location: location,
      ),
    );
  }

  @override
  Future<Either<Failure, UserDocumentEntity>> uploadDocument({
    required DocumentType documentType,
    required String filePath,
  }) {
    return _guard(
      () => _remoteDataSource.uploadDocument(
        documentType: documentType,
        filePath: filePath,
      ),
    );
  }

  @override
  Future<Either<Failure, List<UserDocumentEntity>>> getMyDocuments() {
    return _guard(_remoteDataSource.getMyDocuments);
  }

  @override
  Future<Either<Failure, List<SkillEntity>>> getSkills({String? category}) {
    return _guard(() => _remoteDataSource.getSkills(category: category));
  }

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() action) async {
    try {
      final result = await action();
      return Right(result);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message ?? 'Unauthorized'));
    } on ConflictException catch (e) {
      return Left(ConflictFailure(e.message ?? 'Document already uploaded'));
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
