import 'package:equatable/equatable.dart';

class BusinessProfileEntity extends Equatable {
  final String userId;
  final String businessName;
  final String? industry;
  final String? location;

  const BusinessProfileEntity({
    required this.userId,
    required this.businessName,
    this.industry,
    this.location,
  });

  @override
  List<Object?> get props => [userId, businessName, industry, location];
}
