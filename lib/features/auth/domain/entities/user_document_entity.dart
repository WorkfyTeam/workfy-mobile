import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';

class UserDocumentEntity extends Equatable {
  final String id;
  final DocumentType documentType;
  final DocumentStatus status;
  final String? rejectionReason;
  final DateTime uploadedAt;
  final DateTime? reviewedAt;

  const UserDocumentEntity({
    required this.id,
    required this.documentType,
    required this.status,
    this.rejectionReason,
    required this.uploadedAt,
    this.reviewedAt,
  });

  @override
  List<Object?> get props => [
        id,
        documentType,
        status,
        rejectionReason,
        uploadedAt,
        reviewedAt,
      ];
}
