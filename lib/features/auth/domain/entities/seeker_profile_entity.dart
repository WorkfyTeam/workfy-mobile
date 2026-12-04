import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/auth/domain/entities/availability_entity.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';

class SeekerProfileEntity extends Equatable {
  final String userId;
  final String firstName;
  final String lastName;
  final String? bio;
  final String? location;
  final List<JobType> jobPreferences;
  final List<AvailabilityEntity> availability;
  final List<SkillEntity> skills;

  const SeekerProfileEntity({
    required this.userId,
    required this.firstName,
    required this.lastName,
    this.bio,
    this.location,
    required this.jobPreferences,
    required this.availability,
    required this.skills,
  });

  @override
  List<Object?> get props => [
        userId,
        firstName,
        lastName,
        bio,
        location,
        jobPreferences,
        availability,
        skills,
      ];
}
