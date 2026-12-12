import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';

class RepairRequestModel extends RepairRequestEntity {
  const RepairRequestModel({
    required super.id,
    required super.title,
    required super.description,
    required super.location,
    required super.budgetMin,
    required super.budgetMax,
    required super.status,
    required super.createdAt,
    super.skillId,
    super.skillName,
    super.homeownerId,
    super.homeownerFirstName,
    super.homeownerAverageScore,
    super.homeownerReviewCount = 0,
    super.contactPhone,
    super.assignedWorkerId,
    super.applicationsCount = 0,
    super.updatedAt,
  });

  factory RepairRequestModel.fromJson(Map<String, dynamic> json) {
    final skillMap = json['skill'] is Map<String, dynamic>
        ? json['skill'] as Map<String, dynamic>
        : null;
    final homeownerMap = json['homeowner'] is Map<String, dynamic>
        ? json['homeowner'] as Map<String, dynamic>
        : null;
    final countMap = json['_count'] is Map<String, dynamic>
        ? json['_count'] as Map<String, dynamic>
        : null;

    return RepairRequestModel(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      location: (json['location'] ?? '').toString(),
      budgetMin: _parseDouble(json['budgetMin']) ?? 0.0,
      budgetMax: _parseDouble(json['budgetMax']) ?? 0.0,
      status: RepairStatus.fromJson(json['status']?.toString()),
      createdAt:
          DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
          DateTime.now(),
      skillId: (json['skillId'] ?? skillMap?['id'])?.toString(),
      skillName: (json['skillName'] ?? skillMap?['name'])?.toString(),
      homeownerId: (homeownerMap?['id'] ?? json['homeownerId'])?.toString(),
      homeownerFirstName: homeownerMap?['firstName']?.toString(),
      homeownerAverageScore: _parseDouble(homeownerMap?['averageScore']),
      homeownerReviewCount: _parseInt(homeownerMap?['reviewCount']) ?? 0,
      contactPhone: json['contactPhone']?.toString(),
      assignedWorkerId: json['assignedWorkerId']?.toString(),
      applicationsCount:
          _parseInt(json['applicationsCount'] ?? countMap?['applications']) ??
          0,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString())
          : null,
    );
  }

  Map<String, dynamic> toCreateJson() {
    return {
      'title': title,
      'description': description,
      'location': location,
      if (skillId != null && skillId!.isNotEmpty) 'skillId': skillId,
      'budgetMin': budgetMin,
      'budgetMax': budgetMax,
      if (contactPhone != null && contactPhone!.isNotEmpty)
        'contactPhone': contactPhone,
    };
  }

  Map<String, dynamic> toUpdateJson() {
    return buildUpdateJson(
      title: title,
      description: description,
      location: location,
      skillId: skillId,
      budgetMin: budgetMin,
      budgetMax: budgetMax,
      contactPhone: contactPhone,
      status: status == RepairStatus.cancelled ? status : null,
    );
  }

  static Map<String, dynamic> buildUpdateJson({
    String? title,
    String? description,
    String? location,
    String? skillId,
    double? budgetMin,
    double? budgetMax,
    String? contactPhone,
    RepairStatus? status,
  }) {
    return {
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (location != null) 'location': location,
      if (skillId != null) 'skillId': skillId,
      if (budgetMin != null) 'budgetMin': budgetMin,
      if (budgetMax != null) 'budgetMax': budgetMax,
      if (contactPhone != null) 'contactPhone': contactPhone,
      if (status == RepairStatus.cancelled) 'status': status!.toJson(),
    };
  }

  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    return double.tryParse(value.toString());
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString());
  }
}
