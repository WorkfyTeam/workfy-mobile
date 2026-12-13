import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/auth/domain/entities/user_document_entity.dart';

class UserDocumentModel extends UserDocumentEntity {
  const UserDocumentModel({
    required super.id,
    required super.documentType,
    required super.status,
    super.rejectionReason,
    required super.uploadedAt,
    super.reviewedAt,
  });

  factory UserDocumentModel.fromJson(Map<String, dynamic> json) {
    final rawUploadedAt = json['uploadedAt'];
    final rawReviewedAt = json['reviewedAt'];

    return UserDocumentModel(
      id: (json['id'] ?? '').toString(),
      documentType: DocumentType.fromJson(json['documentType']?.toString()),
      status: DocumentStatus.fromJson(json['status']?.toString()),
      rejectionReason: json['rejectionReason'] as String?,
      uploadedAt: rawUploadedAt != null
          ? DateTime.parse(rawUploadedAt.toString())
          : DateTime.now(),
      reviewedAt: rawReviewedAt != null
          ? DateTime.parse(rawReviewedAt.toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'documentType': documentType.toJson(),
      'status': status.toJson(),
      'rejectionReason': rejectionReason,
      'uploadedAt': uploadedAt.toIso8601String(),
      'reviewedAt': reviewedAt?.toIso8601String(),
    };
  }
}
