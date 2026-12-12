import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_application_entity.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_review_entity.dart';

abstract class RepairsState extends Equatable {
  const RepairsState();

  @override
  List<Object?> get props => [];
}

class RepairsInitial extends RepairsState {
  const RepairsInitial();
}

class RepairsLoading extends RepairsState {
  const RepairsLoading();
}

class OpenRepairsLoaded extends RepairsState {
  final List<RepairRequestEntity> repairs;
  final String? searchQuery;
  final String? locationFilter;
  final String? skillIdFilter;
  final double? minBudgetFilter;

  const OpenRepairsLoaded({
    required this.repairs,
    this.searchQuery,
    this.locationFilter,
    this.skillIdFilter,
    this.minBudgetFilter,
  });

  @override
  List<Object?> get props => [
        repairs,
        searchQuery,
        locationFilter,
        skillIdFilter,
        minBudgetFilter,
      ];
}

class MyRepairsLoaded extends RepairsState {
  final List<RepairRequestEntity> repairs;
  final RepairStatus? selectedStatusFilter;

  const MyRepairsLoaded({
    required this.repairs,
    this.selectedStatusFilter,
  });

  @override
  List<Object?> get props => [repairs, selectedStatusFilter];
}

class RepairDetailsLoaded extends RepairsState {
  final RepairRequestEntity repair;

  const RepairDetailsLoaded(this.repair);

  @override
  List<Object?> get props => [repair];
}

class RepairApplicantsLoaded extends RepairsState {
  final String repairId;
  final List<RepairApplicationEntity> applicants;
  final RepairApplicationStatus? selectedStatusFilter;

  const RepairApplicantsLoaded({
    required this.repairId,
    required this.applicants,
    this.selectedStatusFilter,
  });

  @override
  List<Object?> get props => [repairId, applicants, selectedStatusFilter];
}

class MyRepairApplicationsLoaded extends RepairsState {
  final List<RepairApplicationEntity> applications;
  final RepairApplicationStatus? selectedStatusFilter;

  const MyRepairApplicationsLoaded({
    required this.applications,
    this.selectedStatusFilter,
  });

  @override
  List<Object?> get props => [applications, selectedStatusFilter];
}

class UserReviewsLoaded extends RepairsState {
  final String userId;
  final UserReviewsSummary summary;

  const UserReviewsLoaded({
    required this.userId,
    required this.summary,
  });

  @override
  List<Object?> get props => [userId, summary];
}

class RepairCreatedSuccess extends RepairsState {
  final RepairRequestEntity repair;

  const RepairCreatedSuccess(this.repair);

  @override
  List<Object?> get props => [repair];
}

class RepairUpdatedSuccess extends RepairsState {
  final RepairRequestEntity repair;

  const RepairUpdatedSuccess(this.repair);

  @override
  List<Object?> get props => [repair];
}

class RepairCompletedSuccess extends RepairsState {
  final RepairRequestEntity repair;

  const RepairCompletedSuccess(this.repair);

  @override
  List<Object?> get props => [repair];
}

class RepairApplicationActionSuccess extends RepairsState {
  final String message;
  final RepairApplicationEntity application;

  const RepairApplicationActionSuccess({
    required this.message,
    required this.application,
  });

  @override
  List<Object?> get props => [message, application];
}

class RepairReviewSubmittedSuccess extends RepairsState {
  final RepairReviewEntity review;

  const RepairReviewSubmittedSuccess(this.review);

  @override
  List<Object?> get props => [review];
}

class RepairsFailure extends RepairsState {
  final Failure failure;

  const RepairsFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
