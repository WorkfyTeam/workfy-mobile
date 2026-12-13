import 'package:dartz/dartz.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/auth/domain/entities/business_profile_entity.dart';
import 'package:workbridge/features/auth/domain/entities/seeker_profile_entity.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/auth/domain/entities/user_document_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, SeekerProfileEntity>> getSeekerProfile();

  Future<Either<Failure, SeekerProfileEntity>> updateSeekerProfile({
    String? location,
    List<JobType>? jobPreferences,
    List<String>? skillIds,
    String? bio,
  });

  Future<Either<Failure, BusinessProfileEntity>> getBusinessProfile();

  Future<Either<Failure, BusinessProfileEntity>> updateBusinessProfile({
    required String businessName,
    String? industry,
    String? location,
  });

  Future<Either<Failure, UserDocumentEntity>> uploadDocument({
    required DocumentType documentType,
    required String filePath,
  });

  Future<Either<Failure, List<UserDocumentEntity>>> getMyDocuments();

  Future<Either<Failure, List<SkillEntity>>> getSkills({String? category});
}
