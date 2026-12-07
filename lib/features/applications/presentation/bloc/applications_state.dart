import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/applications/domain/entities/application_entity.dart';

abstract class ApplicationsState extends Equatable {
  const ApplicationsState();

  @override
  List<Object?> get props => [];
}

class ApplicationsInitial extends ApplicationsState {
  const ApplicationsInitial();
}

class ApplicationsLoading extends ApplicationsState {
  const ApplicationsLoading();
}

class MyApplicationsLoaded extends ApplicationsState {
  final List<ApplicationEntity> applications;
  final ApplicationStatus? selectedStatusFilter;

  const MyApplicationsLoaded({
    required this.applications,
    this.selectedStatusFilter,
  });

  MyApplicationsLoaded copyWith({
    List<ApplicationEntity>? applications,
    ApplicationStatus? selectedStatusFilter,
  }) {
    return MyApplicationsLoaded(
      applications: applications ?? this.applications,
      selectedStatusFilter: selectedStatusFilter ?? this.selectedStatusFilter,
    );
  }

  @override
  List<Object?> get props => [applications, selectedStatusFilter];
}

class JobApplicantsLoaded extends ApplicationsState {
  final String jobId;
  final List<ApplicationEntity> applicants;
  final ApplicationStatus? selectedStatusFilter;

  const JobApplicantsLoaded({
    required this.jobId,
    required this.applicants,
    this.selectedStatusFilter,
  });

  JobApplicantsLoaded copyWith({
    String? jobId,
    List<ApplicationEntity>? applicants,
    ApplicationStatus? selectedStatusFilter,
  }) {
    return JobApplicantsLoaded(
      jobId: jobId ?? this.jobId,
      applicants: applicants ?? this.applicants,
      selectedStatusFilter: selectedStatusFilter ?? this.selectedStatusFilter,
    );
  }

  @override
  List<Object?> get props => [jobId, applicants, selectedStatusFilter];
}

class ApplicationsFailure extends ApplicationsState {
  final Failure failure;

  const ApplicationsFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class ApplicationActionSuccess extends ApplicationsState {
  final String message;
  final ApplicationEntity? updatedApplication;

  const ApplicationActionSuccess({
    required this.message,
    this.updatedApplication,
  });

  @override
  List<Object?> get props => [message, updatedApplication];
}
