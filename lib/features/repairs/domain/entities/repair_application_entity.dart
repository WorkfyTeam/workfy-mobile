import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';

class RepairApplicantWorkerEntity extends Equatable {
  final String id;
  final String firstName;
  final String lastName;
  final String? bio;
  final String? location;
  final List<SkillEntity> skills;
  final double? averageScore;
  final int reviewCount;

  const RepairApplicantWorkerEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.bio,
    this.location,
    this.skills = const [],
    this.averageScore,
    this.reviewCount = 0,
  });

  String get fullName => '$firstName $lastName'.trim();

  @override
  List<Object?> get props => [
        id,
        firstName,
        lastName,
        bio,
        location,
        skills,
        averageScore,
        reviewCount,
      ];
}

class RepairApplicationRequestSummaryEntity extends Equatable {
  final String id;
  final String title;
  final String location;
  final double budgetMin;
  final double budgetMax;
  final RepairStatus status;
  final String? contactPhone;

  const RepairApplicationRequestSummaryEntity({
    required this.id,
    required this.title,
    required this.location,
    required this.budgetMin,
    required this.budgetMax,
    required this.status,
    this.contactPhone,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        location,
        budgetMin,
        budgetMax,
        status,
        contactPhone,
      ];
}

class RepairApplicationEntity extends Equatable {
  final String id;
  final String? requestId;
  final String? seekerId;
  final RepairApplicationStatus status;
  final DateTime appliedAt;
  final DateTime? decidedAt;

  // Present in RepairApplicantView (GET /repairs/{id}/applicants)
  final RepairApplicantWorkerEntity? worker;

  // Present in MyRepairApplicationView (GET /repair-applications/me)
  final RepairApplicationRequestSummaryEntity? request;

  const RepairApplicationEntity({
    required this.id,
    this.requestId,
    this.seekerId,
    required this.status,
    required this.appliedAt,
    this.decidedAt,
    this.worker,
    this.request,
  });

  RepairApplicationEntity copyWith({
    String? id,
    String? requestId,
    String? seekerId,
    RepairApplicationStatus? status,
    DateTime? appliedAt,
    DateTime? decidedAt,
    RepairApplicantWorkerEntity? worker,
    RepairApplicationRequestSummaryEntity? request,
  }) {
    return RepairApplicationEntity(
      id: id ?? this.id,
      requestId: requestId ?? this.requestId,
      seekerId: seekerId ?? this.seekerId,
      status: status ?? this.status,
      appliedAt: appliedAt ?? this.appliedAt,
      decidedAt: decidedAt ?? this.decidedAt,
      worker: worker ?? this.worker,
      request: request ?? this.request,
    );
  }

  @override
  List<Object?> get props => [
        id,
        requestId,
        seekerId,
        status,
        appliedAt,
        decidedAt,
        worker,
        request,
      ];
}
