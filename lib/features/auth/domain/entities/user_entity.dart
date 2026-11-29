import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String role; // 'job_seeker', 'employer', 'business_owner'
  final String? avatarUrl;
  final int? phone;
  final String? bio;
  final String? location;
  final int? experience;
  final String? companyName;

  const UserEntity({required this.id, required this.firstName, required this.lastName, required this.email, required this.role, this.avatarUrl, this.phone, this.bio, this.location, this.experience, this.companyName});

  /// Determines if profile details are completed based on API contract.
  /// Job seeker requires bio, location, experience.
  /// Employer/Business owner requires companyName, location.
  bool get isProfileComplete {
    if (role == 'job_seeker') {
      return phone != null && (bio != null && bio!.isNotEmpty) && (location != null && location!.isNotEmpty) && experience != null;
    } else if (role == 'employer' || role == 'business_owner') {
      return (companyName != null && companyName!.isNotEmpty) && (location != null && location!.isNotEmpty);
    }
    return false;
  }

  @override
  List<Object?> get props => [id, firstName, lastName, email, role, avatarUrl, phone, bio, location, experience, companyName];
}
