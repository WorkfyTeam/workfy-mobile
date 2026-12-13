import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';

abstract class ApplicationsEvent extends Equatable {
  const ApplicationsEvent();

  @override
  List<Object?> get props => [];
}

class LoadMyApplicationsEvent extends ApplicationsEvent {
  final ApplicationStatus? status;

  const LoadMyApplicationsEvent({this.status});

  @override
  List<Object?> get props => [status];
}

class ApplyToJobEvent extends ApplicationsEvent {
  final String jobId;

  const ApplyToJobEvent(this.jobId);

  @override
  List<Object?> get props => [jobId];
}

class WithdrawApplicationEvent extends ApplicationsEvent {
  final String applicationId;

  const WithdrawApplicationEvent(this.applicationId);

  @override
  List<Object?> get props => [applicationId];
}

class LoadJobApplicantsEvent extends ApplicationsEvent {
  final String jobId;
  final ApplicationStatus? status;

  const LoadJobApplicantsEvent({required this.jobId, this.status});

  @override
  List<Object?> get props => [jobId, status];
}

class UpdateApplicationStatusEvent extends ApplicationsEvent {
  final String applicationId;
  final ApplicationStatus status;

  const UpdateApplicationStatusEvent({
    required this.applicationId,
    required this.status,
  });

  @override
  List<Object?> get props => [applicationId, status];
}
