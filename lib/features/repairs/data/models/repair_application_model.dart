import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/auth/data/models/skill_model.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_application_entity.dart';

class RepairApplicantWorkerModel extends RepairApplicantWorkerEntity {
  const RepairApplicantWorkerModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    super.bio,
    super.location,
    super.skills = const [],
    super.averageScore,
    super.reviewCount = 0,
  });

  factory RepairApplicantWorkerModel.fromJson(Map<String, dynamic> json) {
    final rawSkills = json['skills'];
    final skills = rawSkills is List
        ? rawSkills
              .whereType<Map<String, dynamic>>()
              .map(SkillModel.fromJson)
              .toList()
        : <SkillModel>[];

    return RepairApplicantWorkerModel(
      id: (json['id'] ?? '').toString(),
      firstName: (json['firstName'] ?? '').toString(),
      lastName: (json['lastName'] ?? '').toString(),
      bio: json['bio']?.toString(),
      location: json['location']?.toString(),
      skills: skills,
      averageScore: json['averageScore'] == null
          ? null
          : double.tryParse(json['averageScore'].toString()),
      reviewCount: _parseInt(json['reviewCount']) ?? 0,
    );
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString());
  }
}

class RepairApplicationRequestSummaryModel
    extends RepairApplicationRequestSummaryEntity {
  const RepairApplicationRequestSummaryModel({
    required super.id,
    required super.title,
    required super.location,
    required super.budgetMin,
    required super.budgetMax,
    required super.status,
    super.contactPhone,
  });

  factory RepairApplicationRequestSummaryModel.fromJson(
    Map<String, dynamic> json, {
    required RepairApplicationStatus applicationStatus,
  }) {
    return RepairApplicationRequestSummaryModel(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      location: (json['location'] ?? '').toString(),
      budgetMin: double.tryParse(json['budgetMin']?.toString() ?? '') ?? 0.0,
      budgetMax: double.tryParse(json['budgetMax']?.toString() ?? '') ?? 0.0,
      status: RepairStatus.fromJson(json['status']?.toString()),
      contactPhone: applicationStatus == RepairApplicationStatus.accepted
          ? json['contactPhone']?.toString()
          : null,
    );
  }
}

class RepairApplicationModel extends RepairApplicationEntity {
  const RepairApplicationModel({
    required super.id,
    super.requestId,
    super.seekerId,
    required super.status,
    required super.appliedAt,
    super.decidedAt,
    super.worker,
    super.request,
  });

  factory RepairApplicationModel.fromJson(Map<String, dynamic> json) {
    final status = RepairApplicationStatus.fromJson(json['status']?.toString());

    final workerMap = json['worker'] is Map<String, dynamic>
        ? json['worker'] as Map<String, dynamic>
        : null;
    final requestMap = json['request'] is Map<String, dynamic>
        ? json['request'] as Map<String, dynamic>
        : null;

    final parsedWorker = workerMap != null
        ? RepairApplicantWorkerModel.fromJson(workerMap)
        : null;
    final parsedRequest = requestMap != null
        ? RepairApplicationRequestSummaryModel.fromJson(
            requestMap,
            applicationStatus: status,
          )
        : null;

    return RepairApplicationModel(
      id: (json['applicationId'] ?? json['id'] ?? '').toString(),
      requestId: (json['requestId'] ?? requestMap?['id'])?.toString(),
      seekerId: (json['seekerId'] ?? workerMap?['id'])?.toString(),
      status: status,
      appliedAt:
          DateTime.tryParse(json['appliedAt']?.toString() ?? '') ??
          DateTime.now(),
      decidedAt: json['decidedAt'] != null
          ? DateTime.tryParse(json['decidedAt'].toString())
          : null,
      worker: parsedWorker,
      request: parsedRequest,
    );
  }
}
