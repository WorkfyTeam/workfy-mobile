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
    final unwrapped = (json['data'] is Map<String, dynamic>)
        ? json['data'] as Map<String, dynamic>
        : ((json['job'] is Map<String, dynamic>)
              ? json['job'] as Map<String, dynamic>
              : json);

    final rawSkills = unwrapped['skills'] as List? ?? [];
    final skillsList = rawSkills
        .map((e) => SkillModel.fromJson(e as Map<String, dynamic>))
        .toList();

    final rawStartDate = unwrapped['startDate'];
    final startDateParsed =
        DateTime.tryParse(rawStartDate?.toString() ?? '') ?? DateTime.now();

    final rawEndDate = unwrapped['endDate'];
    final endDateParsed = rawEndDate == null
        ? null
        : DateTime.tryParse(rawEndDate.toString());

    final rawCreatedAt = unwrapped['createdAt'];
    final createdAtParsed =
        DateTime.tryParse(rawCreatedAt?.toString() ?? '') ?? DateTime.now();

    return JobModel(
      id: (unwrapped['id'] ?? '').toString(),
      title: (unwrapped['title'] ?? '').toString(),
      description: (unwrapped['description'] ?? '').toString(),
      location: (unwrapped['location'] ?? '').toString(),
      jobType: JobType.fromJson(unwrapped['jobType']?.toString()),
      payMin: _parseDouble(unwrapped['payMin']) ?? 0.0,
      payMax: _parseDouble(unwrapped['payMax']) ?? 0.0,
      payPeriod: PayPeriod.fromJson(unwrapped['payPeriod']?.toString()),
      positionsCount: (unwrapped['positionsCount'] as num?)?.toInt() ?? 1,
      startDate: startDateParsed,
      endDate: endDateParsed,
      status: JobStatus.fromJson(unwrapped['status']?.toString()),
      businessName: (unwrapped['businessName'] ?? '').toString(),
      skills: skillsList,
      applicationsCount: (unwrapped['applicationsCount'] as num?)?.toInt() ?? 0,
      createdAt: createdAtParsed,
    );
  }

  static double? _parseDouble(dynamic value) {
    return double.tryParse(value?.toString() ?? '');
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
