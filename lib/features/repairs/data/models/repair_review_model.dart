import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_review_entity.dart';

class RepairReviewModel extends RepairReviewEntity {
  const RepairReviewModel({
    required super.id,
    required super.requestId,
    required super.reviewerId,
    required super.reviewerFirstName,
    required super.reviewerRole,
    required super.revieweeId,
    required super.revieweeFirstName,
    required super.score,
    super.comment,
    required super.createdAt,
  });

  factory RepairReviewModel.fromJson(Map<String, dynamic> json) {
    final reviewerMap = json['reviewer'] is Map<String, dynamic>
        ? json['reviewer'] as Map<String, dynamic>
        : <String, dynamic>{};
    final revieweeMap = json['reviewee'] is Map<String, dynamic>
        ? json['reviewee'] as Map<String, dynamic>
        : <String, dynamic>{};

    return RepairReviewModel(
      id: (json['id'] ?? '').toString(),
      requestId: (json['requestId'] ?? '').toString(),
      reviewerId: (reviewerMap['id'] ?? json['reviewerId'] ?? '').toString(),
      reviewerFirstName: (reviewerMap['firstName'] ?? '').toString(),
      reviewerRole: Role.fromJson(reviewerMap['role']?.toString()),
      revieweeId: (revieweeMap['id'] ?? json['revieweeId'] ?? '').toString(),
      revieweeFirstName: (revieweeMap['firstName'] ?? '').toString(),
      score: _parseInt(json['score']) ?? 0,
      comment: json['comment']?.toString(),
      createdAt:
          DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString());
  }
}

class UserReviewsSummaryModel extends UserReviewsSummary {
  const UserReviewsSummaryModel({
    super.averageScore,
    super.reviewCount = 0,
    super.reviews = const [],
  });

  factory UserReviewsSummaryModel.fromJson(Map<String, dynamic> json) {
    final rawList = json['data'] is List ? json['data'] as List : const [];
    final reviews = rawList
        .whereType<Map<String, dynamic>>()
        .map(RepairReviewModel.fromJson)
        .toList();

    return UserReviewsSummaryModel(
      averageScore: json['averageScore'] == null
          ? null
          : double.tryParse(json['averageScore'].toString()),
      reviewCount: _parseInt(json['reviewCount']) ?? reviews.length,
      reviews: reviews,
    );
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString());
  }
}
