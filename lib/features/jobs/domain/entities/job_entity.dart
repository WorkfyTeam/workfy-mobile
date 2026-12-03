import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';

class JobEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String location;
  final JobType jobType;
  final double payMin;
  final double payMax;
  final PayPeriod payPeriod;
  final int positionsCount;
  final DateTime startDate;
  final DateTime? endDate;
  final JobStatus status;
  final String businessName;
  final List<SkillEntity> skills;
  final int applicationsCount;
  final DateTime createdAt;

  const JobEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.jobType,
    required this.payMin,
    required this.payMax,
    required this.payPeriod,
    required this.positionsCount,
    required this.startDate,
    this.endDate,
    required this.status,
    required this.businessName,
    required this.skills,
    required this.applicationsCount,
    required this.createdAt,
  });

  String get salaryText {
    final period = payPeriod.label;
    if (payMin == payMax) {
      return '${payMin.toStringAsFixed(0)} EGP $period';
    }
    return '${payMin.toStringAsFixed(0)} - ${payMax.toStringAsFixed(0)} EGP $period';
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        location,
        jobType,
        payMin,
        payMax,
        payPeriod,
        positionsCount,
        startDate,
        endDate,
        status,
        businessName,
        skills,
        applicationsCount,
        createdAt,
      ];
}
