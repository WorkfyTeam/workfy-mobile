import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';

class RepairRequestEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String location;
  final double budgetMin;
  final double budgetMax;
  final RepairStatus status;
  final DateTime createdAt;

  final String? skillId;
  final String? skillName;

  final String? homeownerId;
  final String? homeownerFirstName;
  final double? homeownerAverageScore;
  final int homeownerReviewCount;

  // Owner-only / accepted-worker fields
  final String? contactPhone;
  final String? assignedWorkerId;
  final int applicationsCount;
  final DateTime? updatedAt;

  const RepairRequestEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.budgetMin,
    required this.budgetMax,
    required this.status,
    required this.createdAt,
    this.skillId,
    this.skillName,
    this.homeownerId,
    this.homeownerFirstName,
    this.homeownerAverageScore,
    this.homeownerReviewCount = 0,
    this.contactPhone,
    this.assignedWorkerId,
    this.applicationsCount = 0,
    this.updatedAt,
  });

  RepairRequestEntity copyWith({
    String? id,
    String? title,
    String? description,
    String? location,
    double? budgetMin,
    double? budgetMax,
    RepairStatus? status,
    DateTime? createdAt,
    String? skillId,
    String? skillName,
    String? homeownerId,
    String? homeownerFirstName,
    double? homeownerAverageScore,
    int? homeownerReviewCount,
    String? contactPhone,
    String? assignedWorkerId,
    int? applicationsCount,
    DateTime? updatedAt,
  }) {
    return RepairRequestEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      budgetMin: budgetMin ?? this.budgetMin,
      budgetMax: budgetMax ?? this.budgetMax,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      skillId: skillId ?? this.skillId,
      skillName: skillName ?? this.skillName,
      homeownerId: homeownerId ?? this.homeownerId,
      homeownerFirstName: homeownerFirstName ?? this.homeownerFirstName,
      homeownerAverageScore: homeownerAverageScore ?? this.homeownerAverageScore,
      homeownerReviewCount: homeownerReviewCount ?? this.homeownerReviewCount,
      contactPhone: contactPhone ?? this.contactPhone,
      assignedWorkerId: assignedWorkerId ?? this.assignedWorkerId,
      applicationsCount: applicationsCount ?? this.applicationsCount,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        location,
        budgetMin,
        budgetMax,
        status,
        createdAt,
        skillId,
        skillName,
        homeownerId,
        homeownerFirstName,
        homeownerAverageScore,
        homeownerReviewCount,
        contactPhone,
        assignedWorkerId,
        applicationsCount,
        updatedAt,
      ];
}
