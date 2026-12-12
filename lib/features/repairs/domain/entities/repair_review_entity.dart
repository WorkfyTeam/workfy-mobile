import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';

class RepairReviewEntity extends Equatable {
  final String id;
  final String requestId;
  final String reviewerId;
  final String reviewerFirstName;
  final Role reviewerRole;
  final String revieweeId;
  final String revieweeFirstName;
  final int score;
  final String? comment;
  final DateTime createdAt;

  const RepairReviewEntity({
    required this.id,
    required this.requestId,
    required this.reviewerId,
    required this.reviewerFirstName,
    required this.reviewerRole,
    required this.revieweeId,
    required this.revieweeFirstName,
    required this.score,
    this.comment,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        requestId,
        reviewerId,
        reviewerFirstName,
        reviewerRole,
        revieweeId,
        revieweeFirstName,
        score,
        comment,
        createdAt,
      ];
}

class UserReviewsSummary extends Equatable {
  final double? averageScore;
  final int reviewCount;
  final List<RepairReviewEntity> reviews;

  const UserReviewsSummary({
    this.averageScore,
    this.reviewCount = 0,
    this.reviews = const [],
  });

  @override
  List<Object?> get props => [averageScore, reviewCount, reviews];
}
