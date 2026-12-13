import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';

abstract class RepairsEvent extends Equatable {
  const RepairsEvent();

  @override
  List<Object?> get props => [];
}

class LoadOpenRepairsEvent extends RepairsEvent {
  final String? search;
  final String? location;
  final String? skillId;
  final double? minBudget;
  final int page;
  final int limit;

  const LoadOpenRepairsEvent({
    this.search,
    this.location,
    this.skillId,
    this.minBudget,
    this.page = 1,
    this.limit = 20,
  });

  @override
  List<Object?> get props => [
    search,
    location,
    skillId,
    minBudget,
    page,
    limit,
  ];
}

class LoadMyRepairsEvent extends RepairsEvent {
  final RepairStatus? status;
  final int page;
  final int limit;

  const LoadMyRepairsEvent({this.status, this.page = 1, this.limit = 20});

  @override
  List<Object?> get props => [status, page, limit];
}

class LoadRepairDetailsEvent extends RepairsEvent {
  final String repairId;

  const LoadRepairDetailsEvent(this.repairId);

  @override
  List<Object?> get props => [repairId];
}

class CreateRepairEvent extends RepairsEvent {
  final String title;
  final String description;
  final String location;
  final String? skillId;
  final double budgetMin;
  final double budgetMax;
  final String? contactPhone;

  const CreateRepairEvent({
    required this.title,
    required this.description,
    required this.location,
    this.skillId,
    required this.budgetMin,
    required this.budgetMax,
    this.contactPhone,
  });

  @override
  List<Object?> get props => [
    title,
    description,
    location,
    skillId,
    budgetMin,
    budgetMax,
    contactPhone,
  ];
}

class UpdateOrCancelRepairEvent extends RepairsEvent {
  final String repairId;
  final String? title;
  final String? description;
  final String? location;
  final String? skillId;
  final double? budgetMin;
  final double? budgetMax;
  final String? contactPhone;
  final RepairStatus? status;

  const UpdateOrCancelRepairEvent({
    required this.repairId,
    this.title,
    this.description,
    this.location,
    this.skillId,
    this.budgetMin,
    this.budgetMax,
    this.contactPhone,
    this.status,
  });

  @override
  List<Object?> get props => [
    repairId,
    title,
    description,
    location,
    skillId,
    budgetMin,
    budgetMax,
    contactPhone,
    status,
  ];
}

class CancelRepairEvent extends RepairsEvent {
  final String repairId;

  const CancelRepairEvent(this.repairId);

  @override
  List<Object?> get props => [repairId];
}

class CompleteRepairEvent extends RepairsEvent {
  final String repairId;

  const CompleteRepairEvent(this.repairId);

  @override
  List<Object?> get props => [repairId];
}

class LoadRepairApplicantsEvent extends RepairsEvent {
  final String repairId;
  final RepairApplicationStatus? status;
  final int page;
  final int limit;

  const LoadRepairApplicantsEvent({
    required this.repairId,
    this.status,
    this.page = 1,
    this.limit = 20,
  });

  @override
  List<Object?> get props => [repairId, status, page, limit];
}

class ApplyToRepairEvent extends RepairsEvent {
  final String repairId;

  const ApplyToRepairEvent(this.repairId);

  @override
  List<Object?> get props => [repairId];
}

class LoadMyRepairApplicationsEvent extends RepairsEvent {
  final RepairApplicationStatus? status;
  final int page;
  final int limit;

  const LoadMyRepairApplicationsEvent({
    this.status,
    this.page = 1,
    this.limit = 20,
  });

  @override
  List<Object?> get props => [status, page, limit];
}

class AcceptRepairApplicationEvent extends RepairsEvent {
  final String applicationId;

  const AcceptRepairApplicationEvent(this.applicationId);

  @override
  List<Object?> get props => [applicationId];
}

class RejectRepairApplicationEvent extends RepairsEvent {
  final String applicationId;

  const RejectRepairApplicationEvent(this.applicationId);

  @override
  List<Object?> get props => [applicationId];
}

class WithdrawRepairApplicationEvent extends RepairsEvent {
  final String applicationId;

  const WithdrawRepairApplicationEvent(this.applicationId);

  @override
  List<Object?> get props => [applicationId];
}

class SubmitRepairReviewEvent extends RepairsEvent {
  final String repairId;
  final int score;
  final String? comment;

  const SubmitRepairReviewEvent({
    required this.repairId,
    required this.score,
    this.comment,
  });

  @override
  List<Object?> get props => [repairId, score, comment];
}

class LoadUserReviewsEvent extends RepairsEvent {
  final String userId;
  final int page;
  final int limit;

  const LoadUserReviewsEvent({
    required this.userId,
    this.page = 1,
    this.limit = 20,
  });

  @override
  List<Object?> get props => [userId, page, limit];
}
