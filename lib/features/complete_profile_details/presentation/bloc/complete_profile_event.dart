import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';

abstract class CompleteProfileEvent extends Equatable {
  const CompleteProfileEvent();

  @override
  List<Object?> get props => [];
}

class FetchSkillsRequested extends CompleteProfileEvent {
  final String? category;

  const FetchSkillsRequested({this.category});

  @override
  List<Object?> get props => [category];
}

class UpdateSeekerProfileRequested extends CompleteProfileEvent {
  final String? location;
  final List<JobType>? jobPreferences;
  final List<String>? skillIds;

  const UpdateSeekerProfileRequested({
    this.location,
    this.jobPreferences,
    this.skillIds,
  });

  @override
  List<Object?> get props => [location, jobPreferences, skillIds];
}

class UpdateBusinessProfileRequested extends CompleteProfileEvent {
  final String businessName;
  final String? industry;
  final String? location;

  const UpdateBusinessProfileRequested({
    required this.businessName,
    this.industry,
    this.location,
  });

  @override
  List<Object?> get props => [businessName, industry, location];
}

class UploadDocumentRequested extends CompleteProfileEvent {
  final DocumentType documentType;
  final String filePath;

  const UploadDocumentRequested({
    required this.documentType,
    required this.filePath,
  });

  @override
  List<Object?> get props => [documentType, filePath];
}
