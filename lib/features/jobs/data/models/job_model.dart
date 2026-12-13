import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/auth/data/models/skill_model.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';

class JobModel extends JobEntity {
  const JobModel({
    required super.id,
    required super.title,
    required super.description,
    required super.location,
    required super.jobType,
    required super.payMin,
    required super.payMax,
    required super.payPeriod,
    required super.positionsCount,
    required super.startDate,
    super.endDate,
    required super.status,
    required super.businessName,
    required super.skills,
    required super.applicationsCount,
    required super.createdAt,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    final rawSkills = json['skills'] as List? ?? [];
    final skillsList = rawSkills
        .map((e) => SkillModel.fromJson(e as Map<String, dynamic>))
        .toList();

    final rawStartDate = json['startDate'];
    final startDateParsed = rawStartDate != null
        ? DateTime.parse(rawStartDate.toString())
        : DateTime.now();

    final rawEndDate = json['endDate'];
    final endDateParsed = rawEndDate != null
        ? DateTime.parse(rawEndDate.toString())
        : null;

    final rawCreatedAt = json['createdAt'];
    final createdAtParsed = rawCreatedAt != null
        ? DateTime.parse(rawCreatedAt.toString())
        : DateTime.now();

    return JobModel(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      location: (json['location'] ?? '').toString(),
      jobType: JobType.fromJson(json['jobType']?.toString()),
      payMin: (json['payMin'] as num?)?.toDouble() ?? 0.0,
      payMax: (json['payMax'] as num?)?.toDouble() ?? 0.0,
      payPeriod: PayPeriod.fromJson(json['payPeriod']?.toString()),
      positionsCount: (json['positionsCount'] as num?)?.toInt() ?? 1,
      startDate: startDateParsed,
      endDate: endDateParsed,
      status: JobStatus.fromJson(json['status']?.toString()),
      businessName: (json['businessName'] ?? '').toString(),
      skills: skillsList,
      applicationsCount: (json['applicationsCount'] as num?)?.toInt() ?? 0,
      createdAt: createdAtParsed,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'location': location,
      'jobType': jobType.toJson(),
      'payMin': payMin,
      'payMax': payMax,
      'payPeriod': payPeriod.toJson(),
      'positionsCount': positionsCount,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'status': status.toJson(),
      'businessName': businessName,
      'skills': skills.map((e) => (e as SkillModel).toJson()).toList(),
      'applicationsCount': applicationsCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
