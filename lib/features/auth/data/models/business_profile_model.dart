import 'package:workbridge/features/auth/domain/entities/business_profile_entity.dart';

class BusinessProfileModel extends BusinessProfileEntity {
  const BusinessProfileModel({
    required super.userId,
    required super.businessName,
    super.industry,
    super.location,
  });

  factory BusinessProfileModel.fromJson(Map<String, dynamic> json) {
    return BusinessProfileModel(
      userId: (json['userId'] ?? '').toString(),
      businessName: (json['businessName'] ?? '').toString(),
      industry: json['industry'] as String?,
      location: json['location'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'businessName': businessName,
      'industry': industry,
      'location': location,
    };
  }
}
