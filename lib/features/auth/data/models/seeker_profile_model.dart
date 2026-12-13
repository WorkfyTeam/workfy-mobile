import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/auth/data/models/availability_model.dart';
import 'package:workbridge/features/auth/data/models/skill_model.dart';
import 'package:workbridge/features/auth/domain/entities/seeker_profile_entity.dart';

class SeekerProfileModel extends SeekerProfileEntity {
  const SeekerProfileModel({
    required super.userId,
    required super.firstName,
    required super.lastName,
    super.bio,
    super.location,
    required super.jobPreferences,
    required super.availability,
    required super.skills,
  });

  factory SeekerProfileModel.fromJson(Map<String, dynamic> json) {
    final rawPrefs = json['jobPreferences'] as List? ?? [];
    final prefsList = rawPrefs
        .map((e) => JobType.fromJson(e.toString()))
        .toList();

    final rawAvail = json['availability'] as List? ?? [];
    final availList = rawAvail
        .map((e) => AvailabilityModel.fromJson(e as Map<String, dynamic>))
        .toList();

    final rawSkills = json['skills'] as List? ?? [];
    final skillsList = rawSkills
        .map((e) => SkillModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return SeekerProfileModel(
      userId: (json['userId'] ?? '').toString(),
      firstName: (json['firstName'] ?? '').toString(),
      lastName: (json['lastName'] ?? '').toString(),
      bio: json['bio'] as String?,
      location: json['location'] as String?,
      jobPreferences: prefsList,
      availability: availList,
      skills: skillsList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'firstName': firstName,
      'lastName': lastName,
      'bio': bio,
      'location': location,
      'jobPreferences': jobPreferences.map((e) => e.toJson()).toList(),
      'availability': availability
          .map((e) => (e as AvailabilityModel).toJson())
          .toList(),
      'skills': skills.map((e) => (e as SkillModel).toJson()).toList(),
    };
  }
}
