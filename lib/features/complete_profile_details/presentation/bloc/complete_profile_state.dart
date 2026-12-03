import 'package:equatable/equatable.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/auth/domain/entities/business_profile_entity.dart';
import 'package:workbridge/features/auth/domain/entities/seeker_profile_entity.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/auth/domain/entities/user_document_entity.dart';

abstract class CompleteProfileState extends Equatable {
  const CompleteProfileState();

  @override
  List<Object?> get props => [];
}

class CompleteProfileInitial extends CompleteProfileState {
  const CompleteProfileInitial();
}

class CompleteProfileLoading extends CompleteProfileState {
  const CompleteProfileLoading();
}

class SkillsLoaded extends CompleteProfileState {
  final List<SkillEntity> skills;

  const SkillsLoaded(this.skills);

  @override
  List<Object?> get props => [skills];
}

class SeekerProfileUpdated extends CompleteProfileState {
  final SeekerProfileEntity seekerProfile;

  const SeekerProfileUpdated(this.seekerProfile);

  @override
  List<Object?> get props => [seekerProfile];
}

class BusinessProfileUpdated extends CompleteProfileState {
  final BusinessProfileEntity businessProfile;

  const BusinessProfileUpdated(this.businessProfile);

  @override
  List<Object?> get props => [businessProfile];
}

class DocumentUploaded extends CompleteProfileState {
  final UserDocumentEntity document;

  const DocumentUploaded(this.document);

  @override
  List<Object?> get props => [document];
}

class CompleteProfileFailure extends CompleteProfileState {
  final Failure failure;

  const CompleteProfileFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
